import 'dart:convert';
import 'dart:io';

import 'easemob_config.dart';

/// Demo 层与 AppServer（server-demo）交互服务。
/// 遵循分层边界：所有 AppServer 请求均在 demo 层完成，kit 仅通过 tokenProvider 回调索取 token。
class AppServerService {
  AppServerService._();

  static final AppServerService instance = AppServerService._();

  // 缓存当前登录会话的密码（仅内存中，用于 token 续期回调）
  String _password = EasemobConfig.defaultPassword;

  /// 记录当前用户输入的密码（用于后续自动续期 token）
  void setPassword(String password) {
    _password = password;
  }

  /// 调用本地 server-demo `/api/login` 获取用户 Token。
  Future<String> fetchToken(String userId) async {
    final client = HttpClient();
    try {
      final uri = Uri.parse('${EasemobConfig.serverDemoBaseUrl}/api/login');
      final req = await client.postUrl(uri);
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode({'username': userId, 'password': _password}));
      final res = await req.close();
      final raw = await res.transform(utf8.decoder).join();
      if (res.statusCode < 200 || res.statusCode >= 300) {
        throw HttpException('server-demo 登录失败 (${res.statusCode}): $raw');
      }
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final token = map['token'] as String?;
      if (token == null || token.isEmpty) {
        throw const FormatException('server-demo 返回结果缺少 token 字段');
      }
      return token;
    } finally {
      client.close();
    }
  }
}
