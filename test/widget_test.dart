import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chat_app/main.dart';

void main() {
  testWidgets('Chat screen shows messages and sends a new one', (WidgetTester tester) async {
    await tester.pumpWidget(const ChatApp());

    // Seeded conversation is visible.
    expect(find.text('Hey there! 👋'), findsOneWidget);
    expect(find.text('Hi! How are you?'), findsOneWidget);

    // Type and send a message.
    await tester.enterText(find.byType(TextField), 'Hello Alex');
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pump();

    expect(find.text('Hello Alex'), findsOneWidget);

    // Let the delayed echo reply fire, then finish the scroll animation.
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();
  });
}
