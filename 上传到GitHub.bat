@echo off
echo ================================================
echo VoiceMonitor - 上传到 GitHub 指南
echo ================================================
echo.
echo 系统未安装 Git，请选择以下方案：
echo.
echo 方案 1: 通过 GitHub 网页上传 (推荐)
echo ----------------------------------------
echo 1. 访问 https://github.com/new
echo 2. 创建新仓库，名称如: VoiceMonitor
echo 3. 点击 "uploading an existing file"
echo 4. 拖入此文件夹的所有文件
echo 5. 点击 "Commit changes"
echo.
echo 方案 2: 安装 Git 后使用命令行
echo ----------------------------------------
echo 1. 下载 Git: https://git-scm.com/download/win
echo 2. 安装完成后重新打开命令行
echo 3. 运行以下命令:
echo.
echo    cd "%~dp0"
echo    git init
echo    git add .
echo    git commit -m "Initial commit"
echo    git branch -M main
echo    git remote add origin https://github.com/你的用户名/VoiceMonitor.git
echo    git push -u origin main
echo.
echo ================================================
pause
