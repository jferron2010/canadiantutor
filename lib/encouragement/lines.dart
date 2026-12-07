// The full encouragement line pool: the per band, per theme
// voice lines plus the milestone templates. Milestone
// templates are theme neutral (theme 'any') and always name
// the specific effort through their slots: {topic} for the
// topic, {streak} for a streak length, {boss} for a boss
// name, {strategy} for the strategy used, and {sprite} for
// a sprite name.
// All user facing text avoids dashes, per the family rule.

import '../models.dart';
import 'encouragement_types.dart';
import 'lines_early.dart';
import 'lines_junior.dart';
import 'lines_middle.dart';
import 'lines_senior.dart';

export 'lines_early.dart';
export 'lines_junior.dart';
export 'lines_middle.dart';
export 'lines_senior.dart';

EncLine _m(
  String id,
  AgeBand band,
  String subkind,
  String text,
) => EncLine(
  id: id,
  band: band,
  theme: 'any',
  kind: EncKind.milestone,
  level: 0,
  subkind: subkind,
  text: text,
);

/// Milestone templates per band. Every template names the
/// specific effort or strategy through its slots.
final List<EncLine> milestoneLines = [
  // Early band.
  _m('early_any_stage_01', AgeBand.early, 'stage',
      'You finished a whole stage of {topic} by {strategy}. That is real growing.'),
  _m('early_any_stage_02', AgeBand.early, 'stage',
      'Stage done in {topic}! You did it by {strategy}, step by step.'),
  _m('early_any_stage_03', AgeBand.early, 'stage',
      'Look at that. Another stage of {topic} is done because you kept going with {strategy}.'),
  _m('early_any_topic_01', AgeBand.early, 'topic',
      'You finished every stage of {topic}! All that work with {strategy} grew into this.'),
  _m('early_any_topic_02', AgeBand.early, 'topic',
      '{topic} is all done. You learned it, practised it, and used it in a story. Super work.'),
  _m('early_any_topic_03', AgeBand.early, 'topic',
      'Topic complete: {topic}. You earned this finish by {strategy}.'),
  _m('early_any_bosswin_01', AgeBand.early, 'bossWin',
      'You beat {boss}! Your brave answers in {topic} won that battle.'),
  _m('early_any_bosswin_02', AgeBand.early, 'bossWin',
      '{boss} is beaten. You kept answering and {strategy}, and it worked.'),
  _m('early_any_bosswin_03', AgeBand.early, 'bossWin',
      'Victory over {boss}! That win belongs to your hard work in {topic}.'),
  _m('early_any_bossloss_01', AgeBand.early, 'bossLoss',
      '{boss} won this time and that is okay. Your answers in {topic} still counted and nothing was lost.'),
  _m('early_any_bossloss_02', AgeBand.early, 'bossLoss',
      'Good try against {boss}. Every answer you gave still helped you grow.'),
  _m('early_any_bossloss_03', AgeBand.early, 'bossLoss',
      '{boss} is still standing, but you stood up to it with {strategy}. A rematch needs only five more correct answers.'),
  _m('early_any_sprite_01', AgeBand.early, 'sprite',
      'You earned {sprite}! It joined you because of your work in {topic}.'),
  _m('early_any_sprite_02', AgeBand.early, 'sprite',
      'Say hello to {sprite}. You earned this friend by {strategy}.'),
  _m('early_any_sprite_03', AgeBand.early, 'sprite',
      '{sprite} is yours now. Your streak of {streak} helped win this friend.'),

  // Middle band.
  _m('middle_any_stage_01', AgeBand.middle, 'stage',
      'Stage complete in {topic}. You got there by {strategy}, and that approach is worth remembering.'),
  _m('middle_any_stage_02', AgeBand.middle, 'stage',
      'Another stage of {topic} finished. The effort behind it was {strategy}, and it paid off.'),
  _m('middle_any_stage_03', AgeBand.middle, 'stage',
      '{topic} stage done. Streaks of {streak} along the way show this skill is settling in.'),
  _m('middle_any_topic_01', AgeBand.middle, 'topic',
      'Topic complete: {topic}. Lesson, deep dive, guided run, full run, and scenario, all finished by {strategy}.'),
  _m('middle_any_topic_02', AgeBand.middle, 'topic',
      'Every stage of {topic} is done. That is what finishing properly looks like.'),
  _m('middle_any_topic_03', AgeBand.middle, 'topic',
      'You closed out {topic}. The strategy that carried it was {strategy}. Bank that one.'),
  _m('middle_any_bosswin_01', AgeBand.middle, 'bossWin',
      '{boss} is down. Your answers from {topic} and your choice of {strategy} won that fight.'),
  _m('middle_any_bosswin_02', AgeBand.middle, 'bossWin',
      'Boss beaten: {boss}. Runs like your streak of {streak} are what make wins like this.'),
  _m('middle_any_bosswin_03', AgeBand.middle, 'bossWin',
      'You outlasted {boss}. Credit the preparation in {topic} for that one.'),
  _m('middle_any_bossloss_01', AgeBand.middle, 'bossLoss',
      '{boss} took this round. Your progress, sprites, and streaks are all untouched, and a rematch needs only five more correct answers.'),
  _m('middle_any_bossloss_02', AgeBand.middle, 'bossLoss',
      'A loss to {boss} still paid out: every correct answer in that fight counted as real practice in {topic}.'),
  _m('middle_any_bossloss_03', AgeBand.middle, 'bossLoss',
      '{boss} still stands. What you learned about its questions in {topic} is an edge for the rematch.'),
  _m('middle_any_sprite_01', AgeBand.middle, 'sprite',
      '{sprite} earned. It arrived on the strength of your work in {topic}.'),
  _m('middle_any_sprite_02', AgeBand.middle, 'sprite',
      'New sprite: {sprite}. Milestones like a streak of {streak} are how companions like this are won.'),
  _m('middle_any_sprite_03', AgeBand.middle, 'sprite',
      'You earned {sprite} by {strategy}. That is a companion won the honest way.'),

  // Junior band.
  _m('junior_any_stage_01', AgeBand.junior, 'stage',
      'Stage complete in {topic}. What finished it was {strategy}, not luck.'),
  _m('junior_any_stage_02', AgeBand.junior, 'stage',
      'Another {topic} stage closed. Streaks of {streak} inside it show the method is becoming yours.'),
  _m('junior_any_stage_03', AgeBand.junior, 'stage',
      '{topic} stage done. File the approach that worked: {strategy}.'),
  _m('junior_any_topic_01', AgeBand.junior, 'topic',
      'Topic complete: {topic}. All five stages, finished by {strategy}. That is a topic owned, not visited.'),
  _m('junior_any_topic_02', AgeBand.junior, 'topic',
      'Every stage of {topic} is done. Lesson to scenario, you closed the whole loop.'),
  _m('junior_any_topic_03', AgeBand.junior, 'topic',
      'You finished {topic} outright. The deciding factor was {strategy}. Remember it for the next hard topic.'),
  _m('junior_any_bosswin_01', AgeBand.junior, 'bossWin',
      '{boss} defeated. Your {topic} answers and your call to use {strategy} decided that fight.'),
  _m('junior_any_bosswin_02', AgeBand.junior, 'bossWin',
      'Boss win over {boss}. A streak of {streak} in the fight is the stat that tells the story.'),
  _m('junior_any_bosswin_03', AgeBand.junior, 'bossWin',
      'You beat {boss}. Preparation in {topic} showed up exactly when it was needed.'),
  _m('junior_any_bossloss_01', AgeBand.junior, 'bossLoss',
      '{boss} won this one. Nothing was taken from you, and the rematch opens after five more correct answers.'),
  _m('junior_any_bossloss_02', AgeBand.junior, 'bossLoss',
      'Loss to {boss}, with a receipt: every correct answer in that fight still banked as practice in {topic}.'),
  _m('junior_any_bossloss_03', AgeBand.junior, 'bossLoss',
      '{boss} still stands, but you now know its question patterns in {topic}. That knowledge is an asset.'),
  _m('junior_any_sprite_01', AgeBand.junior, 'sprite',
      '{sprite} earned through your work in {topic}. Companions at this level are never handed out.'),
  _m('junior_any_sprite_02', AgeBand.junior, 'sprite',
      'New companion: {sprite}. It was won by {strategy}.'),
  _m('junior_any_sprite_03', AgeBand.junior, 'sprite',
      '{sprite} joins your roster. A streak of {streak} is the kind of form that earns sprites like this.'),

  // Senior band.
  _m('senior_any_stage_01', AgeBand.senior, 'stage',
      'Stage complete in {topic}. The deciding work was {strategy}, executed properly.'),
  _m('senior_any_stage_02', AgeBand.senior, 'stage',
      'Another stage of {topic} closed, with streaks of {streak} recorded along the way.'),
  _m('senior_any_stage_03', AgeBand.senior, 'stage',
      '{topic} stage finished. Note the method that carried it: {strategy}. It will transfer.'),
  _m('senior_any_topic_01', AgeBand.senior, 'topic',
      'Topic complete: {topic}. All five stages closed by {strategy}. That is full coverage of a topic.'),
  _m('senior_any_topic_02', AgeBand.senior, 'topic',
      'Every stage of {topic} is complete. Lesson, deep dive, guided work, the full run, and the scenario. Nothing skipped.'),
  _m('senior_any_topic_03', AgeBand.senior, 'topic',
      'You closed {topic} in full. Retain the approach: {strategy}. It generalises to harder material.'),
  _m('senior_any_bosswin_01', AgeBand.senior, 'bossWin',
      '{boss} defeated. Your preparation in {topic} and the decision to use {strategy} were decisive.'),
  _m('senior_any_bosswin_02', AgeBand.senior, 'bossWin',
      'Victory over {boss}, built on a streak of {streak} under battle conditions.'),
  _m('senior_any_bosswin_03', AgeBand.senior, 'bossWin',
      'You beat {boss}. That outcome was prepared in {topic} long before the fight started.'),
  _m('senior_any_bossloss_01', AgeBand.senior, 'bossLoss',
      '{boss} prevailed this time. Your record is intact, and the rematch threshold is five correct answers.'),
  _m('senior_any_bossloss_02', AgeBand.senior, 'bossLoss',
      'A loss to {boss} that still returned value: every correct answer counted toward your standing in {topic}.'),
  _m('senior_any_bossloss_03', AgeBand.senior, 'bossLoss',
      '{boss} remains standing. You leave with its question patterns in {topic} mapped, which changes the rematch.'),
  _m('senior_any_sprite_01', AgeBand.senior, 'sprite',
      '{sprite} earned. Companions of this calibre follow sustained work in {topic}, nothing else.'),
  _m('senior_any_sprite_02', AgeBand.senior, 'sprite',
      'New companion: {sprite}, won by {strategy}.'),
  _m('senior_any_sprite_03', AgeBand.senior, 'sprite',
      '{sprite} joins the roster on the evidence of a streak of {streak}. Form like that is documented, not claimed.'),
];

/// Every encouragement line in the app, voice lines first,
/// then milestone templates.
final List<EncLine> allEncouragementLines = [
  ...earlyLines,
  ...middleLines,
  ...juniorLines,
  ...seniorLines,
  ...milestoneLines,
];

/// Lines for one band, kind, and level, in pool order.
/// Exact theme matches come first, then theme neutral lines.
List<EncLine> encPool({
  required AgeBand band,
  required EncKind kind,
  required int level,
  required String themeId,
  String subkind = '',
}) {
  bool matches(EncLine l) =>
      l.band == band &&
      l.kind == kind &&
      l.level == level &&
      (kind != EncKind.milestone || l.subkind == subkind);
  final exact = allEncouragementLines
      .where((l) => matches(l) && l.theme == themeId)
      .toList();
  final neutral = allEncouragementLines
      .where((l) => matches(l) && l.theme == 'any')
      .toList();
  return [...exact, ...neutral];
}

/// Every user facing encouragement string, rendered with
/// sample slot values, for the no dash test.
List<String> allEncouragementStrings() {
  const slots = {
    'topic': 'Adding fractions',
    'streak': '5',
    'boss': 'Void Emperor',
    'strategy': 'checking the worked steps',
    'sprite': 'Ember Phoenix',
  };
  return [for (final l in allEncouragementLines) l.render(slots)];
}
