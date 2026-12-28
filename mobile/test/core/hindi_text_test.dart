import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:linguist/core/widgets/hindi_text.dart';
import 'package:linguist/features/lesson/widgets/option_tile.dart';
import 'package:linguist/features/reader/sheets/reading_settings_sheet.dart';
import 'package:linguist/features/reader/widgets/sentence_text.dart';
import 'package:linguist/features/tutor/chat_message.dart';
import 'package:linguist/features/tutor/widgets/tutor_bubble.dart';

void main() {
  Widget page(List<Widget> children) =>
      ProviderScope(child: MaterialApp(home: Scaffold(body: ListView(children: children))));

  Future<void> choose(WidgetTester tester, String script) async {
    await tester.ensureVisible(find.byKey(Key('script-$script')));
    await tester.tap(find.byKey(Key('script-$script')));
    await tester.pumpAndSettle();
  }

  testWidgets('Hindi is in English letters until the learner picks both or the script', (tester) async {
    await tester.pumpWidget(page([
      const HindiText('किसान', style: TextStyle()),
      const ScriptLine('किसान', style: TextStyle()),
      const OptionTile(letter: 'A', label: 'सरकार', state: OptionState.idle, onTap: null),
      TutorBubble(message: const ChatMessage(id: 1, fromLearner: false, text: 'नमस्ते।', followUp: 'क्या हाल है?'), onPlay: () {}),
      const ReadingSettingsSheet(explanationLanguage: 'English', articleLanguage: 'hi'),
    ]));
    for (final text in ['kisaan', 'sarkaar', 'namaste.', 'kya haal hai?']) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.textContaining(RegExp('[\u0900-\u097F]'), findRichText: true, skipOffstage: false), findsNothing);

    // the choices are as wide as their labels, not full rows
    expect(tester.getSize(find.byKey(const Key('script-both'))).width, lessThan(120));

    await choose(tester, 'both');
    expect(find.text('kisaan', skipOffstage: false), findsOneWidget);
    expect(find.text('किसान', skipOffstage: false), findsOneWidget);

    await choose(tester, 'hindi');
    expect(find.text('kisaan', skipOffstage: false), findsNothing);
    expect(find.text('किसान', skipOffstage: false), findsOneWidget);
  });

  testWidgets('tapping a word in English letters looks up the Hindi word', (tester) async {
    final tapped = <String>[];
    await tester.pumpWidget(page([
      SentenceText(text: 'सरकार ने किसानों से कहा।', newWords: const [(9, 16)], highlighted: false, onWordTap: tapped.add, onLongPress: () {}),
    ]));
    expect(find.text('Sarkaar ne kisaanon se kaha.', findRichText: true), findsOneWidget);
    await tester.tapOnText(find.textRange.ofSubstring('kisaanon'));
    expect(tapped, ['किसानों']);
  });

  testWidgets('English words in English letters are not underlined as new; Hindi words are', (tester) async {
    await tester.pumpWidget(page([
      SentenceText(text: 'न्यूज किसान', newWords: const [(0, 5), (6, 11)], highlighted: false, onWordTap: (_) {}, onLongPress: () {}),
    ]));
    final underlined = <String>[];
    tester.widget<RichText>(find.descendant(of: find.byType(SentenceText), matching: find.byType(RichText))).text
        .visitChildren((s) {
      if (s is TextSpan && s.style?.decoration == TextDecoration.underline) underlined.add(s.text!);
      return true;
    });
    expect(underlined, ['kisaan']);
  });

  testWidgets('a Hindi headline starts with a capital, also inside quotes; a single word does not', (tester) async {
    await tester.pumpWidget(page(const [
      HindiText('सरकार ने कहा', style: TextStyle(), sentence: true),
      HindiText("'सरकार' ने कहा", style: TextStyle(), sentence: true),
      HindiText('किसान', style: TextStyle()),
    ]));
    for (final text in ['Sarkaar ne kaha', "'Sarkaar' ne kaha", 'kisaan']) {
      expect(find.text(text), findsOneWidget);
    }
  });

  testWidgets('German is shown as it is, with no choice of script', (tester) async {
    await tester.pumpWidget(page(const [
      HindiText('Die Bahn', style: TextStyle()),
      ScriptLine('Die Bahn', style: TextStyle()),
      ReadingSettingsSheet(explanationLanguage: 'English', articleLanguage: 'de'),
    ]));
    expect(find.text('Die Bahn'), findsOneWidget);
    expect(find.byKey(const Key('script-both')), findsNothing);
  });
}
