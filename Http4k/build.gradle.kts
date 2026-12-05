plugins {
    application
    kotlin("jvm") version "2.4.21"
    id("com.gradleup.shadow") version "9.6.1"
}

repositories {
    mavenCentral()
}

application {
    mainClass.set("com.example.AppKt")
    group = "com.example"
    version = "0.0.1-SNAPSHOT"
}

kotlin {
    jvmToolchain(25)
}

dependencies {
    implementation(kotlin("stdlib-jdk8"))
    implementation(kotlin("reflect"))
    implementation(platform("org.http4k:http4k-bom:6.61.0.0"))
    implementation("org.http4k:http4k-core")
    implementation("org.http4k", "http4k-server-apache", "6.61.0.0")
    implementation("org.http4k", "http4k-format-jackson", "6.61.0.0")
    implementation("io.github.oshai:kotlin-logging-jvm:8.0.7")
    implementation("org.slf4j", "slf4j-simple", "2.0.20")

}

tasks.shadowJar {
    manifest {
        attributes("Main-Class" to application.mainClass)
    }
    mergeServiceFiles()
}
