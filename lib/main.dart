import 'package:emkit/emkit.dart';
import 'package:flutter/material.dart' hide ConnectionState;
import 'package:im_flutter_sdk/im_flutter_sdk.dart' as em;

import 'chat_service.dart';
import 'easemob_config.dart';

/// 全局导航 Key，供 emkit 的 FlutterNavAdapter 使用
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

/// 全局 ScaffoldMessenger Key，用于在宿主层统一展示反馈事件
final GlobalKey<ScaffoldMessengerState> appMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. 宿主负责初始化环信 5.x SDK
  await em.ChatClient.getInstance.init(
    em.ChatOptions.withAppKey(EasemobConfig.appKey),
  );
  await em.ChatClient.getInstance.startCallback();

  // 2. 将已初始化的 SDK 与配置注入 emkit
  EmKit.instance.setup(
    em.ChatClient.getInstance,
    EmKitConfig(
      tokenProvider: AppServerService.instance.fetchToken,
      navAdapter: FlutterNavAdapter(navigatorKey: appNavigatorKey),
    ),
  );

  // 3. 宿主统一处理 kit 抛出的后续期功能提示与反馈事件（kit 不直接弹 Toast）
  EmKit.instance.events.on(EventNames.featureUnavailable, (event) {
    final payload = event.payload as FeatureUnavailablePayload?;
    appMessengerKey.currentState?.showSnackBar(
      SnackBar(content: Text('「${payload?.feature ?? '该功能'}」下期见')),
    );
  });
  EmKit.instance.events.on(EventNames.feedback, (event) {
    final payload = event.payload as FeedbackPayload?;
    if (payload != null) {
      appMessengerKey.currentState?.showSnackBar(
        SnackBar(content: Text(payload.messageKey)),
      );
    }
  });

  runApp(const FlutterDemoApp());
}

/// 环信 UIKit 5.x Flutter Demo 根组件
class FlutterDemoApp extends StatelessWidget {
  const FlutterDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '环信 UIKit 5.x Flutter Demo',
      navigatorKey: appNavigatorKey,
      scaffoldMessengerKey: appMessengerKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0066FF)),
        useMaterial3: true,
      ),
      home: const DemoLoginPage(),
    );
  }
}

/// Demo 登录页：通过 server-demo 换取 Token 后调用 EmKit.instance.login
class DemoLoginPage extends StatefulWidget {
  const DemoLoginPage({super.key});

  @override
  State<DemoLoginPage> createState() => _DemoLoginPageState();
}

class _DemoLoginPageState extends State<DemoLoginPage> {
  final TextEditingController _userController =
      TextEditingController(text: EasemobConfig.defaultUserId);
  final TextEditingController _passwordController =
      TextEditingController(text: EasemobConfig.defaultPassword);
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final userId = _userController.text.trim();
    final password = _passwordController.text;
    if (userId.isEmpty) {
      setState(() => _error = '请输入用户 ID');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      AppServerService.instance.setPassword(password);
      await EmKit.instance.login(userId);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => EmKitHost(navigatorKey: appNavigatorKey),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _error = '登录失败：$e');
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('环信 UIKit 5.x Demo 登录')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              key: const Key('demo_user_field'),
              controller: _userController,
              decoration: const InputDecoration(
                labelText: '用户 ID',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('demo_password_field'),
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: '密码（用于本地 server-demo）',
                border: OutlineInputBorder(),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                key: const Key('demo_login_btn'),
                onPressed: _loading ? null : _login,
                child: _loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('登录进入 EmKit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
