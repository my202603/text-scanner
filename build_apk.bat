@echo off
chcp 65001 >nul
echo ========================================
echo    文字识别 APK 构建脚本
echo ========================================
echo.

echo [1/3] 检查 Flutter 环境...
flutter --version
if errorlevel 1 (
    echo 错误: 未找到 Flutter SDK，请先安装 Flutter
    echo 下载地址: https://docs.flutter.dev/get-started/install
    pause
    exit /b 1
)

echo.
echo [2/3] 获取依赖...
flutter pub get
if errorlevel 1 (
    echo 错误: 获取依赖失败
    pause
    exit /b 1
)

echo.
echo [3/3] 构建 APK...
flutter build apk --release
if errorlevel 1 (
    echo 错误: 构建 APK 失败
    pause
    exit /b 1
)

echo.
echo ========================================
echo 构建成功！
echo APK 文件位置: build\app\outputs\flutter-apk\app-release.apk
echo ========================================
echo.
echo 请将 APK 文件传输到手机安装
echo.
pause
