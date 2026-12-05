plugins {
	id("io.quarkus") version "4.0.1"
		kotlin("plugin.allopen") version "2.4.21"
		kotlin("jvm") version "2.4.21"
}

group = "com.example"
version = "0.0.1-SNAPSHOT"
repositories {
	mavenCentral()
}

kotlin {
	jvmToolchain(25)
}

dependencies {
	implementation(enforcedPlatform("io.quarkus.platform:quarkus-bom:4.0.1"))
	implementation("io.quarkus:quarkus-arc")
	implementation("io.quarkus:quarkus-rest")
	implementation("io.quarkus:quarkus-rest-jackson")
	implementation("jakarta.ws.rs:jakarta.ws.rs-api:4.0.0")
	implementation("jakarta.inject:jakarta.inject-api:2.0.1")
}
