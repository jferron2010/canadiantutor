# Canadian Tutor App: first test run build notes

Status: code and content complete. Full test suite green:
271 tests passing, zero failures, and dart analyze reports
no errors or warnings (14 info level lint notes only). The
signed APK build is still outstanding. Web build DONE Dec 7
(flutter build web --release, exit 0, verified: build/web has
index.html and main.dart.js containing the v2-only "The Final
Exam" boss). APK packaging is blocked on this machine, diagnosed
Dec 7 after five failed attempts (flutter build apk, gradlew
--no-daemon, clean daemon registry on both Gradle homes, and a
foreground run): the Gradle daemon starts, binds localhost and
waits, but the client never reaches it ("first result from the
daemon was empty" / "could not dispatch a message to the
daemon"). Plain loopback TCP works here (Python and Java socket
tests pass), so this is specific to Gradle's daemon IPC on this
machine. org.gradle.daemon=false was added to
android/gradle.properties; it did not help. Fix: build the APK
the way the boys' apps do it, in GitHub Actions. This app has
no repo or workflows yet; copy build-apk.yml and deploy-web.yml
from cobus-math-tutor, create the repo, push, and let Actions
produce the signed APK and the Pages link. Keystore and
key.properties already exist locally under
~/workspace/app-ideas/keystores/ and android/key.properties.

## What this build is

A new app (package ca.jferron.canadiantutor) forked from the
proven Math Tutor v1.11.0 engine. Cobus's and Jeremiah's apps
are untouched. Offline, no accounts, no ads, no tracking.
Local build only: nothing published to stores or remotes.

## Shell

- Multi child profiles: each child gets a fully separate
  progress space on the device (prefixed storage), with name,
  grade 1 to 12, province pack, and theme pack.
- Province picker: Ontario full, Alberta sample pack live in
  the picker, other provinces listed with roadmap notes.
- Theme picker: all packs listed for every child regardless
  of age or gender, with recommendation labels. Live packs:
  Boss Battle Arena, Detective Agency, Garden Friends.
- Settings: name, grade 1 to 12, province, and theme can all
  change after setup. Restart keeps province and theme.

## Themes

- Boss Battle Arena: the full v1.11.0 battle system, plus
  generated boss portraits on the invite, pick screen, and
  versus intro, an arena backdrop banner, and generated
  champion portraits on legendary sprite detail pages.
  Badges were dropped as a priority on Justin's correction:
  the art effort went to badass battle sprites instead.
- Detective Agency: case board screen with generated board
  art, clue progress on the shared charge meter, case solved
  capstone.
- Garden Friends: garden screen with generated garden and
  animal art, growth stages on the shared charge meter, big
  bloom capstone.
- Theme wrappers are data driven (lib/themes/theme_pack.dart):
  a new pack is art plus labels plus a capstone kind.

## Multiplication track

Six levels from tables to 5 up to three digit by one digit.
Runs of 20 generated questions, a ghost bar racing the last
run, and personal bests that only count on perfect runs.
Untimed under grade 4.

## Content

- Ontario grades 5 to 7 ported unchanged from Math Tutor
  v1.11.0 (exact drill counts asserted in tests).
- Ontario grades 1, 2, 3, 4, 8, 9, 10, 11, 12 newly written
  in parallel streams, mapped to the Ontario curriculum,
  hybrid answering (typed with retry on computation, multiple
  choice on fractions and conceptual topics, registered per
  grade in each file's McTopics set).
- Totals: 2,930 Ontario exercises and 302 lessons. Per grade
  drills: 170, 162, 175, 227, 324, 352, 336, 272, 263, 152,
  152, 168 for grades 1 to 12, plus 137 word problems.
- Senior strand fills: grade 10 gained Number, Data, and
  Financial topics, grade 11 a Data topic, and grade 12 a
  Number topic, so no strand card is empty in any grade.
- EQAO style mixed review and exam readiness topics in
  grade 9; exam readiness topics in grades 10 to 12.
- Alberta sample: 36 exercises across grades 5 and 6 proving
  a second province pack loads.
- Every content stream ran its own verification harness
  (answer keys recomputed, steps checked to end at the
  stated answer, multiple choice options validated) plus
  hand spot checks, per the perfection standing order.
  Defects the harnesses caught were fixed inside the streams
  before handoff.

## Bugs the new tests caught and fixed

- Search: a "grade N" phrase now works as a grade filter.
  Before, the word grade matched every entry and a bare digit
  matched topic names like Multiplication to 7 by 7, leaking
  other grades into narrowed searches.
- First run setup: the Start learning button could stay
  disabled after typing a name, because nothing rebuilt the
  screen as text changed. The button is now always active and
  asks for a name when tapped empty.
- Multiplication: the Tables to 5 level could only make 16
  unique pairs, short of a 20 question run. The range widened
  and the generator now tops up from the full pair space, so
  every level always returns 20 unique questions.
- Grade 9 EQAO mixed review exercises now live under one
  home strand, so the topic has exactly one lesson.

## Art

22 generated images in assets/art with a per image review
log in assets/art/ART_NOTES.md. Boss portraits verified by
the coordinator on contact sheets: menacing, detailed,
escalating to the Void Emperor. Garden art soft and cute.
Detective board stylish with fully blank cards.
App launcher icon: the Void Emperor portrait.

## Signing

New keystore at ~/workspace/app-ideas/keystores/
canadian-tutor-app-release.jks with its password file beside
it, wired through android/key.properties. Passwords are never
printed in reports.

## Phase 2 (2026-12-07)

- Boss rosters per age band: early 8, middle 10, junior 10
  (existing), senior 10, each with a unique generated portrait
  (46 new art files, 68 total in assets/art). Band wins and
  band correct answers are tracked per band; the ladder tiers
  from the child's band wins, pegged as before.
- Sprite catalog: 168 total (40 original core, 30 per band,
  8 core expansion), earned through 169 accomplishments (41
  original, 120 band, 8 extended milestones to 5,000 correct).
  Every legendary (22) has a unique champion portrait.
- Topic stages: every topic now requires five stages in any
  order of completion tracking: core lesson, deep dive (a
  second method text per topic), a guided 5 question run, a
  standard 10 question run passed at 8 or more correct, and
  the topic's real life scenario set. TopicScreen shows the
  checklist; a topic is complete only when all five are done.
- Real life scenarios: one scenario set per topic for all 302
  topics (1,510 scenario questions), everyday situations only,
  each set verified by its band's harness (answers recomputed,
  steps ending at the stated answer, dash scan).
- Encouragement system: companion delivered moments for
  struggle (2 wrong in a row, escalating to a real choice at
  the top level), heaters (3, 5, 8 in a row), personal bests,
  and specific milestones; 516 dash free lines across four
  band pools in three theme voices; per session caps,
  cooldowns, and a 3 session no repeat window. Sound hook is
  muted by default (no audio ships in this version).
- Parent zone: PIN gated grown up area with per child
  dashboards (topics completed, strand accuracy, practice
  days, estimated minutes labelled as an estimate, streaks,
  sprites and bosses, struggle spots, encouragement summary),
  a shareable weekly PDF report, a stored parent email field
  for future digests (nothing is sent), per child progress
  export and import with backup before overwrite, optional
  per profile locks (picture sequence or PIN, never forced),
  and web persistent storage request with a plain language
  warning when storage may not persist. The full IndexedDB
  storage migration is NOT in this version; export is the
  safety net.
- One naming fix at integration: the junior band common
  sprite formerly also called Brass Badger is now Bronze
  Badger, so the middle and junior badgers differ. The junior
  legendary Eclipse Wolf shares its name with the core epic
  Eclipse Wolf by design in the phase 2 contract; ids differ.
