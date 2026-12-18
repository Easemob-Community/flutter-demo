import 'package:flutter/material.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'easemob_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ChatClient.getInstance.init(
    ChatOptions.withAppKey(EasemobConfig.appKey),
  );
  await ChatClient.getInstance.startCallback();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: '环信 Flutter Demo',
    home: const ChatPage(),
  );
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('环信 Flutter Demo')),
    body: const Center(child: Text('单聊 / 群聊 / 聊天室')),
  );
}
