# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Test Commands

```bash
# Run all tests
mvn test

# Run a single test class
mvn test -Dtest=JDBCTest

# Run a specific test method
mvn test -Dtest=JDBCTest#methodName

# Check code formatting (Google Java Format, AOSP style)
mvn spotless:check

# Apply code formatting
mvn spotless:apply

# Build JAR
mvn clean package

# Run GraalVM native-image tests
mvn -Pnative test

# Build native library for current platform (requires gcc, make, perl)
make native

# Cross-compile native libraries for all platforms (requires Docker)
make native-all
```

## Commit Convention

Commits follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/): `type: description`. Do not force push to PR branches.

## Architecture

This is a JDBC driver for SQLite that bundles platform-specific native libraries (`.dll`/`.dylib`/`.so`) inside the JAR, extracted automatically at runtime via `SQLiteJDBCLoader`.

**Call chain**: `org.sqlite.JDBC` (Driver) → `JDBC4Connection` → `JDBC3Connection` → `org.sqlite.core.DB` (abstract) → `org.sqlite.core.NativeDB` (JNI bridge to C)

**Key packages**:

| Package | Role |
|---|---|
| `org.sqlite` | Public API: `JDBC`, `SQLiteConnection`, `SQLiteConfig`, `SQLiteDataSource`, `Function`, `Collation` |
| `org.sqlite.core` | `DB` (central DB abstraction ~49KB), `NativeDB` (JNI methods), base Statement/ResultSet classes |
| `org.sqlite.jdbc3` / `jdbc4` | JDBC 3/4 implementations of Connection, Statement, ResultSet, DatabaseMetaData |
| `org.sqlite.util` | `OSInfo` (platform detection), `SQLiteJDBCLoader` (native lib extraction), `LibraryLoaderUtil` |
| `org.sqlite.javax` | Connection pooling (`SQLiteConnectionPoolDataSource`) |
| `org.sqlite.date` | Date formatting utilities (Apache Commons Lang derived) |

**Native library loading**: `SQLiteJDBCLoader` detects OS/arch via `OSInfo`, extracts the matching native binary from the JAR's `/org/sqlite/native/` resources, and loads it via `System.loadLibrary`. The `NativeDB.c` file (~57KB) is the JNI C implementation.

**Configuration**: `SQLiteConfig` (48KB) handles all SQLite PRAGMAs and connection options. Connection strings follow `jdbc:sqlite:<path>` (or `jdbc:sqlite::memory:` for in-memory).

**Java 9 modules**: The `src/main/java9/` directory contains the `module-info.java` compiled separately by `maven-compiler-plugin` to produce a Multi-Release JAR.

**GraalVM native-image**: Supported via configuration in `src/test/resources/META-INF/native-image/`. The `MultipleClassLoaderTest` is excluded from native profile runs.

## Version Updates

To update the bundled SQLite version: edit `VERSION` file, then update `pom.xml` version to `${VERSION}.0-SNAPSHOT`.
