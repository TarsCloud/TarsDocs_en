# Install the host compiler

For an SDK project, follow the [compiler guide](../tarsc.md) and use the project's pinned installer. For independent examples, put the host binary on PATH and check it before generating.

```sh
command -v tarsc
tarsc --version
tarsc --list-langs
```

To build a separate demo binary from a workspace containing protoc, run these commands in its parent directory.

```sh
export TARS_ROOT="$PWD"
tools_dir=$(mktemp -d)
(cd protoc && go build -o "$tools_dir/tarsc" ./cmd/tarsc)
export PATH="$tools_dir:$PATH"
export TARSC_DEMO="$tools_dir/tarsc"
```

Keep these variables in each terminal used for the [examples](demo/README.md). Use [matching runtimes](versions.md) and leave SDK locks unchanged.
