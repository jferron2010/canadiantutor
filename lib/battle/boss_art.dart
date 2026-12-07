// Generated boss portraits for the Boss Battle Arena. The
// pixel sprites still fight the animated rounds; the
// portraits carry the presentation moments (the invite, the
// versus intro, the pick screen) where a big menacing face
// sells the fight. Every band has its own portrait set and
// no portrait repeats inside a band: tiers past the end of
// a band roster reuse that band's final portrait.

import 'dart:math';

import 'package:flutter/material.dart';

import '../models.dart';
import '../sprites/catalog.dart';
import '../sprites/sprite_view.dart';
import '../theme/game_theme.dart';
import 'battle_engine.dart';

/// The portrait asset for a boss tier in one age band, or
/// null when the tier has no generated art. Junior tiers use
/// the original boss portraits; the other bands use their
/// own sets. Tiers past a band's portrait count reuse the
/// final portrait of that band.
String? bossPortraitAsset(int tier, {AgeBand band = AgeBand.junior}) {
  if (tier < 1) return null;
  switch (band) {
    case AgeBand.early:
      return 'assets/art/boss_early_${min(tier, 8)}.png';
    case AgeBand.middle:
      return 'assets/art/boss_middle_${min(tier, 10)}.png';
    case AgeBand.junior:
      return 'assets/art/boss_${min(tier, 10)}.png';
    case AgeBand.senior:
      return 'assets/art/boss_senior_${min(tier, 10)}.png';
  }
}

/// The generated champion portrait for a legendary sprite.
/// A sprite with its own champAsset always uses it. Older
/// legendaries without one fall back to their place in the
/// legendary line up; six portraits cover that line up and
/// later legendaries share the final portrait.
String? champPortraitAsset(SpriteDef sprite) {
  if (sprite.rarity != Rarity.legendary) return null;
  final own = sprite.champAsset;
  if (own != null) return own;
  var index = 0;
  for (final s in spriteCatalog) {
    if (s.rarity != Rarity.legendary) continue;
    index++;
    if (s.id == sprite.id) break;
  }
  if (index < 1) index = 1;
  if (index > 6) index = 6;
  return 'assets/art/champ_$index.png';
}

/// A framed boss portrait with a rarity coloured glow. Falls
/// back to the animated pixel sprite when the asset is
/// missing, so the arena never shows a broken frame.
class BossPortrait extends StatelessWidget {
  final BossDef boss;
  final double size;

  const BossPortrait({super.key, required this.boss, this.size = 140});

  @override
  Widget build(BuildContext context) {
    final asset = bossPortraitAsset(boss.tier, band: boss.band);
    final fallback = SpriteView(sprite: boss.sprite, size: size, animated: true);
    if (asset == null) return fallback;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: GamePalette.neonPink, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: GamePalette.neonPink.withValues(alpha: 0.45),
            blurRadius: 22,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(
          asset,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => fallback,
        ),
      ),
    );
  }
}
