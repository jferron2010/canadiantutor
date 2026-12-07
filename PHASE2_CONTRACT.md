# Phase 2 Contract: shared specs for every worker stream

Project: ~/workspace/app-ideas/canadian-tutor-app (Flutter, package
ca.jferron.canadiantutor). Read BUILD_NOTES.md and
assets/art/ART_NOTES.md first.

## Standing orders (Justin)

- Premium graphics and content. Nothing cheap, lazy, or lame.
- Battle sprites are badasses, not badges.
- Perfection outranks speed. Verify everything.
- ALL user facing text avoids dashes. No hyphen minus in prose,
  no en or em dashes. Write "Grades 1 to 3", not a range with a
  dash. The maths minus sign is U+2212, available as $minus in
  Dart strings and as the `minus` constant in models.dart.
- Do NOT touch Cobus's or Jeremiah's apps, repos, or keystores.
- Nothing published anywhere. Local files only.
- Existing 40 sprites, existing accomplishments, and existing
  earn rules stay intact. Existing content stays intact.

## Environment

- flutter: ~/workspace/tools/flutter/bin
- JDK 17: ~/workspace/tools/jdk17 (export JAVA_HOME to it)
- Always: export TMPDIR="$HOME/workspace/.tmp" before flutter
  or dart commands, and add the flutter bin dir to PATH.

## Age bands

enum AgeBand { early, middle, junior, senior } (engine adds it
to lib/models.dart, with bandForGrade: grades 1 to 3 early,
4 to 6 middle, 7 to 9 junior, 10 to 12 senior). Band keys used
in ids and file names: early, middle, junior, senior.

## File contracts (content and sprite workers create ONLY their
## own new files; the engine worker wires imports and creates
## empty stubs for any contract file that does not exist yet)

Scenarios (one file per band):
- lib/content/scenarios_early.dart -> const List<ScenarioSet> earlyScenarios
- lib/content/scenarios_middle.dart -> middleScenarios
- lib/content/scenarios_junior.dart -> juniorScenarios
- lib/content/scenarios_senior.dart -> seniorScenarios

Deep dives (one file per band), a map keyed 'gradeNumber|topic':
- lib/content/deepdives_early.dart -> const Map<String, String> earlyDeepDives
- lib/content/deepdives_middle.dart -> middleDeepDives
- lib/content/deepdives_junior.dart -> juniorDeepDives
- lib/content/deepdives_senior.dart -> seniorDeepDives

Band sprites (one file per band), const List<SpriteDef>:
- lib/sprites/catalog_early.dart -> earlySprites
- lib/sprites/catalog_middle.dart -> middleSprites
- lib/sprites/catalog_junior.dart -> juniorSprites
- lib/sprites/catalog_senior.dart -> seniorSprites
Plus lib/sprites/catalog_core2.dart -> coreSprites2 (8 sprites).

Band bosses (pixel SpriteDefs, accomplishmentId 'boss'):
- lib/battle/bosses_early.dart -> const List<SpriteDef> earlyBossSprites
- lib/battle/bosses_middle.dart -> middleBossSprites
- lib/battle/bosses_senior.dart -> seniorBossSprites
(Junior keeps the existing bossSprites in bosses.dart.)

Accomplishments:
- lib/sprites/accomplishments_bands.dart ->
  final List<Accomplishment> bandAccomplishments (120 band
  accomplishments) and extendedAccomplishments (8 core ones).
  The engine appends both lists to the existing accomplishments
  list. Order inside each list must match the sprite pairing
  order below.

## Models the engine adds (content workers code against these)

In lib/models.dart:

    enum AgeBand { early, middle, junior, senior }
    AgeBand bandForGrade(GradeLevel grade)

    class ScenarioSet {
      final GradeLevel grade;
      final Strand strand;
      final String topic;
      final String title;   // short scenario title
      final String story;   // the real life situation, and how
                            // the topic skill shows up in it
      final List<MathExercise> questions; // exactly 5
      const ScenarioSet({required ...});
    }

SpriteDef gains two optional fields (engine):
    final AgeBand? band;        // null means core, all bands
    final String? champAsset;   // portrait path for legendaries

SpriteStats gains (engine), all indexed by AgeBand:
    int bandCorrectCount(AgeBand b)
    int bandBossWinCount(AgeBand b)
    int bandMasteredCount(AgeBand b)   // topics mastered in band
    int bandScenarioCount(AgeBand b)   // scenario sets completed in band
    int bandTopicCount(AgeBand b)      // topics fully completed (all stages) in band
    int scenariosDone                  // global scenario sets completed
    int topicsCompleted                // global topics fully completed

## Topic stages (engine implements; content supplies the data)

Five mandatory stages per topic, in order:
1. lesson: the existing core lesson (already tracked).
2. deepDive: the band deep dive text for the topic.
3. guided: a guided practice run of 5 questions with support.
4. standardRun: a standard 10 question run, at least 8 correct.
5. scenario: the topic's scenario set, every question answered
   correctly at least once.
A topic is complete only when all five stages are done.

## Scenario content spec (per topic)

- One ScenarioSet for EVERY lesson topic in the band's grades.
  Enumerate topics from lib/content/lessons<grade>.dart and
  lib/content/grade_fills.dart (senior grades) so nothing is
  missed. The topic string, grade, and strand must match the
  lesson exactly.
- The story ties the skill to an everyday real life scenario:
  shopping, cooking, sports, games, money, building things,
  pets, weather, travel, sharing, measuring at home, saving,
  gardening, parties, transit, and similar. NOT careers or jobs
  as the framing. Age appropriate situations per grade.
- Exactly 5 questions per set. Each question applies the
  topic's skill inside the story's world (same characters and
  setting where natural). Use the wordProblem() builder from
  lib/content/builders.dart so answers are computed in code,
  never hand typed where arithmetic is involved. For multiple
  choice topics (fractions and conceptual topics, per the McTopics
  convention in the grade content files), use the drill() builder
  with options instead; keep kind wordProblem for typed ones.
- Every question: steps whose LAST step states the answer,
  a hint, unique id prefixed 'scn_<bandkey>_' plus grade and a
  running number, e.g. scn_early_g3_014.
- Reading load matches the grade: short sentences in grades 1
  to 3, richer stories later. Canadian context and Canadian
  spelling (practise as a verb in prose is fine either way;
  follow the existing files).
- Deep dive text per topic: 2 to 4 sentences, a second method
  or a deeper insight, plain words, no dashes.

## Boss rosters (pixel workers author grids in this order;
## art workers generate portraits in this order)

EARLY (assets/art/boss_early_1.png to boss_early_8.png).
Mischievous, playful menaces for young kids. Polished storybook
arcade style, never scary, never cheap.
1. boss_early_muddle_gnome, Muddle Gnome: cheeky garden gnome
   trickster, crooked hat, bag of scrambled number tiles.
2. boss_early_captain_puddle, Captain Puddle: pirate frog
   captain, eyepatch, yellow raincoat, rubber duck on his hat.
3. boss_early_tickle_witch, The Tickle Witch: giggling young
   witch, giant feather wand, hat too big for her.
4. boss_early_grumble_bear, Grumble Bear: huge grumpy teddy
   bear clutching a honey pot, too small crown.
5. boss_early_sir_slippery, Sir Slippery: slippery eel knight
   in a bubble helmet, foam sword.
6. boss_early_snack_dragon, The Snack Dragon: chubby baby
   dragon hoarding a mountain of cookies.
7. boss_early_madame_mixup, Madame Mixup: elegant magpie with
   dozens of shiny buttons who swaps everything around.
8. boss_early_king_wobble, King Wobble: wobbly translucent
   jelly king on a jelly throne. Early band final boss.

MIDDLE (assets/art/boss_middle_1.png to boss_middle_10.png).
Adventure menace for grades 4 to 6, dark arcade style like the
existing set but a step gentler than junior.
1. boss_middle_boltbeak, Boltbeak: clockwork raven, brass
   gears, lightning key beak.
2. boss_middle_quarry_golem, The Quarry Golem: rock golem,
   glowing gem eyes, cracked stone fists.
3. boss_middle_venom_vine, Venom Vine: giant carnivorous
   plant, snapping pods, dripping fangs.
4. boss_middle_captain_coral, Captain Coral: armored crab
   pirate captain, coral crown, pearl claw.
5. boss_middle_frostbite_fox, Frostbite Fox: sleek ice fox,
   crystal shard tail, frost breath.
6. boss_middle_thunder_ram, Thunder Ram: storm ram, crackling
   lightning horns, cloud wool.
7. boss_middle_alchemist, The Alchemist: hooded potion master,
   bubbling flasks, green smoke.
8. boss_middle_geargrinder, Geargrinder: spinning saw blade
   mech, grinding teeth, sparks.
9. boss_middle_night_librarian, The Night Librarian: stern
   owl mech, shutter eyes, chained books.
10. boss_middle_magma_toad, Magma Toad Emperor: colossal
    magma toad, molten cracks, lava crown. Middle final boss.

JUNIOR additions (existing roster stays):
- assets/art/boss_9.png: Abyss Sovereign, crowned leviathan of
  the abyss, cyan glow, matching the existing junior portraits.
- assets/art/boss_10.png: The Final Engine, war machine that
  runs on thunder, gold core, the scariest junior portrait
  after the Void Emperor.

SENIOR (assets/art/boss_senior_1.png to boss_senior_10.png).
The most menacing set. Dark cosmic arcade, dramatic rim light.
1. boss_senior_null_pointer, Null Pointer: glitching phantom,
   fractured white mask, static wings.
2. boss_senior_ledger_wraith, Ledger Wraith: armored revenant
   dragging chains of glowing account books.
3. boss_senior_hex_witch, Hexadecimal Witch: digital witch,
   floating code runes, binary halo.
4. boss_senior_margin_call, The Margin Call: shadow shark in
   a torn suit, glowing red graph teeth.
5. boss_senior_oblivion_cartographer, Oblivion Cartographer:
   hooded figure unrolling a map of a void, stars falling off
   the edges.
6. boss_senior_singularity_monk, Singularity Monk: silent
   robed monk, event horizon halo, folded hands.
7. boss_senior_chrono_reaper, Chrono Reaper: clockwork reaper,
   gear scythe, cracked hourglass.
8. boss_senior_leviathan_prime, Leviathan Prime: armored deep
   sea leviathan, bioluminescent plating.
9. boss_senior_entropy_queen, Entropy Queen: decaying star
   empress, crumbling crown, nebula gown.
10. boss_senior_final_exam, The Final Exam: towering faceless
    examiner in academic robes holding a burning seal. Senior
    final boss.

## Sprite expansion spec

Per band: 30 new sprites. Rarity split in this exact order,
paired with the accomplishment template in the same order:
12 common, 9 rare, 6 epic, 3 legendary.

Band accomplishment template (prefix is the band key, for
example early_correct1). Predicates use the band stats above.
- common: <b>_correct1 (band correct >= 1), <b>_correct25,
  <b>_correct75, <b>_correct150, <b>_scenario1 (band scenarios
  >= 1), <b>_scenario3, <b>_topic1 (band topics completed
  >= 1), <b>_master1 (band mastered >= 1), <b>_bosswin1 (band
  boss wins >= 1), <b>_correct300, <b>_scenario6, <b>_topic3
- rare: <b>_correct500, <b>_master3, <b>_scenario10,
  <b>_topic5, <b>_bosswin3, <b>_correct750, <b>_master5,
  <b>_scenario15, <b>_topic8
- epic: <b>_correct1000, <b>_master8, <b>_bosswin5,
  <b>_topic12, <b>_scenario25, <b>_master12
- legendary: <b>_bosswin10, <b>_correct2000, <b>_master15

Sprite pairing: sprite number n in a band list (commons first,
then rares, epics, legendaries) carries the accomplishmentId
of template entry n in the same order. Band legendary sprites
are entries 28, 29, 30 and MUST be these ids and names, in
this order (champion portraits are generated against them):
- early: lg_early_starwhale "Starwhale", lg_early_aurora_owl
  "Aurora Owl", lg_early_ember_phoenix "Ember Phoenix"
- middle: lg_middle_tidal_kraken "Tidal Kraken",
  lg_middle_rune_tortoise "Rune Tortoise",
  lg_middle_storm_griffin "Storm Griffin"
- junior: lg_junior_void_samurai "Void Samurai",
  lg_junior_chaos_hydra "Chaos Hydra", lg_junior_eclipse_wolf
  "Eclipse Wolf"
- senior: lg_senior_event_horizon "Event Horizon",
  lg_senior_golden_ratio "The Golden Ratio",
  lg_senior_last_theorem "The Last Theorem"

Core expansion (catalog_core2.dart, 8 sprites) paired with the
extended accomplishments in this order:
1. core_archive_fox "Archive Fox", rare, correct1500
2. core_voyage_turtle "Voyage Turtle", rare, days60
3. core_quasar_moth "Quasar Moth", epic, correct2500
4. core_compass_kraken "Compass Kraken", epic, scenarios40
5. core_monsoon_crane "Monsoon Crane", epic, correct3500
6. lg_core_timekeeper "The Timekeeper", legendary, topics30
7. lg_core_worldtree "Worldtree Guardian", legendary, days100
8. lg_core_first_light "First Light", legendary, correct5000
Extended accomplishment ids: correct1500 (total correct
>= 1500), days60 (practice days >= 60), correct2500,
scenarios40 (global scenariosDone >= 40), correct3500,
topics30 (global topicsCompleted >= 30), days100,
correct5000.

Champion portraits (art worker B). Every legendary gets a
UNIQUE portrait in assets/art/, set on the sprite as
champAsset by the sprite or engine worker:
- Existing 7 legendaries keep champ_1.png to champ_6.png for
  the first six (void_emperor, solar_reactor, night_sovereign,
  plasma_leviathan, zenith_circuit, astral_emperor). The
  seventh, omega_circuit "Omega Circuit", gets a NEW portrait
  assets/art/champ_7.png (engine sets champAsset on it).
- Every new legendary (12 band + 3 core) gets
  assets/art/champ_<spriteId>.png, for example
  assets/art/champ_lg_early_starwhale.png, and its SpriteDef
  sets champAsset to that path.

Sprite art direction per band (16 by 16 pixel grids, same
SpriteDef system as lib/sprites/catalog.dart; study it first):
- early: storybook critters with soft glow accents, brighter
  palettes. Still detailed and polished, never clip art flat.
- middle: adventure beasts and explorer mechs, mid tone menace.
- junior: the existing edgy cyber beast style, dark bases,
  electric accents, glowing eyes.
- senior: cosmic, geometric, and scholarly constructs:
  seraphs, orrery machines, glass golems, sphinxes.
Stats scale like the existing catalog: commons roughly 15 to
45 per stat, rares 40 to 65, epics 60 to 85, legendaries 85
to 100. Skill kinds by rarity: commons extraAttempt or hint,
rares hint or shield, epics walkthrough or mend, legendaries
any kind (stronger form is handled by rarity at runtime).
Every sprite: unique silhouette, no two grids alike in a band,
16 rows of exactly 16 characters, palette indices valid for
its palette, glowIndices non empty.

Boss pixel grids: follow lib/battle/bosses.dart exactly
(SpriteDef, accomplishmentId 'boss', display stats escalating
by tier: early roughly 15 to 60, middle 20 to 85, senior 30
to 100).

## Art generation spec

- Use media.generate_image, one call per portrait, square.
  Style per band as in the rosters above. NO text in any image.
- After generation, view every image. Reject and regenerate
  anything cheap, muddy, distorted, off brief, or with text or
  garbled anatomy. Perfection over pace.
- Downscale with Pillow (Lanczos) to max 1024 px on the long
  edge so each PNG stays under about 1.5 MB. Save finals into
  assets/art/ with the exact file names in this contract.
- Build contact sheets with Pillow into previews/:
  bosses-early-sheet.png, bosses-middle-sheet.png,
  bosses-senior-sheet.png, champions-new-sheet.png.
- Write your review notes to previews/art_notes_<yourkey>.md
  (per image: what it depicts, attempts needed). Do not edit
  assets/art/ART_NOTES.md; the coordinator merges notes.
