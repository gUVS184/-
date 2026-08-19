@echo off
echo 正在构建 APK...
echo.

REM 检查 Android SDK
set ANDROID_SDK_ROOT=C:\Users\Administrator\AppData\Local\Android\Sdk
if not exist "%ANDROID_SDK_ROOT%" (
    echo 错误: 未找到 Android SDK
    echo 请安装 Android Studio 或 Android SDK
    pause
    exit /b 1
)

REM 设置环境变量
set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot
set PATH=%JAVA_HOME%\bin;%PATH%

REM 手动编译
echo 步骤 1: 清理旧文件...
if exist app\build rmdir /s /q app\build
mkdir app\build\intermediates\classes
mkdir app\build\outputs\apk\release

echo 步骤 2: 编译 Java 源代码...
javac -source 1.8 -target 1.8 -cp "%ANDROID_SDK_ROOT%\platforms\android-33\android.jar" -d app\build\intermediates\classes app\src\main\java\com\voicemonitor\app\MainActivity.java

if errorlevel 1 (
    echo 编译失败
    pause
    exit /b 1
)

echo.
echo 构建完成！
echo 注意: 需要使用完整的 Android 构建工具链来生成 APK
echo 建议安装 Android Studio 并使用 gradlew assembleRelease
pause
