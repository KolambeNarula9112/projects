import 'package:flutter_test/flutter_test.dart';
import 'package:copy_from_clipboard/copy_from_clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  testWidgets('CopyToClipboardButton renders', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CopyToClipboardButton(text: 'HELLO'),
        ),
      ),
    );

    expect(find.text('Copy'), findsOneWidget);
    expect(find.byIcon(Icons.copy), findsOneWidget);
  });

  testWidgets('PasteFromClipboardButton renders', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PasteFromClipboardButton(
            onPasted: (text) {},
          ),
        ),
      ),
    );

    expect(find.text('Paste'), findsOneWidget);
    expect(find.byIcon(Icons.paste), findsOneWidget);
  });
}
