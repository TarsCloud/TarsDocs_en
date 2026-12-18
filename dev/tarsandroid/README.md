# Android client guide

Java and Kotlin apps can use TarsClient for direct Tars v1 TCP calls to a configured endpoint and object name. The client provides no registry discovery or server listener.

Check the [SDK revisions](../tarsc/versions.md) first. TarsJava 6792788 lacks the two runtime modules. For an existing project, [install the runtime](install.md). For a new project, [build an APK](app.md). For data exchange alone, try the [offline codec](codec.md).

## In this guide

- [Add the Android runtime to an existing project](install.md)
- [Run Hello on the JVM and Android emulator](quickstart.md)
- [Build an Android app from scratch](app.md)
- [Generate Java models and proxies](generator.md)
- [Check User field bytes offline](codec.md)
- [Connections, futures and out parameters](client.md)
- [Call a Java proxy from a Kotlin coroutine](kotlin.md)
- [Manage connections and lifecycle](connection.md)
- [Distinguish timeouts, failed calls and business errors](exception.md)
- [Test against Go, Java and C++ servers](integration.md)
- [Release checklist](best-practices.md)
- [Migrate from Agent callbacks to futures](migration.md)
- [Query and display multiple users](examples.md)
- [Android troubleshooting](faq.md)
