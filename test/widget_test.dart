import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_demo/main.dart';

void main() {
  testWidgets('Demo 登录页正常渲染输入框与登录按钮', (tester) async {
    await tester.pumpWidget(const FlutterDemoApp());
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('demo_user_field')), findsOneWidget);
    expect(find.byKey(const Key('demo_password_field')), findsOneWidget);
    expect(find.byKey(const Key('demo_login_btn')), findsOneWidget);
    expect(find.text('登录进入 EmKit'), findsOneWidget);
  });
}
