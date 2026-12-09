import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Clubmate smoke test renders MaterialApp', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Clubmate'),
          ),
        ),
      ),
    );

    expect(find.text('Clubmate'), findsOneWidget);
  });
}
