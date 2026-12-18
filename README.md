[点我查看中文版](https://tarscloud.github.io/TarsDocs/)

# Tars

- Twitter: [@TarsCloud](https://twitter.com/TarsCloud)
- [Mailing List](https://groups.google.com/g/tars-foundation-information)
- [Official Website](http://tarscloud.org/)
- [News](https://tarscloud.org/feed/newsroom)
- qq group code-1: 579079160 
- qq group code-2: 669339903
- WeChat: TarsCloud
- [For more information, please contact TarsCloud](https://tarscloud.org/about/contacts)

## What is Tars?

Tars comes from the robot in Interstellar movie. Tars is a high-performance RPC framework based on name service and Tars protocol, also integrated administration platform, and implemented hosting-service via flexible schedule.

Tars, aka TAF(Total Application Framework), has been used in Tencent since 2008. It supports C++,Java,Nodejs and php for now. This framework offers a set of solution for development, maintenance and testing, which making develop, deploy and testing service efficiently.
It integrated extensible protocol for encoding/decoding, high-performance RPC communication framework, name service, monitor, statistics and configuration. You can use it to develop your reliable distributed application based on microservice fast, and reach fully efficient service management.

Nowadays it's used by hundreds of bussiness in Tencent, services that developed base on TAF run on 16 thousands of machines.

See the detailed introduction [SUMMARY.md](SUMMARY.md).

## Supported platforms
For now it supports OS as below:

- Linux
- Windows
- Mac

## Supported languages

For now it supports following languages:

- C++
- Java
- Nodejs
- PHP
- Go
 
<!-- ## Installation 

1. If you are new to Tars, please read documentation [Deploy.md](Deploy.md).
2. First deploy, please read documentation [Install.md](Install.md).
3. Install by docker, detail information: [TarsDocker](https://github.com/TarsCloud/TarsDocker)。 -->

## Mobile and C# development

Check [runtime versions](dev/tarsc/versions.md) before choosing a generator mode. A generated proxy can require a separate network implementation.

| Guide | Models and codecs | Network RPC client | RPC server |
| --- | --- | --- | --- |
| [Android](dev/tarsandroid/README.md) | Java models and field codecs usable from Kotlin | Direct Tars v1 TCP | None |
| [iOS · Swift](dev/tarsios/README.md) | Codable models and TarsKit for scalars and byte vectors | None bundled | None |
| [iOS · Objective-C](dev/tarsios/objc.md) | Foundation models and a separate legacy TUP runtime | Default proxies are placeholders | None |
| [C#](dev/tarscsharp/README.md) | .NET models and field codecs with separate legacy TUP support | None bundled. Examples use local dispatch | None |

## Submodule

Directory         |Features
------------------|----------------
framework         |Source code implementation of C++ language framework basic service
cpp               |C++ language framework rpc source code implementation
java              |java language framework rpc source code implementation
go                |go language framework rpc source code implementation
nodejs            |nodejs language framework rpc source code implementation
php               |php language framework rpc source code implementation
tup               |source code implementation of tup group protocol in each language
web               |manage tars web source implementation
docker            |build tars docker script

## License

The open-source protocol Tars used is BSD-3-Clause, see [LICENSE.md](https://github.com/TarsCloud/TarsDocs_en/blob/master/LICENSE).

## Contributing

If you meet any problems never found in historical issues, please submit one!

If you find any bugs or get any new ideas, please submit PR!

**Note: Before you submit PR, please check whether you signed [CLA](cla.md)!!**

