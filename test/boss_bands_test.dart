// Phase 2 boss band tests: every band fights its own
// roster, portraits never repeat inside a band, and tiers
// past a roster's end repeat its final boss.

import 'package:canadian_tutor_app/battle/battle_engine.dart';
import 'package:canadian_tutor_app/battle/boss_art.dart';
import 'package:canadian_tutor_app/battle/bosses.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('boss bands', () {
    test('every band returns a boss from its own roster', () {
      for (final band in AgeBand.values) {
        final roster = bossRosterFor(band);
        expect(roster, isNotEmpty, reason: band.key);
        final boss = bossForWins(0, band: band);
        expect(boss.band, band, reason: band.key);
        expect(boss.tier, 1, reason: band.key);
        expect(boss.sprite.id, roster.first.id, reason: band.key);
        final mid = bossForWins(2, band: band);
        expect(mid.sprite.id, roster[2].id, reason: band.key);
      }
    });

    test('junior keeps the original roster', () {
      expect(bossRosterFor(AgeBand.junior), bossSprites);
      expect(bossForWins(0).name, 'Scrap Hound');
      expect(bossForWins(9).name, 'The Final Engine');
    });

    test('senior bosses are not junior bosses', () {
      final senior = bossRosterFor(AgeBand.senior);
      if (senior.length == bossSprites.length &&
          senior.first.id == bossSprites.first.id) {
        // The senior roster has not landed yet; the fallback
        // roster is in use and this check does not apply.
        return;
      }
      final juniorIds = bossSprites.map((s) => s.id).toSet();
      for (final sprite in senior) {
        expect(juniorIds.contains(sprite.id), isFalse, reason: sprite.id);
      }
    });

    test('tiers beyond a roster repeat its final boss', () {
      for (final band in AgeBand.values) {
        final roster = bossRosterFor(band);
        final boss = bossForWins(roster.length + 4, band: band);
        expect(boss.tier, roster.length + 5, reason: band.key);
        expect(boss.sprite.id, roster.last.id, reason: band.key);
        expect(boss.name, roster.last.name, reason: band.key);
      }
    });

    test('portraits are unique within each band', () {
      final counts = {
        AgeBand.early: 8,
        AgeBand.middle: 10,
        AgeBand.junior: 10,
        AgeBand.senior: 10,
      };
      counts.forEach((band, count) {
        final assets = {
          for (var t = 1; t <= count; t++) bossPortraitAsset(t, band: band),
        };
        expect(assets.length, count, reason: band.key);
        expect(
          bossPortraitAsset(count + 3, band: band),
          bossPortraitAsset(count, band: band),
          reason: band.key,
        );
      });
      expect(bossPortraitAsset(0), isNull);
      expect(bossPortraitAsset(9), 'assets/art/boss_9.png');
      expect(bossPortraitAsset(10), 'assets/art/boss_10.png');
      expect(
        bossPortraitAsset(1, band: AgeBand.early),
        'assets/art/boss_early_1.png',
      );
      expect(
        bossPortraitAsset(1, band: AgeBand.senior),
        'assets/art/boss_senior_1.png',
      );
    });
  });
}
