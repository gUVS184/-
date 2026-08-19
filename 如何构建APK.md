# 如何构建 APK - 图文说明

## ⚠️ "No target device found" 错误说明

这个错误出现是因为您点击了**运行按钮**（绿色三角形 ▶️），但没有连接设备或模拟器。

**重要**：构建 APK 不需要设备，也不需要点击运行按钮！

---

## ✅ 正确的构建步骤

### 方法一：使用 Build 菜单（最简单）

1. **在 Android Studio 顶部菜单栏找到 "Build"**

2. **点击：Build → Build Bundle(s) / APK(s) → Build APK(s)**
   ```
   Build
     ├─ Build Bundle(s) / APK(s)
     │   ├─ Build APK(s)          ← 点击这个
     │   └─ Build Bundle(s)
     └─ ...
   ```

3. **等待构建完成**
   - 底部会显示构建进度
   - 首次构建需要 5-10 分钟（下载依赖）
   - 之后只需 1-2 分钟

4. **查看构建结果**
   - 右下角弹出通知："APK(s) generated successfully"
   - 点击 "locate" 或 "Reveal in Explorer"
   - 会自动打开 APK 所在文件夹

5. **APK 位置**
   ```
   C:\Users\Administrator\Desktop\VoiceMonitor\
   └─ app\build\outputs\apk\debug\
       └─ app-debug.apk  ← 这就是您要的 APK
   ```

6. **复制到桌面**
   - 右键 app-debug.apk → 复制
   - 粘贴到桌面
   - 可以重命名为：语音监听器.apk

---

### 方法二：使用 Gradle 面板

1. **在右侧找到 "Gradle" 标签**（如果没有，点击 View → Tool Windows → Gradle）

2. **展开：VoiceMonitor → app → Tasks → build**

3. **双击：assembleDebug**

4. **等待构建完成**，APK 在同样的位置

---

### 方法三：使用终端命令

在 Android Studio 底部打开 Terminal，输入：

```bash
gradlew assembleDebug
```

构建完成后，APK 在：`app\build\outputs\apk\debug\app-debug.apk`

---

## 🚫 不要点击的按钮

- ❌ **运行按钮**（绿色三角形 ▶️）- 这个需要设备
- ❌ **调试按钮**（绿色小虫 🐛）- 这个也需要设备

---

## 📱 安装 APK 到手机

构建好 APK 后：

1. **传输到手机**
   - 用 USB 数据线连接电脑和手机
   - 将 app-debug.apk 复制到手机
   - 或通过微信/QQ/蓝牙传输

2. **安装**
   - 在手机上找到 app-debug.apk
   - 点击安装
   - 如果提示"禁止安装未知应用"：
     - 点击"设置"
     - 允许从此来源安装

3. **使用**
   - 插上耳机
   - 打开"语音监听器"应用
   - 授予录音权限
   - 点击"开始监听"
   - 就可以在耳机中听到自己的声音了！

---

## ❓ 常见问题

**Q: 首次构建很慢？**
A: 正常，需要下载 Gradle 和依赖库，耐心等待。之后会很快。

**Q: 构建失败怎么办？**
A: 检查网络连接，确保可以访问 Google 服务器下载依赖。

**Q: 找不到 Build 菜单？**
A: 确保项目已完全加载，等待右下角的索引进度条完成。

**Q: APK 可以分享给别人吗？**
A: 可以！app-debug.apk 可以直接安装到任何 Android 5.0+ 设备。

---

## 📋 总结

**记住**：
- ✅ 构建 APK = 使用 Build 菜单
- ❌ 运行应用 = 需要设备（不是您现在要做的）

您的目标是构建 APK 放在桌面，所以只需要：
**Build → Build APK(s)** 就可以了！

构建完成后，将 `app-debug.apk` 复制到桌面即可。

🎉 祝您构建成功！
