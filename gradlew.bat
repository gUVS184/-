@echo off
setlocal

set GRADLE_VERSION=7.5

if not exist "%USERPROFILE%\.gradle\wrapper\dists\gradle-%GRADLE_VERSION%-bin" (
    echo Downloading Gradle %GRADLE_VERSION%...
)

set GRADLE_USER_HOME=%USERPROFILE%\.gradle
set GRADLE_OPTS=-Xmx2048m -Dfile.encoding=UTF-8

if exist "%~dp0gradle\wrapper\gradle-wrapper.jar" (
    java -jar "%~dp0gradle\wrapper\gradle-wrapper.jar" %*
) else (
    echo ERROR: gradle-wrapper.jar not found
    exit /b 1
)
