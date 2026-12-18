#!/usr/bin/env bash
# Build the requested target in a temporary directory.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=${TARS_ROOT:-$(cd "$here/../../../.." && pwd)}
[[ -d $root ]] || { echo "Invalid TARS_ROOT: $root" >&2; exit 1; }
root=$(cd "$root" && pwd)
require_sdk() {
    [[ -e $1 ]] || {
        echo "Missing $1. Set TARS_ROOT or initialize the $2 submodule. See demo/README.md." >&2
        exit 1
    }
}
compiler=$(command -v "${TARSC_DEMO:-${TARSC_EXECUTABLE:-tarsc}}") || { echo 'Set TARSC_DEMO or add tarsc to PATH' >&2; exit 1; }
[[ $compiler = /* ]] || compiler="$PWD/$compiler"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
cp "$here"/../{Hello,UserService}.tars .
target=${1:-android}
case "$target" in
    server)
        go_sdk=${TARSGO_DIR:-$root/go}
        require_sdk "$go_sdk/go.mod" go
        export GOWORK=off
        "$compiler" --go_out=gen/go Hello.tars UserService.tars
        go mod init example.com/hello
        go mod edit -replace "github.com/TarsCloud/TarsGo=$go_sdk"
        cp "$here/server.go" main.go
        cp "$here/server.conf" .
        go build -mod=mod -o app .
        echo "Starting HelloObj on 127.0.0.1:10000 and UserObj on 127.0.0.1:10001"
        ./app --config=server.conf ;;
    cpp-server)
        "$compiler" --cpp_out=gen/cpp Hello.tars UserService.tars
        if [[ -n ${TARSCPP_INSTALL:-} ]]; then
            includes=(-I"$TARSCPP_INSTALL/include")
            lib="$TARSCPP_INSTALL/lib"
        else
            includes=(-I"$root/cpp/util/include" -I"$root/cpp/servant")
            build_dir=${TARSCPP_BUILD_DIR:-$root/cpp/build-tarsc}
            if [[ -z ${TARSCPP_BUILD_DIR:-} && ! -f $build_dir/lib/libtarsservant.a ]]; then
                build_dir="$root/cpp/build"
            fi
            lib="$build_dir/lib"
        fi
        require_sdk "$lib/libtarsservant.a" cpp
        libs=(-ltarsservant -ltarsutil -lpthread -ldl)
        if [[ $(uname) == Darwin ]]; then libs+=(-liconv); fi
        cp "$here/dual.conf" hello.conf
        "${CXX:-c++}" -std=c++17 -Igen/cpp "${includes[@]}" "$here/HelloServer.cpp" -L"$lib" "${libs[@]}" -o app
        ./app --config=hello.conf ;;
    java-server|android)
        jbin=${JAVA_HOME:+$JAVA_HOME/bin/}
        if [[ $target == android ]]; then
            "$compiler" --android_out=client:gen/android Hello.tars UserService.tars
            src=gen/android/prx
            cpj=${TARS_ANDROID_CP:-$root/java/tars-android/build/libs/tars-android-2.0.0.jar:$root/java/tars-codec/build/libs/tars-codec-2.0.0.jar}
            main=AndroidClient
        else
            "$compiler" --java_out=gen/java Hello.tars UserService.tars
            src=gen/java
            cp "$here/dual.conf" hello.conf
            jars="$root/java/examples/tars-native-server/build/install/tars-native-server/lib"
            cpj=${TARSJAVA_CP:-}
            if [[ -z $cpj ]]; then
                require_sdk "$jars" java
                cpj=$(find "$jars" -name '*.jar' | paste -sd: -)
            fi
            main=HelloServer
        fi
        mkdir classes
        "${jbin}javac" -proc:none -cp "$cpj" -d classes "$src"/*/*.java "$here/$main.java"
        "${jbin}java" -cp "classes:$cpj" "$main" ;;
    csharp)
        "$compiler" --csharp_out=gen/cs Hello.tars
        compiler_cs=(csc)
        if [[ -n ${CSC_EXE:-} ]]; then compiler_cs=(mono "$CSC_EXE"); fi
        "${compiler_cs[@]}" -nologo -out:app.exe gen/cs/TestApp/*.cs "$here/Check.cs"
        mono app.exe ;;
    swift)
        "$compiler" --swift_out=models_only:gen/swift Hello.tars
        swiftc gen/swift/TestApp/*.swift "$here/main.swift" -o app
        ./app ;;
    objc)
        "$compiler" --objc_out=models_only:gen/objc Hello.tars
        clang -fobjc-arc -framework Foundation -Igen/objc gen/objc/*.m "$here/main.m" -o app
        ./app ;;
    *) echo 'Choose server, java-server, cpp-server, android, csharp, swift or objc' >&2; exit 2 ;;
esac
