# 语音监听器 - 使用指南

## 📱 应用说明

这是一个实时语音监听应用，可以将手机麦克风录制的声音同步播放到耳机中。

### 功能特性
- ✅ 实时麦克风录音
- ✅ 耳机同步播放（零延迟）
- ✅ 简洁易用的界面
- ✅ 一键开始/停止

---

## 🔧 如何构建 APK

### 方法一：使用 Android Studio（强烈推荐）

1. **下载并安装 Android Studio**
   - 访问：https://developer.android.com/studio
   - 下载并安装最新版本

2. **打开项目**
   - 启动 Android Studio
   - 选择 "Open an Existing Project"
   - 浏览到：`C:\Users\Administrator\Desktop\VoiceMonitor`

3. **等待同步**
   - Android Studio 会自动下载所需的依赖
   - 等待 Gradle 同步完成（首次可能需要几分钟）

4. **构建 APK**
   - 点击菜单：`Build` → `Build Bundle(s) / APK(s)` → `Build APK(s)`
   - 等待构建完成
   - 构建成功后会弹出通知，点击 "locate" 可找到 APK

5. **APK 位置**
   ```
   VoiceMonitor\app\build\outputs\apk\debug\app-debug.apk
   ```

### 方法二：使用命令行（需要配置环境）

如果您已经配置好 Android SDK：

```bash
cd C:\Users\Administrator\Desktop\VoiceMonitor
gradlew assembleDebug
```

生成的 APK 在：`app\build\outputs\apk\debug\app-debug.apk`

---

## 📦 安装 APK

1. 将生成的 APK 文件复制到手机
2. 在手机上打开文件管理器，找到 APK 文件
3. 点击安装（首次需要允许"未知来源"）
4. 安装完成后打开应用

---

## 🎯 使用方法

1. **插入耳机**
   - 使用有线耳机或蓝牙耳机

2. **打开应用**
   - 点击桌面上的"语音监听器"图标

3. **授予权限**
   - 首次使用时会请求录音权限
   - 点击"允许"

4. **开始监听**
   - 点击"开始监听"按钮
   - 现在可以在耳机中听到自己的声音了

5. **停止监听**
   - 点击"停止监听"按钮即可

---

## 📂 项目结构

```
VoiceMonitor/
├── app/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/voicemonitor/app/
│   │       │   └── MainActivity.java          # 主要逻辑
│   │       ├── res/
│   │       │   ├── layout/
│   │       │   │   └── activity_main.xml     # UI 布局
│   │       │   └── values/
│   │       │       ├── strings.xml           # 字符串资源
│   │       │       └── colors.xml            # 颜色定义
│   │       └── AndroidManifest.xml           # 应用配置
│   └── build.gradle                          # 应用级构建配置
├── build.gradle                              # 项目级构建配置
├── settings.gradle                           # Gradle 设置
└── README_GUIDE.md                           # 本文件
```

---

## 🛠 技术细节

### 使用的 Android API
- **AudioRecord**: 麦克风录音
- **AudioTrack**: 音频播放
- **采样率**: 44100 Hz
- **音频格式**: PCM 16-bit
- **声道**: 单声道

### 所需权限
- `RECORD_AUDIO` - 录音权限
- `MODIFY_AUDIO_SETTINGS` - 音频设置权限

### 系统要求
- Android 5.0 (API 21) 或更高版本
- 支持所有 Android 设备

---

## ⚠️ 注意事项

1. **音量控制**
   - 请先调低音量，避免突然的大声音
   - 播放音量受系统媒体音量控制

2. **耳机连接**
   - 请确保耳机已正确连接
   - 蓝牙耳机可能有轻微延迟

3. **电池使用**
   - 持续监听会消耗较多电量
   - 不使用时请及时停止

4. **隐私提示**
   - 应用仅在点击"开始监听"后才会录音
   - 不会保存任何录音文件
   - 所有音频仅实时播放，不会上传或存储

---

## 🐛 常见问题

**Q: 听不到声音？**
- 检查耳机是否正确连接
- 检查系统媒体音量是否打开
- 确认已授予录音权限

**Q: 有延迟？**
- 有线耳机延迟极低（几乎无延迟）
- 蓝牙耳机可能有 100-200ms 延迟

**Q: 应用闪退？**
- 确认已授予录音权限
- 重启应用重试
- 检查 Android 版本是否 ≥ 5.0

---

## 📝 许可证

本项目仅供学习和个人使用。

---

## 🎉 完成！

项目已经完全创建在桌面上，所有源代码、资源文件和配置都已就绪。
使用 Android Studio 打开项目即可构建 APK。

祝使用愉快！
