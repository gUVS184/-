# VoiceMonitor - 实时语音监听器 🎤

<p align="center">
  <img src="https://img.shields.io/badge/Android-5.0%2B-green?logo=android" alt="Android 5.0+"/>
  <img src="https://img.shields.io/badge/Language-Java-orange?logo=java" alt="Java"/>
  <img src="https://img.shields.io/badge/License-MIT-blue" alt="MIT License"/>
</p>

一款轻量级的安卓应用，能够实时捕获麦克风音频并通过耳机播放，延迟极低。

## ✨ 功能特性

- 🎙️ **实时录音** - 使用 AudioRecord API 高性能音频捕获
- 🎧 **即时播放** - 通过 AudioTrack API 低延迟音频输出
- ⚡ **低延迟** - 优化的缓冲区大小，最小化音频延迟
- 📱 **简洁界面** - 一键开启/关闭，清晰的状态显示
- 🔌 **多设备支持** - 兼容有线耳机和蓝牙耳机
- 🛡️ **权限管理** - 运行时动态请求麦克风权限

## 📋 系统要求

- **Android 版本**：5.0 (Lollipop, API 21) 及以上
- **硬件要求**：
  - 麦克风
  - 音频输出设备（耳机推荐）
- **权限**：
  - 录音权限 (`RECORD_AUDIO`)
  - 音频设置权限 (`MODIFY_AUDIO_SETTINGS`)

## 🎯 使用场景

- 🎤 **练习演讲** - 实时监听自己的发音和语调
- 🎵 **乐器练习** - 声乐或乐器演奏时的实时反馈
- 🎧 **助听辅助** - 简单的声音增强工具
- 🔊 **音频测试** - 测试麦克风和音频设备

## 🚀 快速开始

### 方式 1：下载安装包（推荐）

1. 前往 [Releases](../../releases) 页面下载最新版 APK
2. 将 APK 传输到安卓设备
3. 安装应用（需开启"未知来源"权限）
4. 插上耳机，打开应用，授予录音权限
5. 点击"开始监听"即可使用

### 方式 2：从源码构建

**前置要求**：
- [Android Studio](https://developer.android.com/studio) (最新版本)
- JDK 8 或更高版本

**构建步骤**：

```bash
# 1. 克隆仓库
git clone https://github.com/你的用户名/VoiceMonitor.git
cd VoiceMonitor

# 2. 使用 Android Studio 打开项目
# File → Open → 选择 VoiceMonitor 文件夹

# 3. 等待 Gradle 同步完成（首次可能需要几分钟）

# 4. 构建 APK
# Build → Build Bundle(s) / APK(s) → Build APK(s)

# 5. APK 位置
# app/build/outputs/apk/debug/app-debug.apk
```

或使用命令行：

```bash
# Windows
gradlew.bat assembleDebug

# Linux/Mac
./gradlew assembleDebug
```

## 📱 使用说明

1. **首次启动** - 应用会请求录音权限，点击"允许"
2. **连接耳机** - 插入有线耳机或连接蓝牙耳机
3. **开始监听** - 点击绿色的"开始监听"按钮
4. **调整音量** - 使用设备的音量键调节播放音量
5. **停止监听** - 点击红色的"停止监听"按钮

### ⚠️ 注意事项

- 🎧 **必须使用耳机**，否则可能产生刺耳的回声（啸叫）
- 🔋 **持续使用会消耗电量**，建议在充电时使用
- 📵 **通话时会自动停止**，避免干扰电话通话
- 🔇 **某些蓝牙耳机**可能有轻微延迟

## 🛠️ 技术实现

### 核心技术栈

- **开发语言**：Java
- **最低 SDK**：API 21 (Android 5.0)
- **目标 SDK**：API 33 (Android 13)
- **UI 框架**：AndroidX + Material Design

### 音频处理

| 组件 | 实现 | 说明 |
|------|------|------|
| **音频录制** | `AudioRecord` | 从麦克风捕获原始音频数据 |
| **音频播放** | `AudioTrack` | 实时播放音频流 |
| **音频格式** | 16-bit PCM | 标准的无损音频格式 |
| **采样率** | 44100 Hz | CD 质量采样率 |
| **声道** | 单声道 (MONO) | 减少延迟和处理开销 |
| **缓冲区** | 动态计算 | 根据设备能力自动优化 |

### 工作流程

```
麦克风 → AudioRecord → 音频缓冲区 → AudioTrack → 耳机
         (录制)         (传输)         (播放)
```

### 权限说明

| 权限 | 用途 | 必需性 |
|------|------|--------|
| `RECORD_AUDIO` | 访问麦克风进行录音 | ✅ 必需 |
| `MODIFY_AUDIO_SETTINGS` | 调整音频路由和设置 | ✅ 必需 |

## 项目结构

```
VoiceMonitor/
├── app/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/voicemonitor/app/
│   │       │   └── MainActivity.java
│   │       ├── res/
│   │       │   ├── layout/
│   │       │   │   └── activity_main.xml
│   │       │   ├── mipmap-*/
│   │       │   │   └── ic_launcher*.xml
│   │       │   └── values/
│   │       │       ├── colors.xml
│   │       │       └── strings.xml
│   │       └── AndroidManifest.xml
│   └── build.gradle
├── gradle/
└── build.gradle
```

## 🐛 已知问题

- 部分旧设备可能出现轻微音频卡顿
- 蓝牙耳机延迟约 100-200ms（受蓝牙协议限制）
- 在某些 Android 11+ 设备上，后台运行时可能被系统限制

## 🗺️ 开发路线图

- [ ] 添加音量增益调节
- [ ] 支持音频特效（回声、变声等）
- [ ] 录制功能（保存音频文件）
- [ ] 均衡器和音频可视化
- [ ] 降噪和回声消除
- [ ] 支持多语言界面

## 🤝 贡献指南

欢迎贡献代码、报告问题或提出建议！

1. Fork 本仓库
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

**报告问题**：请前往 [Issues](../../issues) 页面，提供详细的设备信息和复现步骤。

## 📄 许可证

本项目采用 [MIT License](LICENSE) 开源许可证。

```
MIT License

Copyright (c) 2024 VoiceMonitor

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction...
```

## 👥 作者

**VoiceMonitor Team**

- 💻 如有问题，请提交 [Issue](../../issues)
- 📧 邮箱：（3992314200@qq.com）
  

## 🙏 致谢

- Android 开源社区
- 所有贡献者和测试用户

---

<p align="center">
  <strong>⚠️ 免责声明</strong><br>
  本应用仅供个人合法用途使用。请遵守当地法律法规，尊重他人隐私。<br>
  作者不对滥用本软件造成的任何后果负责。
</p>

<p align="center">
  如果这个项目对您有帮助，请给个 ⭐ Star！
</p>
