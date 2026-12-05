@rem
@rem Copyright 2015 the original author or authors.
@rem
@rem Licensed under the Apache License, Version 2.0 (the "License");
@rem you may not use this file except in compliance with the License.
@rem You may obtain a copy of the License at
@rem
@rem      https://www.apache.org/licenses/LICENSE-2.0
@rem
@rem Unless required by applicable law or agreed to in writing, software
@rem distributed under the License is distributed on an "AS IS" BASIS,
@rem WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
@rem See the License for the specific language governing permissions and
@rem limitations under the License.
@rem
@rem SPDX-License-Identifier: Apache-2.0
@rem

@if "%DEBUG%"=="" @echo off
@rem ##########################################################################
@rem
@rem  spring startup script for Windows
@rem
@rem ##########################################################################

@rem Set local scope for the variables, and ensure extensions are enabled
setlocal EnableExtensions

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
@rem This is normally unused
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%..

@rem Resolve any "." and ".." in APP_HOME to make it shorter.
for %%i in ("%APP_HOME%") do set APP_HOME=%%~fi

@rem Add default JVM options here. You can also use JAVA_OPTS and SPRING_OPTS to pass JVM options to this script.
set DEFAULT_JVM_OPTS=

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if %ERRORLEVEL% equ 0 goto execute

echo. 1>&2
echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH. 1>&2
echo. 1>&2
echo Please set the JAVA_HOME variable in your environment to match the 1>&2
echo location of your Java installation. 1>&2

"%COMSPEC%" /c exit 1

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto execute

echo. 1>&2
echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME% 1>&2
echo. 1>&2
echo Please set the JAVA_HOME variable in your environment to match the 1>&2
echo location of your Java installation. 1>&2

"%COMSPEC%" /c exit 1

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\lib\spring-0.0.1-SNAPSHOT-plain.jar;%APP_HOME%\lib\jackson-databind-2.21.8.jar;%APP_HOME%\lib\jackson-core-2.21.8.jar;%APP_HOME%\lib\jackson-module-kotlin-2.21.8.jar;%APP_HOME%\lib\kotlin-reflect-2.4.21.jar;%APP_HOME%\lib\kotlinx-coroutines-reactive-1.11.0.jar;%APP_HOME%\lib\kotlinx-coroutines-core-jvm-1.11.0.jar;%APP_HOME%\lib\kotlinx-coroutines-reactor-1.11.0.jar;%APP_HOME%\lib\kotlin-stdlib-2.4.21.jar;%APP_HOME%\lib\spring-boot-starter-webflux-4.2.0.jar;%APP_HOME%\lib\reactor-kotlin-extensions-1.3.3.jar;%APP_HOME%\lib\annotations-23.0.0.jar;%APP_HOME%\lib\spring-boot-starter-jackson-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-reactor-netty-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-4.2.0.jar;%APP_HOME%\lib\spring-boot-reactor-4.2.0.jar;%APP_HOME%\lib\spring-boot-webflux-4.2.0.jar;%APP_HOME%\lib\spring-boot-jackson-4.2.0.jar;%APP_HOME%\lib\jackson-core-3.1.8.jar;%APP_HOME%\lib\jackson-databind-3.1.8.jar;%APP_HOME%\lib\jackson-annotations-2.21.jar;%APP_HOME%\lib\spring-webflux-7.1.0.jar;%APP_HOME%\lib\spring-boot-reactor-netty-4.2.0.jar;%APP_HOME%\lib\reactor-netty-http-1.4.0.jar;%APP_HOME%\lib\reactor-netty-core-1.4.0.jar;%APP_HOME%\lib\reactor-core-3.9.0.jar;%APP_HOME%\lib\spring-boot-starter-logging-4.2.0.jar;%APP_HOME%\lib\spring-boot-autoconfigure-4.2.0.jar;%APP_HOME%\lib\jakarta.annotation-api-3.0.0.jar;%APP_HOME%\lib\snakeyaml-2.7.jar;%APP_HOME%\lib\spring-boot-web-server-4.2.0.jar;%APP_HOME%\lib\spring-boot-http-codec-4.2.0.jar;%APP_HOME%\lib\spring-boot-netty-4.2.0.jar;%APP_HOME%\lib\spring-boot-4.2.0.jar;%APP_HOME%\lib\reactive-streams-1.0.4.jar;%APP_HOME%\lib\spring-web-7.1.0.jar;%APP_HOME%\lib\spring-context-7.1.0.jar;%APP_HOME%\lib\spring-aop-7.1.0.jar;%APP_HOME%\lib\spring-beans-7.1.0.jar;%APP_HOME%\lib\spring-expression-7.1.0.jar;%APP_HOME%\lib\spring-core-7.1.0.jar;%APP_HOME%\lib\micrometer-observation-1.18.0.jar;%APP_HOME%\lib\micrometer-commons-1.18.0.jar;%APP_HOME%\lib\jspecify-1.0.1.jar;%APP_HOME%\lib\logback-classic-1.6.6.jar;%APP_HOME%\lib\log4j-to-slf4j-2.26.1.jar;%APP_HOME%\lib\jul-to-slf4j-2.0.20.jar;%APP_HOME%\lib\logback-core-1.6.6.jar;%APP_HOME%\lib\slf4j-api-2.0.20.jar;%APP_HOME%\lib\log4j-api-2.26.1.jar;%APP_HOME%\lib\netty-codec-http2-4.2.20.Final.jar;%APP_HOME%\lib\netty-codec-http3-4.2.20.Final.jar;%APP_HOME%\lib\netty-handler-proxy-4.2.20.Final.jar;%APP_HOME%\lib\netty-codec-http-4.2.20.Final.jar;%APP_HOME%\lib\netty-resolver-dns-native-macos-4.2.20.Final-osx-x86_64.jar;%APP_HOME%\lib\netty-resolver-dns-classes-macos-4.2.20.Final.jar;%APP_HOME%\lib\netty-resolver-dns-4.2.20.Final.jar;%APP_HOME%\lib\netty-transport-native-epoll-4.2.20.Final-linux-x86_64.jar;%APP_HOME%\lib\netty-codec-compression-4.2.20.Final.jar;%APP_HOME%\lib\netty-codec-native-quic-4.2.20.Final-linux-x86_64.jar;%APP_HOME%\lib\netty-codec-native-quic-4.2.20.Final-linux-aarch_64.jar;%APP_HOME%\lib\netty-codec-native-quic-4.2.20.Final-osx-x86_64.jar;%APP_HOME%\lib\netty-codec-native-quic-4.2.20.Final-osx-aarch_64.jar;%APP_HOME%\lib\netty-codec-native-quic-4.2.20.Final-windows-x86_64.jar;%APP_HOME%\lib\netty-codec-classes-quic-4.2.20.Final.jar;%APP_HOME%\lib\netty-handler-4.2.20.Final.jar;%APP_HOME%\lib\netty-codec-dns-4.2.20.Final.jar;%APP_HOME%\lib\netty-codec-socks-4.2.20.Final.jar;%APP_HOME%\lib\netty-codec-base-4.2.20.Final.jar;%APP_HOME%\lib\netty-transport-classes-epoll-4.2.20.Final.jar;%APP_HOME%\lib\netty-transport-native-unix-common-4.2.20.Final.jar;%APP_HOME%\lib\netty-transport-4.2.20.Final.jar;%APP_HOME%\lib\netty-buffer-4.2.20.Final.jar;%APP_HOME%\lib\netty-resolver-4.2.20.Final.jar;%APP_HOME%\lib\netty-common-4.2.20.Final.jar;%APP_HOME%\lib\commons-logging-1.4.0.jar


@rem Execute spring
@rem endlocal doesn't take effect until after the line is parsed and variables are expanded
@rem which allows us to clear the local environment before executing the java command
endlocal & "%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %SPRING_OPTS%  -classpath "%CLASSPATH%" com.example.AppKt %* & call :exitWithErrorLevel

:exitWithErrorLevel
@rem Use "%COMSPEC%" /c exit to allow operators to work properly in scripts
"%COMSPEC%" /c exit %ERRORLEVEL%
