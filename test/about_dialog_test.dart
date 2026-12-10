import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:savorly/app_config.dart';
import 'package:savorly/screens/about_dialog.dart' as app_about;

void main() {
  testWidgets('About dialog displays configured student details', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => app_about.showAboutDialog(context),
              child: const Text('Open About'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open About'));
    await tester.pumpAndSettle();

    expect(find.text('Student Name'), findsOneWidget);
    expect(find.text(AppConfig.studentName), findsOneWidget);
    expect(find.text('Student ID'), findsOneWidget);
    expect(find.text(AppConfig.studentId), findsOneWidget);
  });
}
