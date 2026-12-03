# 桌游助手 (Boardgame Assistant)

基于 Flutter 的跨端「桌游助手」空壳工程，支持 **Android**、**iOS（未签名）**、**OpenHarmony / HarmonyOS (OHOS)** 三端构建，并通过 GitHub Actions 自动产出三端安装包。

## 目录结构

- `lib/`：Flutter 跨端业务代码（当前为空壳首页与规划模块展示）
- `android/`：Android 原生工程配置
- `ios/`：iOS 原生工程配置
- `ohos/`：HarmonyOS / OpenHarmony Stage 模型原生壳工程
- `.github/workflows/build.yml`：三端自动化构建与测试流水线

## GitHub Actions 产物

每次推送到 `main` 分支、提 PR 或手动触发 `workflow_dispatch` 时，CI 将并行执行以下任务：

1. **Analyze & Test**：`flutter analyze` 与 `flutter test`
2. **Android APK**：构建并上传 `boardgame-assistant-android.apk`
3. **iOS Unsigned IPA**：通过 `flutter build ios --release --no-codesign` 打包并上传 `boardgame-assistant-ios-unsigned.ipa`
4. **OHOS Unsigned HAP**：基于 OpenHarmony Flutter 工具链与 HarmonyOS Command Line Tools 构建并上传 `boardgame-assistant-ohos-unsigned.hap`

## 本地开发

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
