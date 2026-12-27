import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/widgets/romanized.dart';
import 'package:linguist/features/lesson/widgets/option_tile.dart';
import 'package:linguist/features/reader/sheets/reading_settings_sheet.dart';
import 'package:linguist/features/tutor/chat_message.dart';
import 'package:linguist/features/tutor/widgets/tutor_bubble.dart';

void main() {
  Widget page(List<Widget> children) =>
      ProviderScope(child: MaterialApp(home: Scaffold(body: ListView(children: children))));

  testWidgets('Hindi gets English letters under it; the Aa switch hides them everywhere', (tester) async {
    await tester.pumpWidget(page([
      const Romanized('किसान', style: TextStyle()),
      const OptionTile(letter: 'A', label: 'सरकार', state: OptionState.idle, onTap: null),
      TutorBubble(message: const ChatMessage(id: 1, fromLearner: false, text: 'नमस्ते।', followUp: 'क्या हाल है?'), onPlay: () {}),
      const ReadingSettingsSheet(explanationLanguage: 'English', articleLanguage: 'hi'),
    ]));
    for (final text in ['kisān', 'sarkār', 'namaste. kyā hāl hai?']) {
      expect(find.text(text), findsOneWidget);
    }

    await tester.ensureVisible(find.byKey(const Key('romanization-mode')));
    await tester.tap(find.byKey(const Key('romanization-mode')));
    await tester.pumpAndSettle();
    expect(find.text('kisān', skipOffstage: false), findsNothing);
    expect(find.text('sarkār', skipOffstage: false), findsNothing);
  });

  testWidgets('German shows no second line and no switch', (tester) async {
    await tester.pumpWidget(page(const [
      Romanized('Die Bahn', style: TextStyle()),
      ReadingSettingsSheet(explanationLanguage: 'English', articleLanguage: 'de'),
    ]));
    expect(find.text('Die Bahn'), findsNothing);
    expect(find.byKey(const Key('romanization-mode')), findsNothing);
  });
}
