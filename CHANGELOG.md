# 更新日志（CHANGELOG）

## 0.1.0 - 2026-12-20

- **修改人**：Flutter 端研发（Antigravity）
- **修改版本**：`0.1.0+1`
- **修改内容**：
  1. 通过本地路径依赖 `../easemob-uikit-flutter5.x/emkit`，接入 `emkit` 0.1.0 一期正式版。
  2. 新增 `AppServerService` 对接本地 `server-demo`（`/api/login`），通过 `EmKitConfig.tokenProvider` 向 `emkit` 提供 Token。
  3. 改造 `main.dart`：宿主初始化 `im_flutter_sdk` 5.1.0 后注入 `EmKit.instance.setup`，监听 `feature.unavailable`（提示“下期见”）与 `feedback` 事件，登录后进入 `EmKitHost` 主界面。
  4. 补充 iOS 工程配置（iOS 15+ 与本地 HTTP ATS 支持）和基础 Widget 测试，通过 `flutter analyze`、`flutter test` 与 `flutter build ios --simulator --no-codesign`。
