# Using Protobuf with TarsCpp

Use [tarsc](tarsc.md) for `.tars` files. For `.proto` files, Google `protoc` generates messages and the TarsCpp plugin `pb2tarscpp` generates RPC interfaces.

## Build the plugin

Install the host tarsc following the [SDK build guide](tars-2.0-update.md). The plugin is disabled by default. Run these commands from the TarsCpp source root.

```bash
cmake -S . -B build-pb -DTARS_PROTOBUF=ON -DTARS_MYSQL=OFF
cmake --build build-pb --config Release --parallel 4
cmake --install build-pb --config Release
```

## Hello.proto

```protobuf
syntax = "proto2";

option cc_generic_services=false;

package TestApp;

message PbRequest {
    required int32 a = 1;
    required int32 b = 2;
}

message PbResponse {
    required int32 c = 1;
}

service Hello {
    rpc add(PbRequest) returns (PbResponse) {
    }
}
```

Save the example as `Hello.proto`. Setting `cc_generic_services=false` leaves service generation to the plugin. Use a `protoc` on PATH matching the Protobuf library and adjust the plugin path to your SDK installation.

```bash
mkdir -p gen
protoc -I . --plugin=protoc-gen-custom=/usr/local/tars/cpp/tools/pb2tarscpp --custom_out=gen --cpp_out=gen Hello.proto
```

Add `gen` to the include path, compile `Hello.pb.cc` and link Protobuf and TarsCpp. Messages are declared in `Hello.pb.h` and RPC interfaces in `Hello.tars.h`. Projects using the SDK’s `makefile.tars` can run `make` after checking the plugin path and `protoc`.
