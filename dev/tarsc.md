# Tars IDL compiler

> [TarsCpp with the unified compiler (preview)](tarscpp/tarsc.md)
Projects with the updated installer and a pinned `tarsc.lock` download from CNB Maven by default. Run `sh scripts/install-tarsc.sh` or `.\scripts\install-tarsc.ps1` from the directory containing the lock.

[Download tarsc v1.1.1](https://github.com/TarsCloud/protoc/releases/tag/v1.1.1) · [Installation guide](https://github.com/TarsCloud/protoc/blob/v1.1.1/docs/release.md)

From a local checkout of the [compiler](https://github.com/TarsCloud/protoc), use Go 1.21+ to build tarsc. This example generates code from the same hello.tars for three languages.

```bash
go build -o tarsc ./cmd/tarsc
./tarsc -o cpp:gen/cpp -o java:gen/java -o rust:gen/rust --manifest_out=gen/files.json hello.tars
```

Review gen/files.json for output paths. See docs/distribution.md in the same compiler revision for prebuilt packages and compatibility limits. Keep the existing generator for production projects until your runtime passes migration checks.

[Sharing tarsc across Java, Kotlin and Rust (preview)](tarsc-jvm-rust.md)

- [Go compiler (preview)](tarsgo/tarsc.md)
- [Python Hello (preview)](../hello-world/tarspython.md)

- [C#, Swift, Objective-C and independent tools (preview)](tarsc-other-tools.md)

- [Migration and rollback (preview)](tarsc-migration.md)
