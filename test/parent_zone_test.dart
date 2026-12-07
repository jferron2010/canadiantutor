// Tests for the parent zone: the grown up PIN, dashboard
// data assembly from a seeded ProgressService, the export
// and import round trip, and profile lock storage.

import 'dart:convert';

import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/content/scenarios.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/parent/dashboard_data.dart';
import 'package:canadian_tutor_app/parent/export_import.dart';
import 'package:canadian_tutor_app/parent/parent_store.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/sprites/catalog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('parent PIN', () {
    test('set then verify, right and wrong', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = ParentStore.over(raw);
      expect(store.hasParentPin, isFalse);
      expect(store.verifyParentPin('2468'), isFalse);
      await store.setParentPin('2468');
      expect(store.hasParentPin, isTrue);
      expect(store.verifyParentPin('2468'), isTrue);
      expect(store.verifyParentPin('2469'), isFalse);
      expect(store.verifyParentPin(''), isFalse);
      // The stored value is a digest, never the PIN itself.
      final stored = raw.getString('parentzone.pinHash');
      expect(stored, isNotNull);
      expect(stored, isNot(contains('2468')));
      expect(raw.getString('parentzone.pinSalt'), isNotNull);
    });

    test('changing the PIN replaces the old one', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = ParentStore.over(raw);
      await store.setParentPin('1111');
      await store.setParentPin('2222');
      expect(store.verifyParentPin('1111'), isFalse);
      expect(store.verifyParentPin('2222'), isTrue);
    });

    test('PIN format rules', () {
      expect(PinHasher.isValidPinFormat('123'), isFalse);
      expect(PinHasher.isValidPinFormat('1234'), isTrue);
      expect(PinHasher.isValidPinFormat('123456'), isTrue);
      expect(PinHasher.isValidPinFormat('1234567'), isFalse);
      expect(PinHasher.isValidPinFormat('12a4'), isFalse);
    });

    test('parent email is stored at family level', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = ParentStore.over(raw);
      expect(store.parentEmail, '');
      await store.setParentEmail('  parent@example.ca ');
      expect(store.parentEmail, 'parent@example.ca');
    });
  });

  group('dashboard assembly', () {
    test('accuracy, struggles, topics, and weekly numbers', () async {
      // A grade 5 topic with at least four drills becomes
      // the struggle spot: four attempted, one correct.
      final drillsByTopic = <String, List<MathExercise>>{};
      for (final e in allExercises.where(
        (e) => e.grade == GradeLevel.five && e.isDrill,
      )) {
        drillsByTopic.putIfAbsent(e.topic, () => []).add(e);
      }
      final struggleTopic = drillsByTopic.entries
          .firstWhere((entry) => entry.value.length >= 4)
          .key;
      final struggleDrills = drillsByTopic[struggleTopic]!;

      // A grade 5 scenario topic is completed through the
      // stage API data: four stored stages plus every
      // scenario question correct.
      final scenarioSet = allScenarioSets.firstWhere(
        (s) => s.grade == GradeLevel.five && s.topic != struggleTopic,
      );
      final correctIds = <String>[
        struggleDrills.first.id,
        for (final q in scenarioSet.questions) q.id,
      ];
      final stageEntries = [
        for (final stage in ['lesson', 'deepDive', 'guided', 'standardRun'])
          '5|${scenarioSet.topic}|$stage',
      ];

      final snapshot = RunSnapshot(
        grade: GradeLevel.five,
        strand: struggleDrills.first.strand,
        kind: ExerciseKind.drill,
        topic: struggleTopic,
        exerciseIds: [for (final e in struggleDrills.take(3)) e.id],
        index: 1,
        results: const [true],
      );

      SharedPreferences.setMockInitialValues({
        'profile.p1.hasProfile': true,
        'profile.p1.name': 'Test Kid',
        'profile.p1.grade': 5,
        'profile.p1.provinceId': 'ontario',
        'profile.p1.themeId': 'arena',
        'profile.p1.correct_number': 7,
        'profile.p1.total_number': 10,
        'profile.p1.correct_algebra': 1,
        'profile.p1.total_algebra': 4,
        'profile.p1.spriteAttemptedIds': [
          for (final e in struggleDrills.take(4)) e.id,
        ],
        'profile.p1.spriteCorrectIds': correctIds,
        'profile.p1.topicStagesDone': stageEntries,
        'profile.p1.spritePracticeDays': [
          '2026-12-07',
          '2026-12-08',
          '2026-11-30',
        ],
        'profile.p1.activityByDay': ['2026-12-07|10', '2026-12-08|10'],
        'profile.p1.spriteBestRun': 9,
        'profile.p1.spriteCurrentRun': 3,
        'profile.p1.streakDays': 4,
        'profile.p1.spriteComebacks': 2,
        'profile.p1.battleWins': 3,
        'profile.p1.battleWinsBand1': 2,
        'profile.p1.spriteUnlocked': [
          spriteCatalog[0].id,
          spriteCatalog[1].id,
        ],
        'profile.p1.runSnapshot': jsonEncode(snapshot.toJson()),
      });
      final raw = await SharedPreferences.getInstance();
      final progress = ProgressService(raw, keyPrefix: 'profile.p1.');

      // Wednesday of the week that starts Monday 2026-12-07.
      final dashboard = buildDashboard(
        profileId: 'p1',
        progress: progress,
        now: DateTime(2026, 12, 9),
      );

      expect(dashboard.childName, 'Test Kid');
      expect(dashboard.grade, GradeLevel.five);
      expect(dashboard.topicsTotal, greaterThan(0));
      expect(dashboard.topicsCompleted, 1);

      final number = dashboard.strandAccuracy.firstWhere(
        (row) => row.strand == Strand.number,
      );
      expect(number.correct, 7);
      expect(number.total, 10);
      expect(number.percent, 70);
      expect(dashboard.totalCorrect, 8);
      expect(dashboard.totalAttempted, 14);

      expect(dashboard.practiceDaysThisWeek, 2);
      expect(dashboard.practiceDaysTotal, 3);
      expect(dashboard.questionsThisWeek, 20);
      // 20 questions at 45 seconds each is 15 minutes.
      expect(dashboard.estimatedMinutesThisWeek, 15);

      expect(dashboard.dayStreak, 4);
      expect(dashboard.bestRun, 9);
      expect(dashboard.currentRun, 3);
      expect(dashboard.comebacks, 2);
      expect(dashboard.sessionsThisWeek, 2);

      expect(dashboard.spritesEarned, 2);
      expect(dashboard.mostRecentSpriteName, spriteCatalog[1].name);
      expect(dashboard.bossesBeaten, 3);
      expect(dashboard.bossesBeatenByBand[AgeBand.middle], 2);

      expect(dashboard.struggleSpots.length, 1);
      final spot = dashboard.struggleSpots.single;
      expect(spot.topic, struggleTopic);
      expect(spot.attempted, 4);
      expect(spot.correct, 1);
      expect(spot.missed, 3);

      expect(dashboard.unfinishedRunTopic, struggleTopic);
      expect(dashboard.earlyQuitTopics, [struggleTopic]);
    });

    test('an untouched profile assembles to zeroes', () async {
      SharedPreferences.setMockInitialValues({
        'profile.p7.hasProfile': true,
        'profile.p7.name': 'New Kid',
        'profile.p7.grade': 2,
      });
      final raw = await SharedPreferences.getInstance();
      final progress = ProgressService(raw, keyPrefix: 'profile.p7.');
      final dashboard = buildDashboard(
        profileId: 'p7',
        progress: progress,
        now: DateTime(2026, 12, 9),
      );
      expect(dashboard.topicsCompleted, 0);
      expect(dashboard.totalAttempted, 0);
      expect(dashboard.struggleSpots, isEmpty);
      expect(dashboard.unfinishedRunTopic, isNull);
      expect(dashboard.estimatedMinutesThisWeek, 0);
    });
  });

  group('export and import', () {
    test('round trip is lossless for every stored type', () async {
      SharedPreferences.setMockInitialValues({
        'profile.p1.hasProfile': true,
        'profile.p1.name': 'Ana',
        'profile.p1.grade': 3,
        'profile.p1.someDouble': 2.5,
        'profile.p1.someInt': 42,
        'profile.p1.spritePracticeDays': ['2026-12-01', '2026-12-02'],
        'profile.p2.hasProfile': true,
        'profile.p2.name': 'Ben',
        'profile.p2.marker': 'old data',
      });
      final raw = await SharedPreferences.getInstance();
      final parentStore = ParentStore.over(raw);

      final exported = exportProfileJson(raw, 'p1');
      expect(isValidExportJson(exported), isTrue);
      expect(exportedProfileId(exported), 'p1');

      final restored = await importProfileJson(
        raw,
        exported,
        targetProfileId: 'p2',
        parentStore: parentStore,
      );
      expect(restored, 6);

      // Types come back exactly: bool, int, double, String,
      // and List<String>.
      expect(raw.getBool('profile.p2.hasProfile'), isTrue);
      expect(raw.getInt('profile.p2.grade'), 3);
      expect(raw.get('profile.p2.grade'), isA<int>());
      expect(raw.getDouble('profile.p2.someDouble'), 2.5);
      expect(raw.get('profile.p2.someDouble'), isA<double>());
      expect(raw.getString('profile.p2.name'), 'Ana');
      expect(raw.getStringList('profile.p2.spritePracticeDays'), [
        '2026-12-01',
        '2026-12-02',
      ]);
      // The old target data was fully replaced.
      expect(raw.getString('profile.p2.marker'), isNull);

      // A backup of the replaced data was saved first.
      final backup = parentStore.importBackup('p2');
      expect(backup, isNotNull);
      expect(backup, contains('old data'));

      // Exporting the restored profile gives the same values
      // document as the original export.
      final reExported =
          jsonDecode(exportProfileJson(raw, 'p2')) as Map<String, dynamic>;
      final original = jsonDecode(exported) as Map<String, dynamic>;
      expect(reExported['values'], original['values']);
    });

    test('bad documents are rejected before any write', () async {
      SharedPreferences.setMockInitialValues({
        'profile.p2.name': 'Ben',
      });
      final raw = await SharedPreferences.getInstance();
      final parentStore = ParentStore.over(raw);
      expect(isValidExportJson('not json'), isFalse);
      expect(isValidExportJson('{"format":"other"}'), isFalse);
      await expectLater(
        importProfileJson(
          raw,
          'not json',
          targetProfileId: 'p2',
          parentStore: parentStore,
        ),
        throwsFormatException,
      );
      expect(raw.getString('profile.p2.name'), 'Ben');
    });
  });

  group('profile locks', () {
    test('default is no lock for every profile', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = ParentStore.over(raw);
      final config = store.lockFor('p1');
      expect(config.mode, ProfileLockMode.none);
      expect(config.isLocked, isFalse);
    });

    test('picture lock stores and verifies the sequence', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = ParentStore.over(raw);
      await store.setLock(
        'p1',
        const ProfileLockConfig(
          mode: ProfileLockMode.picture,
          pictureSequence: ['star', 'rocket', 'heart'],
        ),
      );
      final config = store.lockFor('p1');
      expect(config.mode, ProfileLockMode.picture);
      expect(config.isLocked, isTrue);
      expect(
        store.verifyPictureSequence(config, ['star', 'rocket', 'heart']),
        isTrue,
      );
      expect(
        store.verifyPictureSequence(config, ['rocket', 'star', 'heart']),
        isFalse,
      );
      expect(store.verifyPictureSequence(config, ['star']), isFalse);
      await store.clearLock('p1');
      expect(store.lockFor('p1').mode, ProfileLockMode.none);
    });

    test('PIN lock stores a digest and verifies', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final store = ParentStore.over(raw);
      await store.setLock('p3', ParentStore.pinLock('1357'));
      final config = store.lockFor('p3');
      expect(config.mode, ProfileLockMode.pin);
      expect(config.pinHash, isNot(contains('1357')));
      expect(store.verifyLockPin(config, '1357'), isTrue);
      expect(store.verifyLockPin(config, '1358'), isFalse);
      // Locks for other profiles stay untouched.
      expect(store.lockFor('p4').mode, ProfileLockMode.none);
    });
  });
}
