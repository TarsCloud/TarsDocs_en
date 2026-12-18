# Build and install TarsCpp

Install a C++ compiler, Git and CMake 3.16 or later. For the default MySQL build, use CMake 3.19+ and a modern C++ compiler. These examples use the default generator and disable MySQL. To include it, install its dependencies and omit `-DTARS_MYSQL=OFF`.

## Linux and macOS

```bash
git clone --recursive https://github.com/TarsCloud/TarsCpp.git
cd TarsCpp
sh scripts/install-tarsc.sh
cmake -P cmake/CheckTarsc.cmake
cmake -S . -B build -DTARS_MYSQL=OFF -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel 4
cmake --install build
```

## Windows

Install the Visual Studio Desktop development with C++ workload and open Developer PowerShell.

```powershell
git clone --recursive https://github.com/TarsCloud/TarsCpp.git
cd TarsCpp
.\scripts\install-tarsc.ps1
cmake -P cmake/CheckTarsc.cmake
cmake -S . -B build -DTARS_MYSQL=OFF
cmake --build build --config Release --parallel 4
cmake --install build --config Release
```

## Configuration and checks

Add `-DTARS_SSL=ON`, `-DTARS_HTTP2=ON` or `-DTARS_PROTOBUF=ON` during configuration as needed. Match the SDK options when building applications. Installation requires write access to the destination.

CMake checks the host compiler during configuration. If it is missing or fails verification, check the lock, offline package and cache using the [tarsc setup guide](tarsc.md). After installation, follow [Hello World](../../hello-world/tarscpp.md) to create a service.
