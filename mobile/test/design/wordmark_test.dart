import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/design/components.dart';

void main() {
  testWidgets('the logo shows the symbol and the name, and is read out as "Linguist"', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(const MaterialApp(home: Center(child: Wordmark())));

    expect(tester.getSize(find.byType(LogoMark)), const Size.square(28));
    expect(find.text('linguist'), findsOneWidget);
    expect(find.bySemanticsLabel('Linguist'), findsOneWidget);
    semantics.dispose();
  });
}
