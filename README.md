# Web-Framework Comparison

 Reactive frameworks help developers build web services for container-based environments such as ☸ Kubernetes and ⚡ serverless runtimes.

 Today, there are many mature frameworks available, including [Spring](<https://spring.io>), [Quarkus](<https://quarkus.io>), [Ktor](<https://ktor.io>), and [Http4k](<https://www.http4k.org>). Choosing between them depends on many factors, including 📝 licensing, 🕑 release frequency, 🙋 support, 🌎 ecosystem, and — especially for containerized workloads — 💪 performance.

 This project compares the runtime characteristics of **Http4k, Ktor, Quarkus, and Spring** using the same simple web-service application.

 ## What is being compared?

 Each implementation provides the following:

 - ❤️ **Kotlin** — Leverage the capabilities of Kotlin on the JVM and in native applications
- ⚡ **Reactive / non-blocking** — Support for efficient request processing
- 🧾 **JSON support** — JSON serialization and deserialization
- 🎈 **Native** — Compilation to a native executable without requiring a JVM at runtime
- 🌎 **Container** — Suitable for container-based deployment

 The benchmark compares both **JVM** and **native** builds, looking at:

 - Build time
- Artifact size
- Application startup time
- Memory consumption
- HTTP request latency

 ## Test Environment

 All tests were executed on the same **GitHub-hosted standard x64 runner**:

 - **CPU:** 4 vCPU
- **Memory:** 16 GB RAM
- **OS:** Ubuntu
- **Runner:** `ubuntu-latest`
- **Architecture:** x64

 Using the same hosted runner for all implementations provides a consistent environment for comparing the frameworks.

 ## Results

| Framework | Runtime | Status | Build | Artifact | Startup median | Startup P95 | Memory median | HTTP avg | HTTP P95 |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|
| Http4k | jvm | success | 48728 ms | 10.40 MB | 845 ms | 889 ms | 111.71 MB | 0.894 ms | 1.098 ms |
| Http4k | native | success | 125216 ms | 36.63 MB | 24 ms | 28 ms | 52.32 MB | 0.395 ms | 0.497 ms |
| Ktor | jvm | success | 48853 ms | 15.73 MB | 658 ms | 662 ms | 108.11 MB | 1.621 ms | 2.024 ms |
| Ktor | native | success | 166455 ms | 48.00 MB | 15 ms | 34 ms | 41.20 MB | 0.513 ms | 0.612 ms |
| Quarkus | jvm | success | 50170 ms | 19.03 MB | 638 ms | 808 ms | 122.73 MB | 0.909 ms | 1.185 ms |
| Quarkus | native | failed | **FAILED** | **FAILED** | **FAILED** | **FAILED** | **FAILED** | **FAILED** | **FAILED** |
| Spring | jvm | success | 65261 ms | 44.60 MB | 2405 ms | 2724 ms | 201.39 MB | 2.158 ms | 2.699 ms |
| Spring | native | success | 232517 ms | 135.19 MB | 79 ms | 90 ms | 120.37 MB | 0.475 ms | 0.869 ms |

Benchmark run: [#43](https://github.com/Tait1337/web-framework-startup-comparison/actions/runs/47525853161) on commit `70b788c`; the Quarkus native build failed, so that row has no measurements.

 ## Sample Applications

 Check out the subdirectories to build and run each sample application yourself:

* **[Spring](Spring)**<br/>
* **[Quarkus](Quarkus)**<br/>
* **[Ktor](Ktor)**<br/>
* **[Http4k](Http4k)**<br/>

