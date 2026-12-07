// Tests for the encouragement system: trigger rules, caps,
// cooldowns, the no repeat window, quiet line placement,
// milestone specificity, pool sizes, the dash scan, and the
// delivery widget.

import 'package:canadian_tutor_app/encouragement/encouragement_engine.dart';
import 'package:canadian_tutor_app/encouragement/encouragement_store.dart';
import 'package:canadian_tutor_app/encouragement/encouragement_types.dart';
import 'package:canadian_tutor_app/encouragement/encouragement_view.dart';
import 'package:canadian_tutor_app/encouragement/lines.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/sprites/catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

EncouragementEngine _engine({
  AgeBand band = AgeBand.middle,
  String themeId = 'arena',
  int knownBestStreak = 0,
  Set<String> used = const {},
  EncouragementConfig config = const EncouragementConfig(),
  double rollValue = 0.0,
}) {
  return EncouragementEngine(
    band: band,
    themeId: themeId,
    recentlyUsedLineIds: used,
    knownBestStreak: knownBestStreak,
    config: config,
    roll: () => rollValue,
  );
}

/// Feed a script of C and W outcomes, returning every moment.
List<EncMoment> _script(EncouragementEngine engine, String script) {
  final moments = <EncMoment>[];
  for (final ch in script.split('')) {
    final m = engine.handle(
      EncEvent.question(correct: ch == 'C', topic: 'Adding fractions'),
    );
    if (m != null) moments.add(m);
  }
  return moments;
}

void main() {
  group('line pools', () {
    test('every band and theme meets the minimum pool sizes', () {
      for (final band in AgeBand.values) {
        for (final theme in ['arena', 'detective', 'garden']) {
          int count(EncKind kind, int level) => encPool(
            band: band,
            kind: kind,
            level: level,
            themeId: theme,
          ).where((l) => l.theme == theme).length;
          expect(count(EncKind.struggle, 1), greaterThanOrEqualTo(6),
              reason: '$band $theme struggle 1');
          expect(count(EncKind.struggle, 2), greaterThanOrEqualTo(6),
              reason: '$band $theme struggle 2');
          expect(count(EncKind.struggle, 3), greaterThanOrEqualTo(4),
              reason: '$band $theme struggle 3');
          for (var tier = 1; tier <= 3; tier++) {
            expect(count(EncKind.heater, tier), greaterThanOrEqualTo(4),
                reason: '$band $theme heater $tier');
          }
          expect(count(EncKind.personalBest, 0), greaterThanOrEqualTo(4),
              reason: '$band $theme personal best');
          expect(count(EncKind.quiet, 0), greaterThanOrEqualTo(6),
              reason: '$band $theme quiet');
        }
        for (final sub in ['stage', 'topic', 'bossWin', 'bossLoss', 'sprite']) {
          expect(
            encPool(
              band: band,
              kind: EncKind.milestone,
              level: 0,
              themeId: 'arena',
              subkind: sub,
            ),
            isNotEmpty,
            reason: '$band milestone $sub',
          );
        }
      }
    });

    test('line ids are unique and every line is dash free', () {
      final ids = allEncouragementLines.map((l) => l.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final s in allEncouragementStrings()) {
        expect(s.contains('-'), isFalse, reason: s);
        expect(s.contains('\u2013'), isFalse, reason: s);
        expect(s.contains('\u2014'), isFalse, reason: s);
      }
      for (final s in allEncouragementViewStrings()) {
        expect(s.contains('-'), isFalse, reason: s);
        expect(s.contains('\u2013'), isFalse, reason: s);
        expect(s.contains('\u2014'), isFalse, reason: s);
      }
    });
  });

  group('struggle ladder', () {
    test('fires at 2 wrong, escalates at 3, offers the choice at 4', () {
      final engine = _engine();
      final m1 = engine.handle(EncEvent.question(correct: false));
      expect(m1, isNull);
      final m2 = engine.handle(EncEvent.question(correct: false));
      expect(m2?.kind, EncKind.struggle);
      expect(m2?.level, 1);
      expect(m2?.isChoice, isFalse);
      final m3 = engine.handle(EncEvent.question(correct: false));
      expect(m3?.kind, EncKind.struggle);
      expect(m3?.level, 2);
      final m4 = engine.handle(EncEvent.question(correct: false));
      expect(m4?.kind, EncKind.struggle);
      expect(m4?.level, 3);
      expect(m4?.isChoice, isTrue);
      // A fifth wrong does not fire the same levels again.
      expect(engine.handle(EncEvent.question(correct: false)), isNull);
    });

    test('a correct answer resets the episode', () {
      final engine = _engine();
      _script(engine, 'WW');
      expect(engine.handle(EncEvent.question(correct: true)), isNull);
      final moments = _script(engine, 'WW');
      expect(moments.single.kind, EncKind.struggle);
      expect(moments.single.level, 1);
    });
  });

  group('heater and personal best', () {
    test('a perfect run fires heater tiers at 3, 5, and 8', () {
      final engine = _engine();
      final moments = _script(engine, 'CCCCCCCCCC');
      expect(moments.map((m) => m.kind), everyElement(EncKind.heater));
      expect(moments.map((m) => m.level), [1, 2, 3]);
    });

    test('a 70 percent run fires a heater and no struggle', () {
      final engine = _engine();
      // Streaks of correct answers with single wrong answers
      // mixed in: 7 correct of 10, never 2 wrong in a row.
      final moments = _script(engine, 'CCCWCCCWCC');
      expect(moments.where((m) => m.kind == EncKind.struggle), isEmpty);
      expect(
        moments.where((m) => m.kind == EncKind.heater).length,
        greaterThanOrEqualTo(1),
      );
    });

    test('a 40 percent run is carried by struggle support', () {
      final engine = _engine();
      final moments = _script(engine, 'WWCWWCWWCC');
      expect(
        moments.where((m) => m.kind == EncKind.struggle).length,
        greaterThanOrEqualTo(2),
      );
      expect(moments.where((m) => m.kind == EncKind.heater), isEmpty);
    });

    test('passing the stored best fires a personal best callout', () {
      final engine = _engine(knownBestStreak: 4);
      final moments = _script(engine, 'CCCCC');
      final pb = moments.where((m) => m.kind == EncKind.personalBest);
      expect(pb, hasLength(1));
      expect(pb.single.text, contains('5'));
      // The personal best replaces the tier 2 heater moment.
      expect(
        moments.where((m) => m.kind == EncKind.heater && m.level == 2),
        isEmpty,
      );
      expect(engine.bestStreak, 5);
    });
  });

  group('caps and cooldowns', () {
    test('a wide cooldown suppresses a new series, escalation still lands', () {
      final engine = _engine(
        config: const EncouragementConfig(cooldownQuestions: 4),
      );
      final moments = _script(engine, 'CCC');
      expect(moments.single.kind, EncKind.heater);
      // Two wrong answers two questions later: too soon for a
      // new series under a 4 question cooldown.
      expect(engine.handle(EncEvent.question(correct: false)), isNull);
      expect(engine.handle(EncEvent.question(correct: false)), isNull);
      expect(engine.handle(EncEvent.question(correct: false)), isNull);
      // By the fourth wrong the cooldown has passed and the
      // ladder lands at its top level, the choice.
      final late = engine.handle(EncEvent.question(correct: false));
      expect(late?.kind, EncKind.struggle);
      expect(late?.isChoice, isTrue);
    });

    test('the per session cap for a kind is respected', () {
      final engine = _engine(
        config: const EncouragementConfig(
          sessionCaps: {
            EncKind.struggle: 1,
            EncKind.heater: 3,
            EncKind.personalBest: 2,
            EncKind.milestone: 6,
            EncKind.quiet: 2,
          },
        ),
      );
      var struggleMoments = 0;
      for (var run = 0; run < 3; run++) {
        struggleMoments += _script(
          engine,
          'WW',
        ).where((m) => m.kind == EncKind.struggle).length;
        engine.endRun();
      }
      expect(struggleMoments, 1);
      expect(engine.shownCounts[EncKind.struggle], 1);
    });

    test('no line repeats inside the no repeat window', () {
      final first = _engine();
      final a = _script(first, 'CCC').single;
      final second = _engine(used: first.usedLineIds);
      final b = _script(second, 'CCC').single;
      expect(b.line.id, isNot(a.line.id));
      expect(second.usedLineIds, containsAll([a.line.id, b.line.id]));
    });
  });

  group('quiet lines and milestones', () {
    test('quiet lines never fire mid run', () {
      final engine = _engine();
      final moments = _script(engine, 'CWCWCWCWCW');
      expect(moments.where((m) => m.kind == EncKind.quiet), isEmpty);
    });

    test('quiet lines can fire at a natural pause after real work', () {
      final engine = _engine();
      _script(engine, 'CCCCC');
      final quiet = engine.handle(EncEvent.arrival(EncPlace.homeArrival));
      expect(quiet?.kind, EncKind.quiet);
      expect(quiet?.place, EncPlace.homeArrival);
    });

    test('quiet lines stay rare when the roll says no', () {
      final engine = _engine(rollValue: 0.9);
      _script(engine, 'CCCCC');
      expect(engine.handle(EncEvent.arrival(EncPlace.topicArrival)), isNull);
      expect(engine.handle(EncEvent.runFinished()), isNull);
    });

    test('a stage milestone names the topic and the strategy', () {
      final engine = _engine();
      final m = engine.handle(
        EncEvent.stageReturned(
          milestoneSubkind: 'stage',
          topic: 'Adding fractions',
          strategy: 'checking the worked steps',
          streak: 4,
        ),
      );
      expect(m?.kind, EncKind.milestone);
      expect(m?.text, contains('Adding fractions'));
      expect(m?.text, contains('checking the worked steps'));
    });

    test('a boss loss names the boss and never sounds like praise', () {
      final engine = _engine();
      final m = engine.handle(
        EncEvent.bossResult(
          won: false,
          bossName: 'Void Emperor',
          topic: 'Adding fractions',
        ),
      );
      expect(m?.kind, EncKind.milestone);
      expect(m?.line.subkind, 'bossLoss');
      expect(m?.text, contains('Void Emperor'));
      expect(m?.isCelebration, isFalse);
    });

    test('a boss win names the boss and the topic', () {
      final engine = _engine();
      final m = engine.handle(
        EncEvent.bossResult(
          won: true,
          bossName: 'Void Emperor',
          topic: 'Adding fractions',
          strategy: 'using a shield at the right moment',
        ),
      );
      expect(m?.line.subkind, 'bossWin');
      expect(m?.text, contains('Void Emperor'));
      expect(m?.text, contains('Adding fractions'));
    });

    test('milestones are ignored between questions', () {
      final engine = _engine();
      final m = engine.handle(
        EncEvent.spriteEarned(
          spriteName: 'Ember Phoenix',
          place: EncPlace.betweenQuestions,
        ),
      );
      expect(m, isNull);
    });
  });

  group('store', () {
    test('used lines persist per profile and expire after the window',
        () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final prefs = PrefixedPrefs(raw, 'profile.p1.');
      final store = EncouragementStore(prefs, noRepeatSessions: 3);
      var now = DateTime(2026, 12, 7, 9);
      await store.beginSession(now);
      await store.recordUsedLineIds({'line_a'});
      expect(store.recentlyUsedLineIds(), contains('line_a'));
      // Another profile sees none of it.
      final other = EncouragementStore(
        PrefixedPrefs(raw, 'profile.p2.'),
        noRepeatSessions: 3,
      );
      expect(other.recentlyUsedLineIds(), isEmpty);
      // Sessions 2 and 3 keep the line inside the window.
      for (var i = 0; i < 2; i++) {
        now = now.add(const Duration(hours: 5));
        await store.beginSession(now);
        expect(store.recentlyUsedLineIds(), contains('line_a'));
      }
      // Session 5 pushes it out of the 3 session window.
      for (var i = 0; i < 2; i++) {
        now = now.add(const Duration(hours: 5));
        await store.beginSession(now);
      }
      expect(store.recentlyUsedLineIds(), isNot(contains('line_a')));
    });

    test('sound defaults to off', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = EncouragementStore(PrefixedPrefs(raw, 'profile.p1.'));
      expect(store.soundOn, isFalse);
      await store.setSoundOn(true);
      expect(store.soundOn, isTrue);
    });
  });

  group('delivery widget', () {
    EncMoment momentFor(EncKind kind, int level) {
      final line = encPool(
        band: AgeBand.middle,
        kind: kind,
        level: level,
        themeId: 'arena',
        subkind: kind == EncKind.milestone ? 'stage' : '',
      ).first;
      return EncMoment(
        kind: kind,
        level: level,
        line: line,
        text: line.render(const {
          'topic': 'Adding fractions',
          'streak': '3',
          'boss': 'Void Emperor',
          'strategy': 'checking the worked steps',
          'sprite': 'Ember Phoenix',
        }),
        place: EncPlace.betweenQuestions,
      );
    }

    testWidgets('a choice moment renders three choices and returns one',
        (tester) async {
      EncChoice? chosen;
      var dismissed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EncouragementView(
              moment: momentFor(EncKind.struggle, 3),
              sprite: spriteCatalog.first,
              onDismiss: () => dismissed = true,
              onChoice: (c) => chosen = c,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Guided walkthrough'), findsOneWidget);
      expect(find.text('Easier practice set'), findsOneWidget);
      expect(find.text('Take a break'), findsOneWidget);
      await tester.tap(find.text('Guided walkthrough'));
      expect(chosen, EncChoice.walkthrough);
      expect(dismissed, isFalse);
    });

    testWidgets('a plain moment dismisses on tap', (tester) async {
      var dismissed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EncouragementView(
              moment: momentFor(EncKind.heater, 1),
              sprite: spriteCatalog.first,
              onDismiss: () => dismissed = true,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.byType(EncouragementView));
      expect(dismissed, isTrue);
    });

    testWidgets('the sound hook only runs when sound is on', (tester) async {
      var plays = 0;
      Widget build(bool on) => MaterialApp(
        home: Scaffold(
          body: EncouragementView(
            key: ValueKey(on),
            moment: momentFor(EncKind.heater, 1),
            sprite: spriteCatalog.first,
            onDismiss: () {},
            soundOn: on,
            onSound: () => plays++,
          ),
        ),
      );
      await tester.pumpWidget(build(false));
      expect(plays, 0);
      await tester.pumpWidget(build(true));
      expect(plays, 1);
      // Let the fade in delay elapse, then dispose the tree
      // so no auto dismiss timer is pending.
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpWidget(const SizedBox());
    });
  });
}
