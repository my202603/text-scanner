# 文字识别 APP

一个基于 Flutter 的安卓拍照文字识别应用。

## 功能

- 📷 拍照识别文字
- 🖼️ 从相册选择图片识别
- 🇨🇳 支持中文识别
- 📋 复制识别结果
- 📤 分享识别结果

## 下载 APK

1. 点击上方 **Actions** 标签
2. 选择最新的构建记录
3. 在 **Artifacts** 中下载 `app-release`
4. 解压后得到 `app-release.apk`
5. 传输到手机安装

## 本地构建

```bash
flutter pub get
flutter build apk --release
```

## 技术栈

- Flutter 3.19+
- Google ML Kit Text Recognition
- Camera Plugin
