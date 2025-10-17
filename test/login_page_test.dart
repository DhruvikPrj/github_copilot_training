import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:copilot_week5/pages/login_page.dart';
import 'package:copilot_week5/constants/index.dart';

class _FakeUserService {
  Future<Map<String, dynamic>> login(String email, String password) async {
    // Simulate successful login
    return {'name': 'Emily', 'email': 'emilys'};
  }
}

void main() {
  testWidgets('LoginPage navigates to home on successful login', (tester) async {
    await tester.pumpWidget(MaterialApp(routes: {
      AppStrings.loginRoute: (context) => LoginPage(userService: _FakeUserService()),
      AppStrings.homeRoute: (context) => const Scaffold(body: Text('Home')),
    }, initialRoute: AppStrings.loginRoute));

  // Use provided credentials
  await tester.enterText(find.byType(TextField).at(0), 'emilys');
  await tester.enterText(find.byType(TextField).at(1), 'emilyspass');
  // Tap the AppButton labeled 'Login' (AppButton uses ElevatedButton)
  await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
  });
}
