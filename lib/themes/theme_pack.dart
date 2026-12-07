// Data driven theme packs. A theme is art plus labels plus a
// capstone flavour, never a new code path: the practice run,
// the scoring, and the capstone slot all read these fields.
// Every pack is selectable by every child regardless of age or
// gender. The recommendation label guides the picker only.
// Mechanics scale by grade inside every pack: no fail states
// in grades 1 to 3, timed pressure optional under grade 4,
// exam style capstones from grade 9 up.

import 'package:flutter/material.dart';

/// What kind of capstone a pack plays when a child fills the
/// progress meter.
enum CapstoneKind { bossBattle, caseSolved, gardenBloom, none }

class ThemePack {
  final String id;
  final String name;
  final String tagline;

  /// Picker guidance only, such as 'Great for ages 9 to 11'.
  final String recommendedLabel;

  /// The clean streak currency, renamed per pack.
  final String currencyName;

  /// What the child is working toward, in pack words.
  final String progressLabel;

  /// The capstone event name, in pack words.
  final String capstoneName;

  final CapstoneKind capstoneKind;

  /// Accent colour for cards, meters, and glows in this pack.
  final Color accent;
  final Color accentSoft;

  /// Bundled art for the pack hero card, when generated art
  /// ships with the pack.
  final String? heroArt;

  /// True when the pack is fully playable in this build.
  final bool live;

  const ThemePack({
    required this.id,
    required this.name,
    required this.tagline,
    required this.recommendedLabel,
    required this.currencyName,
    required this.progressLabel,
    required this.capstoneName,
    required this.capstoneKind,
    required this.accent,
    required this.accentSoft,
    this.heroArt,
    this.live = false,
  });
}

const Color _navy = Color(0xFF1E2540);

const List<ThemePack> themePacks = [
  ThemePack(
    id: 'arena',
    name: 'Boss Battle Arena',
    tagline: 'Collect tough sprites, build a party, and take down bosses pegged to your level.',
    recommendedLabel: 'Great for ages 9 to 13',
    currencyName: 'streak points',
    progressLabel: 'Battle charge',
    capstoneName: 'Boss battle',
    capstoneKind: CapstoneKind.bossBattle,
    accent: Color(0xFF3DF2FF),
    accentSoft: _navy,
    heroArt: 'assets/art/arena_bg.png',
    live: true,
  ),
  ThemePack(
    id: 'detective',
    name: 'Detective Agency',
    tagline: 'Every finished topic earns a clue. Finish a strand and crack the case wide open.',
    recommendedLabel: 'Great for ages 9 to 12',
    currencyName: 'detective notes',
    progressLabel: 'Case progress',
    capstoneName: 'Case solved',
    capstoneKind: CapstoneKind.caseSolved,
    accent: Color(0xFFFFB84D),
    accentSoft: _navy,
    heroArt: 'assets/art/detective_board.png',
    live: true,
  ),
  ThemePack(
    id: 'garden',
    name: 'Garden Friends',
    tagline: 'Grow flowers, trees, and a garden full of animal friends, one correct answer at a time.',
    recommendedLabel: 'Great for ages 6 to 9',
    currencyName: 'seeds',
    progressLabel: 'Garden growth',
    capstoneName: 'Big bloom',
    capstoneKind: CapstoneKind.gardenBloom,
    accent: Color(0xFF7DFF5E),
    accentSoft: _navy,
    heroArt: 'assets/art/garden_bg.png',
    live: true,
  ),
  ThemePack(
    id: 'dino',
    name: 'Dinosaur Dig',
    tagline: 'Dig up fossils piece by piece and fill your own museum.',
    recommendedLabel: 'Great for ages 6 to 9',
    currencyName: 'dig tokens',
    progressLabel: 'Dig progress',
    capstoneName: 'Skeleton complete',
    capstoneKind: CapstoneKind.none,
    accent: Color(0xFFD9A05B),
    accentSoft: _navy,
  ),
  ThemePack(
    id: 'sanctuary',
    name: 'Animal Sanctuary',
    tagline: 'Rescue animals, build their habitats, and release them when you master a strand.',
    recommendedLabel: 'Great for ages 9 to 11',
    currencyName: 'care points',
    progressLabel: 'Sanctuary progress',
    capstoneName: 'Release day',
    capstoneKind: CapstoneKind.none,
    accent: Color(0xFF6BE3C3),
    accentSoft: _navy,
  ),
  ThemePack(
    id: 'robotlab',
    name: 'Robot Lab',
    tagline: 'Build and upgrade robots that race and tackle obstacle courses.',
    recommendedLabel: 'Great for ages 9 to 12',
    currencyName: 'parts',
    progressLabel: 'Build progress',
    capstoneName: 'Course cleared',
    capstoneKind: CapstoneKind.none,
    accent: Color(0xFF8FA0C4),
    accentSoft: _navy,
  ),
  ThemePack(
    id: 'city',
    name: 'City Mayor',
    tagline: 'Run a growing city where budgets and building decisions use real math.',
    recommendedLabel: 'Great for ages 12 to 14',
    currencyName: 'city funds',
    progressLabel: 'City growth',
    capstoneName: 'City milestone',
    capstoneKind: CapstoneKind.none,
    accent: Color(0xFF6EC6FF),
    accentSoft: _navy,
  ),
  ThemePack(
    id: 'music',
    name: 'Music Producer',
    tagline: 'Earn loops and instruments, and compose tracks as you master strands.',
    recommendedLabel: 'Great for ages 12 to 14',
    currencyName: 'fans',
    progressLabel: 'Studio progress',
    capstoneName: 'Track released',
    capstoneKind: CapstoneKind.none,
    accent: Color(0xFFFF4FA3),
    accentSoft: _navy,
  ),
  ThemePack(
    id: 'rankup',
    name: 'Rank Up',
    tagline: 'Climb from bronze to master in every strand with timed exam style challenges.',
    recommendedLabel: 'Great for ages 14 and up',
    currencyName: 'rank points',
    progressLabel: 'Rank progress',
    capstoneName: 'Rank challenge',
    capstoneKind: CapstoneKind.none,
    accent: Color(0xFFFFD23D),
    accentSoft: _navy,
  ),
];

ThemePack themePackById(String id) {
  for (final pack in themePacks) {
    if (pack.id == id) return pack;
  }
  return themePacks.first;
}
