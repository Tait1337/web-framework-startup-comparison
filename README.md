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
| Http4k | jvm | success | 48573 ms | 10.40 MB | 833 ms | 908 ms | 110.91 MB | 1.021 ms | 1.432 ms |
| Http4k | native | success | 129046 ms | 36.63 MB | 27 ms | 42 ms | 52.52 MB | 0.299 ms | 0.344 ms |
| Ktor | jvm | success | 56611 ms | 15.73 MB | 833 ms | 854 ms | 107.80 MB | 1.922 ms | 2.658 ms |
| Ktor | native | success | 93508 ms | 48.00 MB | 10 ms | 25 ms | 41.55 MB | 0.304 ms | 0.346 ms |
| Quarkus | jvm | success | 57265 ms | 21.16 MB | 966 ms | 1254 ms | 130.70 MB | 1.782 ms | 2.157 ms |
| Quarkus | native | success | 216780 ms | 56.63 MB | 32 ms | 46 ms | 55.23 MB | 0.383 ms | 0.455 ms |
| Spring | jvm | success | 74341 ms | 44.60 MB | 3039 ms | 3293 ms | 199.40 MB | 1.899 ms | 2.481 ms |
| Spring | native | success | 296651 ms | 135.19 MB | 85 ms | 97 ms | 120.86 MB | 0.379 ms | 0.455 ms |

Benchmark run: [#44](https://github.com/Tait1337/web-framework-startup-comparison/actions/runs/47527606112) on commit `4e641f4`.

 ## Sample Applications

 Check out the subdirectories to build and run each sample application yourself:

* **[Spring](Spring)**<br/>
* **[Quarkus](Quarkus)**<br/>
* **[Ktor](Ktor)**<br/>
* **[Http4k](Http4k)**<br/>

