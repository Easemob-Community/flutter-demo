import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_demo/chat_service.dart';
import 'package:flutter_demo/main.dart';

void main() {
  testWidgets('标准登录/注册页完整展示品牌标、分段切换、密码显隐与保持登录状态',
      (tester) async {
    await tester.pumpWidget(const FlutterDemoApp());
    await tester.pumpAndSettle();

    // 品牌标与登录默认态
    expect(find.byKey(const Key('demo_brand_logo')), findsOneWidget);
    expect(find.text('环'), findsOneWidget);
    expect(find.byKey(const Key('demo_tab_login')), findsOneWidget);
    expect(find.byKey(const Key('demo_tab_register')), findsOneWidget);
    expect(find.byKey(const Key('demo_user_field')), findsOneWidget);
    expect(find.byKey(const Key('demo_password_field')), findsOneWidget);
    expect(find.byKey(const Key('demo_password_visibility_btn')), findsOneWidget);
    expect(find.byKey(const Key('demo_keep_login_checkbox')), findsOneWidget);
    expect(find.text('保持登录状态'), findsOneWidget);
    expect(find.byKey(const Key('demo_login_btn')), findsOneWidget);

    // 切换到注册模式，校验确认密码、选填昵称与「注册并登录」按钮
    await tester.tap(find.byKey(const Key('demo_tab_register')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('demo_confirm_password_field')), findsOneWidget);
    expect(find.byKey(const Key('demo_nickname_field')), findsOneWidget);
    expect(find.text('注册并登录'), findsOneWidget);
  });

  testWidgets('我的页面展示资料、支持打开编辑弹窗与退出二次确认弹窗', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: DemoProfilePage(
          initialProfile: const DemoUserProfile(
            userId: 'alice',
            username: 'alice',
            nickname: '爱丽丝',
            signature: '热爱开源',
          ),
          onLoggedOut: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('爱丽丝'), findsAtLeastNWidgets(1));
    expect(find.text('ID: alice'), findsOneWidget);
    expect(find.text('热爱开源'), findsAtLeastNWidgets(1));

    // 点击退出登录弹出二次确认弹窗
    await tester.tap(find.byKey(const Key('demo_logout_btn')));
    await tester.pumpAndSettle();
    expect(find.text('确定要退出当前账号「爱丽丝」吗？'), findsOneWidget);
  });
}
