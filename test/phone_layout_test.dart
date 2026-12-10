// Phone layout regression tests: at a typical phone width
// (390 logical px) no main screen may overflow, and no text
// may be squeezed into a letter by letter column. The original
// failure was the home theme capstone card: its action button
// sat in the same Row as the title and progress text, was
// measured first at its natural width, and left the text
// column zero width, so "Detective Agency" wrapped one or two
// letters per line down the whole card.

import 'package:canadian_tutor_app/answer_check.dart';
import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/main.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/parent/parent_store.dart';
import 'package:canadian_tutor_app/parent/parent_zone.dart';
import 'package:canadian_tutor_app/screens/battle.dart';
import 'package:canadian_tutor_app/screens/family.dart';
import 'package:canadian_tutor_app/screens/home.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/sprites/catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump(const Duration(milliseconds: 350));
}

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<ProgressService> _service(Map<String, Object> extra) async {
  SharedPreferences.setMockInitialValues({
    'hasProfile': true,
    'name': 'Cobus',
    'grade': 5,
    'spritesSeeded': true,
    'spriteUnlocked': ['volt_pup', 'rust_runner', 'ember_viper'],
    'battleCorrectSince': 0,
    'skillPoints': 3,
    'cleanStreak': 2,
    ...extra,
  });
  final prefs = await SharedPreferences.getInstance();
  return ProgressService(prefs);
}

/// Scroll the first scrollable to the bottom in steps, then
/// assert nothing threw along the way.
Future<void> _scrollThrough(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    final scrollables = find.byType(Scrollable);
    if (scrollables.evaluate().isEmpty) break;
    await tester.drag(scrollables.first, const Offset(0, -500));
    await tester.pump(const Duration(milliseconds: 300));
  }
  expect(tester.takeException(), isNull);
}

/// A title that renders across its card is wide and short. A
/// collapsed one is a few pixels wide and hundreds tall.
void _expectSaneText(WidgetTester tester, Finder finder, String label) {
  expect(finder, findsOneWidget, reason: label);
  final size = tester.getSize(finder);
  expect(
    size.width,
    greaterThan(100),
    reason: '$label should span the card, got $size',
  );
  expect(
    size.height,
    lessThan(70),
    reason: '$label should take a line or two, got $size',
  );
}

void main() {
  testWidgets('detective capstone card text spans the card', (tester) async {
    _phone(tester);
    final progress = await _service({'themeId': 'detective'});
    await tester.pumpWidget(
      MathTutorApp(initialProgress: progress, initialId: 'test'),
    );
    await _pumpFrames(tester);
    _expectSaneText(tester, find.text('Detective Agency'), 'detective title');
    final progressSize = tester.getSize(find.textContaining('more clues'));
    expect(progressSize.width, greaterThan(150));
    expect(progressSize.height, lessThan(70));
    expect(find.text('Open the case board'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('garden capstone card text spans the card', (tester) async {
    _phone(tester);
    final progress = await _service({'themeId': 'garden'});
    await tester.pumpWidget(
      MathTutorApp(initialProgress: progress, initialId: 'test'),
    );
    await _pumpFrames(tester);
    _expectSaneText(tester, find.text('Garden Friends'), 'garden title');
    final progressSize = tester.getSize(find.textContaining('more seeds'));
    expect(progressSize.width, greaterThan(150));
    expect(progressSize.height, lessThan(70));
    expect(tester.takeException(), isNull);
  });

  testWidgets('home arena scrolls clean at phone width', (tester) async {
    _phone(tester);
    final progress = await _service({'battleCorrectSince': 10});
    await tester.pumpWidget(
      MathTutorApp(initialProgress: progress, initialId: 'test'),
    );
    await _pumpFrames(tester);
    // The boss card shows its fight button in this state.
    expect(find.text(battleCardButton), findsOneWidget);
    await _scrollThrough(tester);
  });

  testWidgets('settings renders clean at phone width', (tester) async {
    _phone(tester);
    final progress = await _service({});
    await tester.pumpWidget(
      MaterialApp(home: SettingsScreen(progress: progress)),
    );
    await _pumpFrames(tester);
    await _scrollThrough(tester);
  });

  testWidgets('setup screens render clean at phone width', (tester) async {
    _phone(tester);
    final progress = await _service({});
    await tester.pumpWidget(
      MaterialApp(home: SetupScreen(progress: progress, onDone: () {})),
    );
    await _pumpFrames(tester);
    await _scrollThrough(tester);
    await tester.pumpWidget(
      MaterialApp(home: ChildSetupScreen(onSave: (_) {})),
    );
    await _pumpFrames(tester);
    await _scrollThrough(tester);
  });

  testWidgets('parent zone rows keep both label and value readable',
      (tester) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues({
      'family.profileIds': ['p1'],
      'family.activeProfileId': 'p1',
      'profile.p1.hasProfile': true,
      'profile.p1.name': 'Ana',
      'profile.p1.grade': 3,
      'profile.p1.spritesSeeded': true,
      'profile.p1.spriteUnlocked': ['volt_pup', 'rust_runner'],
      'profile.p1.battleCorrectSince': 4,
      'profile.p1.skillPoints': 2,
      'profile.p1.cleanStreak': 1,
    });
    final raw = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      MaterialApp(
        home: ParentZoneScreen(
          store: ProfileStore(PrefixedPrefs(raw, 'family.')),
          parentStore: ParentStore.over(raw),
        ),
      ),
    );
    await _pumpFrames(tester);
    final label = find.text('Practice time');
    await tester.scrollUntilVisible(
      label,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await _pumpFrames(tester);
    final labelSize = tester.getSize(label);
    expect(
      labelSize.width,
      greaterThan(50),
      reason: 'Practice time label should not collapse, got $labelSize',
    );
    expect(labelSize.height, lessThan(70));
    await _scrollThrough(tester);
  });

  testWidgets('battle versus intro fits at phone width', (tester) async {
    _phone(tester);
    final exercise = allExercises.firstWhere(
      (e) =>
          e.grade == GradeLevel.five &&
          answerModeFor(e) == AnswerMode.multipleChoice &&
          e.options.length >= 3,
    );
    final fighter = spriteCatalog
        .where((s) => s.rarity == Rarity.common)
        .reduce((a, b) => a.strength >= b.strength ? a : b);
    final progress = await _service({
      'spriteUnlocked': [fighter.id],
      'battleCorrectSince': 10,
    });
    await tester.pumpWidget(
      MaterialApp(
        home: BattleScreen(progress: progress, questionPool: [exercise]),
      ),
    );
    await _pumpFrames(tester);
    final start = find.text(battleStart);
    await tester.scrollUntilVisible(
      start,
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(start);
    await _pumpFrames(tester);
    expect(find.text('VS'), findsOneWidget);
    expect(tester.takeException(), isNull);
    // Into the fight phase and one settled round.
    await tester.tap(find.text(battleSkipLabel));
    await _pumpFrames(tester);
    expect(tester.takeException(), isNull);
  });
}
