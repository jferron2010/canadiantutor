// Sprite art tests: every catalog sprite and every boss
// renders at battle size in every animation state without
// error, locked silhouettes render, and the animation state
// API covers idle, attack, hurt, faint and victory. Every
// collectible sprite also resolves to generated illustrated
// artwork that really loads from the asset bundle, and
// SpriteView prefers that artwork over the pixel painter.

import 'package:canadian_tutor_app/battle/bosses.dart';
import 'package:canadian_tutor_app/sprites/catalog.dart';
import 'package:canadian_tutor_app/sprites/sprite_art.dart';
import 'package:canadian_tutor_app/sprites/sprite_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('animation states cover the full set', () {
    expect(
      SpriteAnimState.values,
      containsAll(<SpriteAnimState>[
        SpriteAnimState.idle,
        SpriteAnimState.attack,
        SpriteAnimState.hurt,
        SpriteAnimState.faint,
        SpriteAnimState.victory,
      ]),
    );
    expect(SpriteAnimState.values.length, 5);
  });

  testWidgets('every sprite renders in every state at battle size',
      (tester) async {
    for (final sprite in spriteCatalog) {
      for (final state in SpriteAnimState.values) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Center(
                child: SpriteView(
                  sprite: sprite,
                  size: 120,
                  animated: true,
                  animState: state,
                  animToken: 1,
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));
        expect(
          tester.takeException(),
          isNull,
          reason: '${sprite.id} in $state',
        );
      }
    }
  });

  testWidgets('every boss renders in every state at battle size',
      (tester) async {
    for (final boss in bossSprites) {
      for (final state in SpriteAnimState.values) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Center(
                child: SpriteView(
                  sprite: boss,
                  size: 120,
                  animated: true,
                  animState: state,
                  animToken: 1,
                ),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));
        expect(
          tester.takeException(),
          isNull,
          reason: '${boss.id} in $state',
        );
      }
    }
  });

  testWidgets('locked silhouettes render for every sprite',
      (tester) async {
    for (final sprite in spriteCatalog) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SpriteView(sprite: sprite, size: 120, locked: true),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: sprite.id);
    }
  });

  test('every collectible sprite has illustrated art that loads', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    expect(spriteCatalog.length, 168);
    for (final sprite in spriteCatalog) {
      final asset = spriteArtAsset(sprite);
      expect(asset, isNotNull, reason: '${sprite.id} has no artwork');
      final data = await rootBundle.load(asset!);
      expect(
        data.lengthInBytes,
        greaterThan(10000),
        reason: '$asset looks empty for ${sprite.id}',
      );
    }
  });

  testWidgets('sprite view prefers the illustrated portrait', (tester) async {
    final sprite = spriteById('obsidian_drake');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(child: SpriteView(sprite: sprite, size: 120)),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('boss sprites keep the pixel painter (no portrait art)',
      (tester) async {
    final boss = bossSprites.first;
    expect(spriteArtAsset(boss), isNull);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(child: SpriteView(sprite: boss, size: 120)),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(Image), findsNothing);
    expect(find.byType(CustomPaint), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('one shot states settle without error', (tester) async {
    final sprite = spriteCatalog.first;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SpriteView(
              sprite: sprite,
              size: 120,
              animated: true,
              animState: SpriteAnimState.faint,
              animToken: 1,
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 1200));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SpriteView(
              sprite: sprite,
              size: 120,
              animated: true,
              animState: SpriteAnimState.victory,
              animToken: 2,
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 1000));
    expect(tester.takeException(), isNull);
  });
}
