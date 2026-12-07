// Tests for the new product systems: theme packs, province
// packs, child profile storage isolation, the multiplication
// fluency track, and boss portrait mapping.

import 'dart:math';

import 'package:canadian_tutor_app/battle/boss_art.dart';
import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/content/multiplication.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/provinces.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/themes/theme_pack.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('theme packs', () {
    test('ids are unique and every pack is fully labelled', () {
      final ids = themePacks.map((p) => p.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final pack in themePacks) {
        expect(pack.name, isNotEmpty, reason: pack.id);
        expect(pack.tagline, isNotEmpty, reason: pack.id);
        expect(pack.recommendedLabel, isNotEmpty, reason: pack.id);
        expect(pack.currencyName, isNotEmpty, reason: pack.id);
        expect(pack.capstoneName, isNotEmpty, reason: pack.id);
      }
    });

    test('the three launch packs are live', () {
      final live = themePacks.where((p) => p.live).map((p) => p.id).toSet();
      expect(live, containsAll(<String>{'arena', 'detective', 'garden'}));
    });

    test('no theme copy contains a dash', () {
      for (final pack in themePacks) {
        for (final s in [
          pack.name,
          pack.tagline,
          pack.recommendedLabel,
          pack.currencyName,
          pack.progressLabel,
          pack.capstoneName,
        ]) {
          expect(s.contains('\u2014'), isFalse, reason: s);
          expect(s.contains('\u2013'), isFalse, reason: s);
          expect(s.contains(' - '), isFalse, reason: s);
        }
      }
    });

    test('unknown theme id falls back to the arena', () {
      expect(themePackById('nope').id, 'arena');
    });
  });

  group('province packs', () {
    test('ontario and alberta are live, quebec is listed last', () {
      expect(provinceById('ontario').live, isTrue);
      expect(provinceById('alberta').live, isTrue);
      expect(provincePacks.last.id, 'quebec');
      expect(provincePacks.last.live, isFalse);
    });
  });

  group('child profiles', () {
    test('two profiles keep fully separate progress', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final a = ProgressService(raw, keyPrefix: 'profile.p1.');
      final b = ProgressService(raw, keyPrefix: 'profile.p2.');
      await a.saveProfile(
        const Profile(name: 'Ana', grade: GradeLevel.three),
      );
      await b.saveProfile(
        const Profile(
          name: 'Ben',
          grade: GradeLevel.nine,
          provinceId: 'alberta',
          themeId: 'garden',
        ),
      );
      expect(a.profile.name, 'Ana');
      expect(a.profile.grade, GradeLevel.three);
      expect(b.profile.name, 'Ben');
      expect(b.profile.grade, GradeLevel.nine);
      expect(b.profile.provinceId, 'alberta');
      expect(b.profile.themeId, 'garden');
      await a.recordOutcome(
        exercise: allExercises.first,
        correct: true,
        comeback: false,
      );
      expect(a.totalCorrectAll, greaterThan(0));
      expect(b.totalCorrectAll, 0);
    });

    test('profile store remembers ids and the active profile', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await ProfileStore.load();
      expect(store.hasProfiles, isFalse);
      final id1 = await store.createProfileId();
      final id2 = await store.createProfileId();
      expect(id1, isNot(id2));
      expect(store.profileIds, containsAll([id1, id2]));
      await store.setActiveProfileId(id2);
      expect(store.activeProfileId, id2);
      await store.removeProfileId(id2);
      expect(store.profileIds, isNot(contains(id2)));
      expect(store.activeProfileId, id1);
    });

    test('reset progress keeps province and theme', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final p = ProgressService(raw, keyPrefix: 'profile.p9.');
      await p.saveProfile(
        const Profile(
          name: 'Cid',
          grade: GradeLevel.six,
          provinceId: 'alberta',
          themeId: 'detective',
        ),
      );
      await p.resetProgress();
      expect(p.profile.provinceId, 'alberta');
      expect(p.profile.themeId, 'detective');
      expect(p.profile.grade, GradeLevel.six);
    });
  });

  group('multiplication track', () {
    test('every level generates 20 unique questions with true answers', () {
      for (final level in multLevels) {
        final run = generateMultRun(level.key, _FixedRandom());
        expect(run.length, 20, reason: level.key);
        final keys = run.map((q) => q.prompt).toSet();
        expect(keys.length, run.length, reason: level.key);
        for (final q in run) {
          expect(q.answer, q.a * q.b, reason: q.prompt);
        }
      }
    });

    test('ghost fraction clamps and stopwatch formats', () {
      expect(ghostFraction(500, 1000, 20), closeTo(0.5, 0.001));
      expect(ghostFraction(5000, 1000, 20), 1);
      expect(ghostFraction(500, null, 20), 0);
      expect(fmtStopwatch(67400), '1:07.4');
      expect(fmtStopwatch(9400), '9.4');
    });

    test('a best only counts on a perfect run', () async {
      SharedPreferences.setMockInitialValues({});
      final raw = await SharedPreferences.getInstance();
      final p = ProgressService(raw, keyPrefix: 'profile.p5.');
      expect(await p.recordMultRun('facts9', 60000, 19, 20), isFalse);
      expect(p.multBestMs('facts9'), isNull);
      expect(await p.recordMultRun('facts9', 60000, 20, 20), isTrue);
      expect(p.multBestMs('facts9'), 60000);
      expect(await p.recordMultRun('facts9', 70000, 20, 20), isFalse);
      expect(await p.recordMultRun('facts9', 50000, 20, 20), isTrue);
      expect(p.multGhostMs('facts9'), 50000);
      expect(p.multRuns('facts9'), 4);
    });
  });

  group('boss art', () {
    test('junior tiers 1 to 10 each have their own portrait', () {
      for (var t = 1; t <= 10; t++) {
        expect(bossPortraitAsset(t), 'assets/art/boss_$t.png');
      }
      expect(bossPortraitAsset(11), 'assets/art/boss_10.png');
      expect(bossPortraitAsset(0), isNull);
    });
  });
}

/// A deterministic Random for generator tests.
class _FixedRandom implements Random {
  int _seed = 42;

  @override
  int nextInt(int max) {
    _seed = (_seed * 1103515245 + 12345) & 0x7fffffff;
    return _seed % max;
  }

  @override
  double nextDouble() => nextInt(1000000) / 1000000;

  @override
  bool nextBool() => nextInt(2) == 0;
}
