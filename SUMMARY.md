# Table of contents

- [README](README.md)
- [CLA](cla.md)
- [LICENSE](LICENSE.md)

## Intro <a id="intro"></a>

- [Introduction](base/tars-intro.md)
- [Base Concept](base/tars-concept.md)
- [Tars Protocol](base/tars-protocol.md)
- [Tars IDL compiler](dev/tarsc.md)
  - [Mobile and C# generator modes](dev/tarsc/README.md)
    - [Android](dev/tarsc/android.md)
    - [C#](dev/tarsc/csharp.md)
    - [Swift](dev/tarsc/swift.md)
    - [Objective-C](dev/tarsc/objc.md)
  - [Compiler and runtime versions](dev/tarsc/versions.md)
  - [Run the examples](dev/tarsc/demo/README.md)
- [Migration and rollback (preview)](dev/tarsc-migration.md)
- [Sharing tarsc across Java, Kotlin and Rust (preview)](dev/tarsc-jvm-rust.md)
- [C#, Swift, Objective-C and independent tools (preview)](dev/tarsc-other-tools.md)
- [Python Hello (preview)](hello-world/tarspython.md)
- [Tup Protocol](base/tars-tup.md)

## Deploy <a id="deploy"></a>

- [Tars Deploy](installation/README.md)
- [Docker Installation](installation/docker-install.md)
- [Mysql Installation](installation/mysql.md)
- [Linux/Mac Compiler & Deploy](installation/source.md)
- [Windows Compiler & Deploy](installation/source-windows.md)
- [Deploy By Docker](installation/docker.md)
- [Deploy In K8s](installation/k8s-docker-1.md)
- [Alternative To Deploy In K8s](installation/k8s-docker-2.md)
- [TarsNode Deploy](installation/node.md)
- [Tars Upldate & Expand](installation/expand.md)
- [TarsWeb](installation/web.md)

## Start <a id="enter"></a>

- [Development Environment Setup](env/README.md)
  - [TarsCPP](env/tarscpp.md)
  - [TarsGo](env/tarsgo.md)
  - [TarsJava](env/tarsjava.md)
  - [TarsPHP](env/tarsphp.md)
  - [Tars.js](env/tars.js.md)
- [Hello World](hello-world/README.md)
  - [TarsGo Helloworld](hello-world/tarsgo.md)
  - [TarsJava Helloworld](hello-world/tarsjava.md)
  - [TarsCPP Helloworld](hello-world/tarscpp.md)
  - [TarsPHP Helloworld](hello-world/tarsphp.md)
  - [Tars.js Helloworld](hello-world/tars.js.md)

## benchmark tool <a id="benchmark"></a>

- [Benchmark Tool](benchmark/README.md)
- [Tool Build](benchmark/build.md)
- [Http protocol benchmark](benchmark/http-guide.md)
- [Tars protocol benchmark](benchmark/tars-guide.md)
- [Develop](benchmark/develop.md)

## TarsCPP <a id="TarsCPP"></a>

- [Building TarsCpp with tarsc](dev/tarscpp/tarsc.md)
- [Guide for Use](dev/tarscpp/tars-guide.md)
- [Development Specification](dev/tarscpp/tars-spec.md)
- [Service Thread Description](dev/tarscpp/tars-server-thread.md)
- [Protobuf Support](dev/tarscpp/tars-protobuf.md)
- [Thirdpart Protocol support](dev/tarscpp/tars-thirdparty-protocol.md)
- [HTTP1 Support](dev/tarscpp/tars-http1.md)
- [HTTP2 Support](dev/tarscpp/tars-http2.md)
- [TLS Support](dev/tarscpp/tars-tls.md)
- [Cookie Support](dev/tarscpp/tars-cookie.md)
- [Performance](dev/tarscpp/tars-performance.md)
- [Build and install TarsCpp](dev/tarscpp/tars-2.0-update.md)
- [Example](demo/tarscpp/README.md)
  - [Tars C++ QuickStart](demo/tarscpp/tars_cpp_quickstart.md)
  - [Tars C++ Http Demo](demo/tarscpp/tars_cpp_http_demo.md)
  - [Tars C++ Push Demo](demo/tarscpp/tars_push.md)
  - [Tars C++ Corotine Demo](demo/tarscpp/tars_co.md)

## TarsJava <a id="TarsJava"></a>

- [Quick Start](dev/tarsjava/tars-quick-start.md)
- [Tutorials]
  - [Tars Service Development](dev/tarsjava/tars-tutorials.md)
  - [HTTP Service Development](dev/tarsjava/tars-http-server.md)
  - [Tars File Reference](dev/tarsjava/tars-reference.md)
- [Performance Test]
  - [Tars Java Stress ](dev/tarsjava/stress-testing.md)

## TarsGo <a id="TarsGo"></a>

- [Go compiler (preview)](dev/tarsgo/tarsc.md)

- [Guide for Use](dev/tarsgo/README.md)
- [pb2tarsgo](dev/tarsgo/pb2tarsgo.md)
- [Performance](dev/tarsgo/performance.md)
- [Example](demo/tarsgo.md)

## TarsPHP <a id="TarsPHP"></a>

- [Environment building]()
  - [Build php environment](dev/tarsphp/Environment/php.md)
  - [Use docker](dev/tarsphp/Environment/docker.md)
- [Quick Start](dev/tarsphp/QuickStart/introduce.md)
  - [Build HttpServer](dev/tarsphp/QuickStart/tars-http-server.md)
  - [Build TimerServer](dev/tarsphp/QuickStart/tars-timer-server.md)
  - [Build TcpServer](dev/tarsphp/QuickStart/tars-tcp-server.md)
  - [Build WebSocketServer](dev/tarsphp/QuickStart/tars-websocket-server.md)
  - [Barrage Activity Combat](dev/tarsphp/QuickStart/tars-act-demo.md)
- [Framework Introduction](dev/tarsphp/Framework/introduce.md)
  - [tars-server](dev/tarsphp/Framework/tars-server.md)
  - [tars-client](dev/tarsphp/Framework/tars-client.md)
  - [tars-config](dev/tarsphp/Framework/tars-config.md)
  - [tars-deploy](dev/tarsphp/Framework/tars-deploy.md)
  - [tars-extension](dev/tarsphp/Framework/tars-extension.md)
  - [tars-log](dev/tarsphp/Framework/tars-log.md)
  - [tars-monitor](dev/tarsphp/Framework/tars-monitor.md)
  - [tars-registry](dev/tarsphp/Framework/tars-registry.md)
  - [tars-report](dev/tarsphp/Framework/tars-report.md)
  - [tars-utils](dev/tarsphp/Framework/tars-utils.md)
  - [tars2php](dev/tarsphp/Framework/tars2php.md)
- [Advanced applications]()
  - [How PHP's Swoole Framework Accesses Tars](dev/tarsphp/Advanced/swoole-suport-tars.md)
  - [Use with thinkphp](dev/tarsphp/Advanced/thinkphp.md)
  - [Use with Swoft](dev/tarsphp/Advanced/swoft.md)
  - [Combined with Laravel](dev/tarsphp/Advanced/laravel.md)
  - [Combined with Yii2](dev/tarsphp/Advanced/yii2.md)
  - [Continuous Integration Solution](dev/tarsphp/Advanced/ci.md)
- [Other]()
  - [Frequently Asked Questions](dev/tarsphp/Question/index.md)
  - [How to Debug](dev/tarsphp/Question/debug.md)
  - [changelog](dev/tarsphp/Question/changelog.md)
  - [Other external documents](dev/tarsphp/Question/outsource.md)

## Tars.js <a id="Tars.js"></a>

- [Guide for Use](dev/tars.js/README.md)

* [@tars/nodetools-cli](dev/tars.js/nodetools-cli.md)

- [@tars/stream](dev/tars.js/tars-stream.md)
- [@tars/rpc](dev/tars.js/tars-rpc.md)
- [@tars/logs](dev/tars.js/tars-logs.md)
- [@tars/config](dev/tars.js/tars-config.md)
- [@tars/monitor](dev/tars.js/tars-monitor.md)
- [@tars/notify](dev/tars.js/tars-notify.md)
- [@tars/utils](dev/tars.js/tars-utils.md)
- [@tars/dyeing](dev/tars.js/tars-dyeing.md)
- [@tars/node-agent](dev/tars.js/tars-node-agent.md)
- [@tars/winston-tars](dev/tars.js/tars-winston-tars.md)
- [tars2node](dev/tars.js/tars2node.md)

## TarsAndroid <a id="TarsAndroid"></a>

- [Android client guide](dev/tarsandroid/README.md)
- [Add the Android runtime to an existing project](dev/tarsandroid/install.md)
- [Run Hello on the JVM and Android emulator](dev/tarsandroid/quickstart.md)
- [Build an Android app from scratch](dev/tarsandroid/app.md)
- [Generate Java models and proxies](dev/tarsandroid/generator.md)
- [Check User field bytes offline](dev/tarsandroid/codec.md)
- [Connections, futures and out parameters](dev/tarsandroid/client.md)
- [Call a Java proxy from a Kotlin coroutine](dev/tarsandroid/kotlin.md)
- [Manage connections and lifecycle](dev/tarsandroid/connection.md)
- [Distinguish timeouts, failed calls and business errors](dev/tarsandroid/exception.md)
- [Test against Go, Java and C++ servers](dev/tarsandroid/integration.md)
- [Release checklist](dev/tarsandroid/best-practices.md)
- [Migrate from Agent callbacks to futures](dev/tarsandroid/migration.md)
- [Query and display multiple users](dev/tarsandroid/examples.md)
- [Android troubleshooting](dev/tarsandroid/faq.md)

## TarsIOS <a id="TarsIOS"></a>

- [iOS developer guide](dev/tarsios/README.md)
- [Set up Xcode and the runtimes](dev/tarsios/install.md)
- [Run your first model locally](dev/tarsios/quickstart.md)
- [Choose a generator mode by data format](dev/tarsios/generator.md)
- [Map IDL fields to model properties](dev/tarsios/types.md)
- [Use Swift Package Manager with TarsKit](dev/tarsios/swift.md)
- [Check JSON compatibility with Codable](dev/tarsios/codable.md)
- [Inspect TarsKit field bytes](dev/tarsios/codec.md)
- [Separate Swift binary models by target](dev/tarsios/modules.md)
- [Use Objective-C models with ARC](dev/tarsios/objc.md)
- [Identify TUP data in a legacy Objective-C project](dev/tarsios/tup.md)
- [Migrate an existing Apple project](dev/tarsios/migration.md)
- [Display a local user in an iOS app](dev/tarsios/examples.md)
- [iOS troubleshooting](dev/tarsios/faq.md)

## TarsCSharp <a id="TarsCSharp"></a>

- [C# serialization and protocol guide](dev/tarscsharp/README.md)
- [Prepare the .NET environment](dev/tarscsharp/install.md)
- [Run Hello locally with .NET 8](dev/tarscsharp/quickstart.md)
- [Generated files and directory layout](dev/tarscsharp/generator.md)
- [Types, properties and defaults](dev/tarscsharp/types.md)
- [Encode and decode a structure](dev/tarscsharp/codec.md)
- [Round-trip a legacy TUP packet with UniPacket](dev/tarscsharp/tup.md)
- [Share proxies and models in a class library](dev/tarscsharp/projects.md)
- [Compare the same User across languages](dev/tarscsharp/compatibility.md)
- [Migrate from tars2cs](dev/tarscsharp/migration.md)
- [Round-trip users with lists and dictionaries](dev/tarscsharp/examples.md)
- [C# troubleshooting](dev/tarscsharp/faq.md)
- [Appendix – custom transport requirements](dev/tarscsharp/transport.md)

## Other Important Features <a id="important"></a>

- [Business configuration](dev/tars-config.md)
- [Service monitoring](dev/tars-monitor.md)
- [Template configuration](dev/tars-template.md)
- [Guidelines for Web's User System](dev/tars-web-user.md)
- [Web Management platform API](dev/tars-web-api.md)
- [Call chain](dev/tars-call-chain.md)
- [IDC Set](dev/tars-idc-set.md)
- [Auth](dev/tars-auth.md)

## Open Source Cooperation <a id="cooperation">

- [TarsFramework GitHub Cooperation Rules](cooperation/tars_framework_git_flows.md)

## FAQ <a id="question"></a>

- [Install](question/Install_faq-en.md)
- [TarsCPP](question/tarscpp-question.md)
- [TarsJava](question/tarsjava-question.md)
- [TarsPHP](question/tarsphp-question.md)
