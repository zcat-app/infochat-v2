#!/usr/bin/env bash
# Exercise the actual Maven lifecycle in an isolated copy of the build.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cp -R "$root/.mvn" "$root/mvnw" "$root/pom.xml" "$root/config" "$work/"
cd "$work"
src=src/main/java/app/zcat/infochat/quality
mkdir -p "$src"
maven=(./mvnw --batch-mode --no-transfer-progress "$@")

fixture() {
    cp "$root/checks/examples/$1.java.txt" "$src/$1.java"
}

expect_rejection() {
    local label=$1
    shift
    if "${maven[@]}" clean verify > build.log 2>&1; then
        echo "Unexpected success: $label" >&2
        exit 1
    fi
    for diagnostic in "$@"; do
        if ! grep -m 1 -E -- "$diagnostic" build.log; then
            cat build.log >&2
            echo "Missing diagnostic for $label: $diagnostic" >&2
            exit 1
        fi
    done
    echo "Rejected: $label"
}

fixture PackedMethod
fixture PackedSwitch
fixture PackedStatements
fixture Unbraced
fixture ComplexFlow
expect_rejection 'packed layout and missing braces' \
    'PackedMethod.java.*LeftCurly' 'PackedSwitch.java.*(LeftCurly|OneStatementPerLine)' \
    'PackedStatements.java.*OneStatementPerLine' 'Unbraced.java.*NeedBraces' \
    'ComplexFlow.java.*EmptyCatchBlock' 'ComplexFlow.java.*NestedIfDepth'
rm "$src/"*.java

# The layout is legal, but the formatter must reject the incorrect indentation.
sed 's/^    Readable {/  Readable {/' "$root/checks/examples/Readable.java.txt" > "$src/Readable.java"
expect_rejection 'formatter drift' 'non-complying files'
rm "$src/Readable.java"

fixture SemanticErrors
expect_rejection 'type-aware compiler checks' '\[FutureReturnValueIgnored\]' '\[DefaultCharset\]' '\[NullAway\]' \
    '\[ReferenceEquality\]' '\[MissingCasesInEnumSwitch\]'
rm "$src/SemanticErrors.java"

# Exactly 500 code lines with additional comments and blank lines is valid.
write_large_file() {
    {
        echo 'package app.zcat.infochat.quality;'
        echo 'final class Catalogue {'
        for ((i=1; i<=$1; i++)); do
            echo "    static final int KEY_$i = $i;"
        done
        echo '    /* These lines'
        echo '       contain comments only. */'
        echo
        echo '}'
    } > "$src/Catalogue.java"
}
write_large_file 498
expect_rejection '501 code lines' 'Catalogue.java.*exceeds 500'
write_large_file 497

write_method() {
    {
        echo 'package app.zcat.infochat.quality;'
        echo 'final class Counter {'
        echo '    static int count(int value) {'
        for ((i=1; i<=$1; i++)); do
            echo '        value++;'
        done
        echo '        return value;'
        echo '    }'
        echo '}'
    } > "$src/Counter.java"
}
write_method 58
expect_rejection '61 method lines' 'Counter.java.*MethodLength'
write_method 57
fixture Readable
# Apply the formatter to the generated boundary cases, then check the result.
"${maven[@]}" fmt:format > format.log 2>&1 || { cat format.log >&2; exit 1; }
"${maven[@]}" clean verify > build.log 2>&1 || { cat build.log >&2; exit 1; }
echo 'Accepted: formatted switch and record, returned future, method and file at their limits.'
