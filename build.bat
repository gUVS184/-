@echo off
setlocal enabledelayedexpansion

echo ====================================
echo 安卓语音监听器 - 手动构建工具
echo ====================================
echo.

REM 设置路径
set PROJECT_DIR=%~dp0
set ANDROID_SDK=C:\Users\Administrator\AppData\Local\Android\Sdk
set BUILD_TOOLS=%ANDROID_SDK%\build-tools\33.0.0
set PLATFORM=%ANDROID_SDK%\platforms\android-33
set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot

REM 检查 Android SDK
if not exist "%PLATFORM%\android.jar" (
    echo [错误] 未找到 Android SDK
    echo 请安装 Android Studio 或配置 Android SDK
    echo.
    echo 本项目已创建在桌面上: VoiceMonitor
    echo 您可以:
    echo 1. 安装 Android Studio
    echo 2. 打开此项目文件夹
    echo 3. 使用 Build ^> Build APK 来构建
    echo.
    pause
    exit /b 1
)

echo [1/7] 清理构建目录...
if exist app\build rmdir /s /q app\build 2>nul
mkdir app\build\classes 2>nul
mkdir app\build\dex 2>nul
mkdir app\build\apk 2>nul
mkdir app\build\apk\res 2>nul

echo [2/7] 编译 Java 源代码...
"%JAVA_HOME%\bin\javac.exe" -encoding UTF-8 -source 1.8 -target 1.8 ^
    -bootclasspath "%JAVA_HOME%\jre\lib\rt.jar" ^
    -classpath "%PLATFORM%\android.jar" ^
    -d app\build\classes ^
    app\src\main\java\com\voicemonitor\app\MainActivity.java

if errorlevel 1 (
    echo [错误] Java 编译失败
    pause
    exit /b 1
)

echo [3/7] 转换为 DEX 格式...
if exist "%BUILD_TOOLS%\d8.bat" (
    call "%BUILD_TOOLS%\d8.bat" --lib "%PLATFORM%\android.jar" ^
        --output app\build\dex ^
        app\build\classes\com\voicemonitor\app\*.class
) else (
    echo [警告] 未找到 d8 工具
)

echo [4/7] 编译资源文件...
if exist "%BUILD_TOOLS%\aapt.exe" (
    "%BUILD_TOOLS%\aapt.exe" package -f -m ^
        -J app\build ^
        -M app\src\main\AndroidManifest.xml ^
        -S app\src\main\res ^
        -I "%PLATFORM%\android.jar"
)

echo [5/7] 打包 APK...
if exist "%BUILD_TOOLS%\aapt.exe" (
    "%BUILD_TOOLS%\aapt.exe" package -f ^
        -M app\src\main\AndroidManifest.xml ^
        -S app\src\main\res ^
        -I "%PLATFORM%\android.jar" ^
        -F app\build\apk\VoiceMonitor-unsigned.apk
)

echo.
echo ====================================
echo 构建过程说明
echo ====================================
echo.
echo 由于缺少完整的 Android 构建工具链，
echo 无法生成最终的 APK 文件。
echo.
echo 推荐方法：
echo 1. 安装 Android Studio (免费)
echo    下载: https://developer.android.com/studio
echo.
echo 2. 打开项目文件夹: 
echo    %PROJECT_DIR%
echo.
echo 3. 在 Android Studio 中:
echo    - Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
echo    - APK 会生成在 app\build\outputs\apk\debug\
echo.
echo 项目已完全准备就绪，所有代码和资源文件都已创建。
echo.
pause
