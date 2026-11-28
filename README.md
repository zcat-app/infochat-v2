# Infochat v2

Infochat v2 starts as a single Java 25 library. The existing Infochat application owns all runtime behavior, transports and database migrations. This repository owns the library build and the [app-wide specification for deterministic helpers](docs/spec/deterministic-helpers.md).

The [migration plan](docs/plan/migration.md) records component ownership, model choices, migration order and proposed code-health checks.

## Build

Use JDK 25 and the included Maven wrapper. From the repository root, run:

```sh
./mvnw clean verify
```

On Windows, run `mvnw.cmd clean verify`. The build produces `target/infochat-v2-0.1.0-SNAPSHOT.jar`. The initial JAR contains Maven metadata only. The source roots are `src/main/java` and `src/test/java`.

## Java quality checks

Run `./mvnw clean verify` with JDK 25. Pull requests run the same command on Linux. Use `./mvnw fmt:format` to format Java locally and review the diff. Formatter checks cover main and test Java. Structural size and complexity rules apply to handwritten files under `src/main/java`.

| Check | What can fail the build |
|---|---|
| Checkstyle | Packed statements, missing braces, code after an opening brace on the same line, empty catch blocks without an explanation, if-else nesting above depth 3, methods over 60 code lines, and files over 500 code lines. Blank and comment-only lines are excluded from the two size limits. |
| google-java-format | Formatting drift from the pinned four-space AOSP style. Each short switch arm can contain its result on the same line. |
| Error Prone and NullAway | Compiler-detected bugs, including ignored futures, reference equality on value types, incomplete enum switches, unintended fall-through, implicit default charset and nullness violations. NullAway checks the `app.zcat.infochat` package and its descendants. Mark a genuinely nullable value with JSpecify's `@Nullable`. |

Run `./checks/verify-java-rules.sh` to exercise the build rules themselves. It uses Bash and a temporary Maven project, checks the expected diagnostics on invalid Java, and builds valid controls. The PR job runs it even while the library source roots are empty. [Rules](config/checkstyle.xml) · [PR workflow](.github/workflows/verify.yml)

## Origin

The Maven wrapper and project license come from the [public Infochat source](https://github.com/zcat-app/infochat/tree/3757850ef7d66d4b2d62cd3cf0a0fa17c1b7e637). The wrapper files retain their Apache license headers. See [LICENSE](LICENSE) for the project license.

This temporary branch exercises the pull request verification workflow.
