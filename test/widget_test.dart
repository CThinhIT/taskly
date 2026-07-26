// Smoke test: the app boots on the login screen.

import 'package:flutter_test/flutter_test.dart';

import 'package:app_todo/app/app.dart';

void main() {
  testWidgets('App boots to the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(TaskerApp());
    await tester.pump();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
