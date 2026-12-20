# 更新日志（CHANGELOG）

## 0.2.0 - 2026-12-20

- **修改人**：Flutter 端研发（Antigravity）
- **修改版本**：`0.2.0+2`（由 `0.1.0+1` 升级）
- **修改内容**：
  1. **对齐翡翠绿主题与标准登录/注册页（`01` & `01b`）**：
     - 应用 `EmTheme.lightTheme()` 翡翠绿视觉体系，重构 `DemoLoginPage`：翡翠绿品牌标「环」、「登录 | 注册」分段切换、用户名与密码（带显隐眼睛图标）、保持登录状态复选框、注册模式确认密码与选填昵称，以及「注册并登录」一键闭环（依次对接 `/api/register`、`/api/login` 与可选 `PATCH /api/me`）。
  2. **接入三 Tab「我的」个人资料页（`DemoProfilePage`）**：
     - 展示圆角彩色头像、昵称、用户 ID 与个人签名，支持下拉刷新（`GET /api/me`）、弹窗编辑昵称与个人签名（`PATCH /api/me`）并同步更新 `emkit` 数据层缓存，以及带二次确认弹窗的退出登录。
  3. **接入真模糊搜索加好友**：
     - 在 `main.dart` 中覆盖 `Ops.contactSearchUser`，对接 `server-demo` `GET /api/users/search` 实现真实已注册用户模糊搜索。
  4. **测试与构建验证**：更新 Widget 测试，通过 `flutter analyze`、`flutter test` 与 `flutter build ios --simulator --no-codesign`。

## 0.1.0 - 2026-12-20

- **修改人**：Flutter 端研发（Antigravity）
- **修改版本**：`0.1.0+1`
- **修改内容**：
  1. 通过本地路径依赖 `../easemob-uikit-flutter5.x/emkit`，接入 `emkit` 0.1.0 一期正式版。
  2. 新增 `AppServerService` 对接本地 `server-demo`（`/api/login`），通过 `EmKitConfig.tokenProvider` 向 `emkit` 提供 Token。
  3. 改造 `main.dart`：宿主初始化 `im_flutter_sdk` 5.1.0 后注入 `EmKit.instance.setup`，监听 `feature.unavailable`（提示“下期见”）与 `feedback` 事件，登录后进入 `EmKitHost` 主界面。
  4. 补充 iOS 工程配置（iOS 15+ 与本地 HTTP ATS 支持）和基础 Widget 测试，通过 `flutter analyze`、`flutter test` 与 `flutter build ios --simulator --no-codesign`。
