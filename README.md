# Infochat v2

Infochat v2 starts as a single Java 25 library. The existing Infochat application owns all runtime behavior, transports and database migrations. This repository owns the library build and the [app-wide specification for deterministic helpers](docs/spec/deterministic-helpers.md).

The [migration plan](docs/plan/migration.md) records component ownership, model choices, migration order and proposed code-health checks.

## Build

Use JDK 25 and the included Maven wrapper. From the repository root, run:

```sh
./mvnw clean verify
```

On Windows, run `mvnw.cmd clean verify`. The build produces `target/infochat-v2-0.1.0-SNAPSHOT.jar`. The initial JAR contains Maven metadata only. The source roots are `src/main/java` and `src/test/java`.

## Origin

The Maven wrapper and project license come from the [public Infochat source](https://github.com/zcat-app/infochat/tree/3757850ef7d66d4b2d62cd3cf0a0fa17c1b7e637). The wrapper files retain their Apache license headers. See [LICENSE](LICENSE) for the project license.
