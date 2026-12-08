// Grade 5 deepening drills, Ontario Mathematics 2020.
// Adds new question shapes to every grade 5 topic so each
// pool reaches at least 22 distinct questions with at least
// 4 distinct shapes. Answers are computed from the operands,
// never typed twice. All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

String _money(double v) => v == v.truncateToDouble()
    ? '\$${v.truncate()}'
    : '\$${v.toStringAsFixed(2)}';

MathExercise _x({
  required String id,
  required Strand strand,
  required String topic,
  required String q,
  required double v,
  String? ans,
  List<double>? deltas,
  List<String>? distractors,
  required List<String> steps,
  required String hint,
}) {
  final a = ans ?? fmtNum(v);
  final opts = distractors != null
      ? strOptions(a, distractors, id)
      : numOptions(v, deltas ?? const [1, -1, 2, -2, 10], id);
  return drill(
    id: id,
    grade: GradeLevel.five,
    strand: strand,
    topic: topic,
    question: q,
    answerValue: v,
    answerText: a,
    options: opts,
    steps: [...steps, 'So the answer is $a.'],
    hint: hint,
  );
}

List<MathExercise> get grade5MoreDrills => [
      ..._evalX(),
      ..._ineqX(),
      ..._patX(),
      ..._eqX(),
      ..._avgX(),
      ..._probX(),
      ..._barX(),
      ..._valX(),
      ..._budX(),
      ..._taxX(),
      ..._urX(),
      ..._addX(),
      ..._decAddX(),
      ..._cmpDecX(),
      ..._cmpFracX(),
      ..._cmpWholeX(),
      ..._div3X(),
      ..._divFactX(),
      ..._equivFracX(),
      ..._equivRatioX(),
      ..._fracSetX(),
      ..._fracLikeX(),
      ..._multFactX(),
      ..._mult2X(),
      ..._unitFracX(),
      ..._pctX(),
      ..._roundX(),
      ..._subX(),
      ..._decSubX(),
      ..._tenthX(),
      ..._triX(),
      ..._areaX(),
      ..._coordX(),
      ..._metricX(),
      ..._perX(),
      ..._transX(),
    ];

// Algebra: Evaluating expressions. 14 drills.
List<MathExercise> _evalX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Put the number in place of the letter first.';
  // Shape A: if form, a x plus b.
  for (final p in [(4, 5, 3), (3, 7, 6), (5, 4, 2), (6, 3, 8)]) {
    final i = 'x5eval${++n}';
    final v = (p.$1 * p.$2 + p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'If x = ${p.$2}, what is ${p.$1}x + ${p.$3}?', v: v, steps: ['Replace x with ${p.$2}: ${p.$1} × ${p.$2} + ${p.$3}.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2}, and ${p.$1 * p.$2} + ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, a x minus b.
  for (final p in [(5, 6, 4), (7, 3, 5), (4, 9, 6), (8, 2, 3)]) {
    final i = 'x5eval${++n}';
    final v = (p.$1 * p.$2 - p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'A worker packs ${p.$1} boxes with x apples in each box, then removes ${p.$3} apples. How many apples are left when x = ${p.$2}?', v: v, steps: ['The expression is ${p.$1}x $minus ${p.$3}. Replace x with ${p.$2}: ${p.$1} × ${p.$2} $minus ${p.$3}.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2}, and ${p.$1 * p.$2} $minus ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: error form.
  for (final p in [(3, 8, 5), (6, 4, 7)]) {
    final i = 'x5eval${++n}';
    final v = (p.$1 * p.$2 + p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'A student says the value of ${p.$1}x + ${p.$3} when x = ${p.$2} is ${fmtNum(v + 4)}. What is the correct value?', v: v, steps: ['Replace x with ${p.$2}: ${p.$1} × ${p.$2} + ${p.$3}.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2}, and ${p.$1 * p.$2} + ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: difference of two values.
  for (final p in [(2, 5, 9, 3), (3, 4, 7, 6)]) {
    final i = 'x5eval${++n}';
    final v = ((p.$1 * p.$3 + p.$4) - (p.$1 * p.$2 + p.$4)).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'How much greater is the value of ${p.$1}x + ${p.$4} when x = ${p.$3} than when x = ${p.$2}?', v: v, steps: ['When x = ${p.$3} the value is ${p.$1} × ${p.$3} + ${p.$4} = ${p.$1 * p.$3 + p.$4}. When x = ${p.$2} the value is ${p.$1} × ${p.$2} + ${p.$4} = ${p.$1 * p.$2 + p.$4}.', '${p.$1 * p.$3 + p.$4} $minus ${p.$1 * p.$2 + p.$4} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape E: inverse form, find x from a value.
  for (final p in [(4, 28), (5, 45)]) {
    final i = 'x5eval${++n}';
    final v = (p.$2 ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'The value of ${p.$1}x is ${p.$2}. What is the value of x?', v: v, steps: ['${p.$1}x = ${p.$2} means ${p.$1} times x is ${p.$2}.', '${p.$2} ÷ ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Algebra: Inequalities. 14 drills. Every stored answer truly
// makes its statement true, and each question asks for one
// unique whole number.
List<MathExercise> _ineqX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Try the number in the inequality.';
  // Shape A: greatest whole number that works, x plus a less than b.
  for (final p in [(3, 10), (6, 15), (4, 11), (9, 20)]) {
    final i = 'x5ineq${++n}';
    final v = (p.$2 - p.$1 - 1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the greatest whole number that makes x + ${p.$1} < ${p.$2} true?', v: v, steps: ['x + ${p.$1} must stay below ${p.$2}, so x must stay below ${p.$2 - p.$1}.', 'The greatest whole number below ${p.$2 - p.$1} is ${fmtNum(v)}, and ${fmtNum(v)} + ${p.$1} = ${fmtNum(v + p.$1)} which is less than ${p.$2}.'], hint: hint));
  }
  // Shape B: smallest whole number that works, x minus a greater than b.
  for (final p in [(2, 5), (4, 7), (5, 3), (3, 9)]) {
    final i = 'x5ineq${++n}';
    final v = (p.$2 + p.$1 + 1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the smallest whole number that makes x $minus ${p.$1} > ${p.$2} true?', v: v, steps: ['x $minus ${p.$1} must pass ${p.$2}, so x must pass ${p.$2 + p.$1}.', 'The smallest whole number past ${p.$2 + p.$1} is ${fmtNum(v)}, and ${fmtNum(v)} $minus ${p.$1} = ${fmtNum(v - p.$1)} which is greater than ${p.$2}.'], hint: hint));
  }
  // Shape C: greatest whole number that works, a x less than b.
  for (final p in [(3, 20), (4, 30), (5, 42)]) {
    final i = 'x5ineq${++n}';
    final v = ((p.$2 - 1) ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the greatest whole number that makes ${p.$1}x < ${p.$2} true?', v: v, steps: ['Try ${fmtNum(v)}: ${p.$1} × ${fmtNum(v)} = ${fmtNum(v * p.$1)}, which is less than ${p.$2}.', 'Try ${fmtNum(v + 1)}: ${p.$1} × ${fmtNum(v + 1)} = ${fmtNum((v + 1) * p.$1)}, which is not less than ${p.$2}.'], hint: hint));
  }
  // Shape D: smallest whole number that works, a x greater than b.
  for (final p in [(3, 14), (2, 15), (4, 22)]) {
    final i = 'x5ineq${++n}';
    final v = (p.$2 ~/ p.$1 + 1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the smallest whole number that makes ${p.$1}x > ${p.$2} true?', v: v, steps: ['Try ${fmtNum(v)}: ${p.$1} × ${fmtNum(v)} = ${fmtNum(v * p.$1)}, which is greater than ${p.$2}.', 'Try ${fmtNum(v - 1)}: ${p.$1} × ${fmtNum(v - 1)} = ${fmtNum((v - 1) * p.$1)}, which is not greater than ${p.$2}.'], hint: hint));
  }
  return out;
}

// Algebra: Number patterns. 14 drills.
List<MathExercise> _patX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Find the rule first.';
  // Shape A: missing middle term, adding.
  for (final p in [(7, 4, 3), (12, 5, 4), (20, 6, 3)]) {
    final i = 'x5pat${++n}';
    final start = p.$1, step = p.$2, pos = p.$3;
    final v = (start + step * (pos - 1)).toDouble();
    final seq = [for (var k = 0; k < 5; k++) k == pos - 1 ? '?' : '${start + step * k}'].join(', ');
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Number patterns', q: 'What number is missing in this pattern? $seq', v: v, steps: ['Each number goes up by $step.', 'Count on from $start by ${step}s to fill the gap: the missing number is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: missing middle term, subtracting.
  for (final p in [(60, 7, 4), (95, 8, 3), (44, 5, 5)]) {
    final i = 'x5pat${++n}';
    final start = p.$1, step = p.$2, pos = p.$3;
    final v = (start - step * (pos - 1)).toDouble();
    final seq = [for (var k = 0; k < 5; k++) k == pos - 1 ? '?' : '${start - step * k}'].join(', ');
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Number patterns', q: 'Which number belongs in the gap in this pattern? $seq', v: v, steps: ['Each number goes down by $step.', 'Count back from $start by ${step}s to fill the gap: the missing number is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: term far ahead.
  for (final p in [(3, 6, 6), (5, 4, 7), (10, 3, 8), (2, 9, 5)]) {
    final i = 'x5pat${++n}';
    final v = (p.$1 + p.$2 * (p.$3 - 1)).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Number patterns', q: 'A pattern starts at ${p.$1} and adds ${p.$2} each time. What is the ${ordinal(p.$3)} number in the pattern?', v: v, steps: ['Start at ${p.$1} and add ${p.$2} a total of ${p.$3 - 1} times.', '${p.$1} + ${p.$2} × ${p.$3 - 1} = ${p.$1} + ${p.$2 * (p.$3 - 1)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: story form, doubling.
  for (final p in [(3, 5), (6, 4)]) {
    final i = 'x5pat${++n}';
    var v = p.$1.toDouble();
    for (var k = 1; k < p.$2; k++) { v *= 2; }
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Number patterns', q: 'A plant has ${p.$1} leaves. The number of leaves doubles each week. How many leaves does it have in week ${p.$2}?', v: v, steps: ['Week 1 has ${p.$1} leaves, and each week doubles the count.', 'Doubling ${p.$2 - 1} times gives ${fmtNum(v)} leaves.'], hint: hint));
  }
  // Shape E: error form, adding.
  for (final p in [(14, 7, 4), (9, 8, 5)]) {
    final i = 'x5pat${++n}';
    final v = (p.$1 + p.$2 * p.$3).toDouble();
    final seq = [for (var k = 0; k < p.$3; k++) '${p.$1 + p.$2 * k}'].join(', ');
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Number patterns', q: 'A student says the number after $seq is ${fmtNum(v + p.$2 + 1)}. What number really comes after $seq?', v: v, steps: ['Each number goes up by ${p.$2}.', 'The last number shown is ${p.$1 + p.$2 * (p.$3 - 1)}, and ${p.$1 + p.$2 * (p.$3 - 1)} + ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Algebra: One step equations. 14 drills.
List<MathExercise> _eqX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Do the opposite operation to both sides.';
  // Shape A: multiplication equations.
  for (final p in [(3, 21), (4, 32), (6, 42), (7, 56)]) {
    final i = 'x5eq${++n}';
    final v = (p.$2 ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'One step equations', q: 'Solve for x. ${p.$1}x = ${p.$2}', v: v, steps: ['Divide both sides by ${p.$1}.', 'x = ${p.$2} ÷ ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: division equations.
  for (final p in [(4, 9), (5, 7), (3, 11)]) {
    final i = 'x5eq${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'One step equations', q: 'Solve for x. x ÷ ${p.$1} = ${p.$2}', v: v, steps: ['Multiply both sides by ${p.$1}.', 'x = ${p.$2} × ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form.
  for (final p in [('A ribbon is cut into pieces. One piece plus 14 cm makes 39 cm. How long is the piece in centimetres?', 39, 14), ('A tank holds some water. After 18 litres are poured out, 27 litres remain. How many litres were in the tank at first?', 27, 18), ('A class has some students. When 9 more join, the class has 31 students. How many students were there at first?', 31, 9), ('A baker sells some muffins. After selling 16, there are 24 left. How many muffins were there at first?', 24, 16)]) {
    final i = 'x5eq${++n}';
    final v = p.$1.startsWith('A tank') || p.$1.startsWith('A baker') ? (p.$2 + p.$3).toDouble() : (p.$2 - p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'One step equations', q: p.$1, v: v, steps: ['Write the story as an equation with one unknown amount.', 'Undo the change: the starting amount works out to ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: check form, which value solves it.
  for (final p in [(11, 26), (17, 40)]) {
    final i = 'x5eq${++n}';
    final v = (p.$2 - p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'One step equations', q: 'What value of x makes x + ${p.$1} = ${p.$2} correct?', v: v, steps: ['Subtract ${p.$1} from both sides.', 'x = ${p.$2} $minus ${p.$1} = ${fmtNum(v)}, and ${fmtNum(v)} + ${p.$1} = ${p.$2}.'], hint: hint));
  }
  // Shape E: error form.
  for (final p in [(8, 19)]) {
    final i = 'x5eq${++n}';
    final v = (p.$2 - p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'One step equations', q: 'A student solved x + ${p.$1} = ${p.$2} and wrote x = ${fmtNum(v + 3)}. What is the correct value of x?', v: v, steps: ['Subtract ${p.$1} from both sides.', 'x = ${p.$2} $minus ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Data: Mean, median, and mode. 14 drills.
List<MathExercise> _avgX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Mean is the average. Median is the middle. Mode is the most common.';
  // Shape A: missing number from a mean.
  for (final p in [([6, 8, 10], 9), ([4, 7, 9, 12], 8), ([5, 5, 8], 7), ([10, 14, 16, 20], 17)]) {
    final i = 'x5avg${++n}';
    final known = p.$1.fold<int>(0, (a, b) => a + b);
    final count = p.$1.length + 1;
    final v = (p.$2 * count - known).toDouble();
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean, median, and mode', q: 'The mean of ${p.$1.join(', ')}, and one more number is ${p.$2}. What is the missing number?', v: v, steps: ['The total of all $count numbers must be ${p.$2} × $count = ${p.$2 * count}.', 'The known numbers add to $known, and ${p.$2 * count} $minus $known = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: range.
  for (final p in [([3, 9, 5, 12, 7], 0), ([15, 22, 18, 30, 25], 0), ([4, 4, 9, 9, 14], 0)]) {
    final i = 'x5avg${++n}';
    final lo = p.$1.reduce((a, b) => a < b ? a : b);
    final hi = p.$1.reduce((a, b) => a > b ? a : b);
    final v = (hi - lo).toDouble();
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean, median, and mode', q: 'What is the range of ${p.$1.join(', ')}?', v: v, steps: ['The largest value is $hi and the smallest is $lo.', '$hi $minus $lo = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: median of an unsorted list.
  for (final p in [[9, 2, 7, 4, 12], [15, 6, 11, 3, 8], [20, 5, 13, 9, 17]]) {
    final i = 'x5avg${++n}';
    final sorted = [...p]..sort();
    final v = sorted[sorted.length ~/ 2].toDouble();
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean, median, and mode', q: 'What is the median of ${p.join(', ')}?', v: v, steps: ['Put the numbers in order: ${sorted.join(', ')}.', 'The middle number is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: mean of a story data set.
  for (final p in [('A team scored 8, 12, 10, and 14 goals in four games. What is the mean number of goals per game?', [8, 12, 10, 14]), ('A class read for 20, 30, 25, and 25 minutes on four days. What is the mean number of minutes per day?', [20, 30, 25, 25])]) {
    final i = 'x5avg${++n}';
    final sum = p.$2.fold<int>(0, (a, b) => a + b);
    final v = sum / p.$2.length;
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean, median, and mode', q: p.$1, v: v, steps: ['Add the values: ${p.$2.join(' + ')} = $sum.', 'Divide by ${p.$2.length}: $sum ÷ ${p.$2.length} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape E: mode of a story data set.
  for (final p in [('The shoe sizes in a group are 3, 4, 4, 5, 4, and 6. What is the mode shoe size?', [3, 4, 4, 5, 4, 6]), ('The numbers of pets owned are 1, 2, 2, 0, 2, and 3. What is the mode?', [1, 2, 2, 0, 2, 3])]) {
    final i = 'x5avg${++n}';
    final counts = <int, int>{};
    for (final x in p.$2) { counts[x] = (counts[x] ?? 0) + 1; }
    var best = p.$2.first;
    for (final e in counts.entries) { if (e.value > counts[best]!) best = e.key; }
    final v = best.toDouble();
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean, median, and mode', q: p.$1, v: v, steps: ['Count how often each value appears.', '${fmtNum(v)} appears ${counts[best]} times, more than any other value.'], hint: hint));
  }
  return out;
}

// Data: Probability. 14 drills, multiple choice fractions.
List<MathExercise> _probX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Count the ways it can happen, then count all outcomes.';
  // Shape A: not happening.
  for (final p in [(3, 5, 'red', 'blue'), (2, 6, 'green', 'red'), (4, 6, 'black', 'white')]) {
    final i = 'x5prob${++n}';
    final total = p.$1 + p.$2;
    final ans = fracStr(p.$2, total);
    out.add(_x(id: i, strand: Strand.data, topic: 'Probability', q: 'A bag has ${p.$1} ${p.$3} counters and ${p.$2} ${p.$4} counters. What is the probability of not picking a ${p.$3} counter?', v: p.$2 / total, ans: ans, distractors: [fracStr(p.$1, total), fracStr(1, total), fracStr(p.$2, p.$1 + p.$2 + 2)], steps: ['Not picking ${p.$3} means picking one of the ${p.$2} ${p.$4} counters.', 'There are ${p.$2} of them out of $total counters in all, so the probability is ${fracStr(p.$2, total)} which is $ans.'], hint: hint));
  }
  // Shape B: certain or impossible as a fraction.
  for (final p in [('A jar has only blue pens. What is the probability of picking a blue pen?', 1, 1), ('A jar has only blue pens. What is the probability of picking a red pen?', 0, 1)]) {
    final i = 'x5prob${++n}';
    final ans = fracStr(p.$2, p.$3);
    out.add(_x(id: i, strand: Strand.data, topic: 'Probability', q: p.$1, v: p.$2 / p.$3, ans: ans, distractors: ['1/2', '1/4', '3/4'], steps: [p.$2 == 1 ? 'Every pen in the jar is blue, so it always happens.' : 'There are no red pens in the jar, so it never happens.', 'The probability is $ans.'], hint: hint));
  }
  // Shape C: spinner with repeated colours.
  for (final p in [(8, 3, 'green'), (10, 4, 'red'), (12, 5, 'blue')]) {
    final i = 'x5prob${++n}';
    final ans = fracStr(p.$2, p.$1);
    out.add(_x(id: i, strand: Strand.data, topic: 'Probability', q: 'A spinner has ${p.$1} equal parts and ${p.$2} of them are ${p.$3}. What is the probability of landing on ${p.$3}?', v: p.$2 / p.$1, ans: ans, distractors: [fracStr(p.$1 - p.$2, p.$1), fracStr(1, p.$1), fracStr(p.$2, p.$1 + 2)], steps: ['There are ${p.$2} ${p.$3} parts out of ${p.$1} parts in all.', 'The probability is ${p.$2}/${p.$1}, which in lowest terms is $ans.'], hint: hint));
  }
  // Shape D: cards in a set.
  for (final p in [(20, 5, 'star'), (16, 6, 'moon'), (15, 3, 'sun')]) {
    final i = 'x5prob${++n}';
    final ans = fracStr(p.$2, p.$1);
    out.add(_x(id: i, strand: Strand.data, topic: 'Probability', q: 'A set has ${p.$1} cards and ${p.$2} of them show a ${p.$3}. One card is picked without looking. What is the probability it shows a ${p.$3}?', v: p.$2 / p.$1, ans: ans, distractors: [fracStr(p.$1 - p.$2, p.$1), fracStr(1, p.$1), fracStr(p.$2 + 1, p.$1)], steps: ['There are ${p.$2} ${p.$3} cards out of ${p.$1} cards in all.', 'The probability is ${p.$2}/${p.$1}, which in lowest terms is $ans.'], hint: hint));
  }
  // Shape E: die forms.
  for (final p in [('A die is rolled. What is the probability of rolling a number greater than 4?', 2, 6), ('A die is rolled. What is the probability of rolling a 1 or a 6?', 2, 6), ('A die is rolled. What is the probability of rolling an odd number?', 3, 6)]) {
    final i = 'x5prob${++n}';
    final ans = fracStr(p.$2, p.$3);
    out.add(_x(id: i, strand: Strand.data, topic: 'Probability', q: p.$1, v: p.$2 / p.$3, ans: ans, distractors: ['1/6', '2/3', '5/6'], steps: ['Count the faces that work: there are ${p.$2} of them.', 'That is ${p.$2} outcomes out of ${p.$3} in all, which in lowest terms is $ans.'], hint: hint));
  }
  return out;
}

// Data: Reading a bar graph. 18 drills, all new graph worlds.
List<MathExercise> _barX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Read the value from the graph first.';
  // World 1: pets. Values computed from the tuple.
  const w1 = ('A bar graph shows pets in a shelter. Cats number 14, dogs number 9, rabbits number 6, and birds number 11.', 14, 9, 6, 11);
  for (final p in [('How many cats are in the shelter?', w1.$2), ('How many dogs and rabbits are there in all?', w1.$3 + w1.$4), ('How many more birds are there than rabbits?', w1.$5 - w1.$4), ('How many pets are in the shelter in all?', w1.$2 + w1.$3 + w1.$4 + w1.$5)]) {
    final i = 'x5bar${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Reading a bar graph', q: '${w1.$1} ${p.$1}', v: p.$2.toDouble(), deltas: const [1, -1, 2, -2, 5], steps: ['Read each bar value from the graph: cats ${w1.$2}, dogs ${w1.$3}, rabbits ${w1.$4}, birds ${w1.$5}.', 'Use those values to work out the amount asked for: ${p.$2}.'], hint: hint));
  }
  // World 2: goals.
  const w2 = ('A bar graph shows goals scored in a season. Team A scored 7, Team B scored 13, Team C scored 10, and Team D scored 4.', 7, 13, 10, 4);
  for (final p in [('How many goals did Team B score?', w2.$3), ('How many more goals did Team C score than Team A?', w2.$4 - w2.$2), ('How many goals did Team A and Team D score together?', w2.$2 + w2.$5), ('How many goals were scored in all?', w2.$2 + w2.$3 + w2.$4 + w2.$5)]) {
    final i = 'x5bar${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Reading a bar graph', q: '${w2.$1} ${p.$1}', v: p.$2.toDouble(), deltas: const [1, -1, 2, -2, 5], steps: ['Read each bar value from the graph: Team A ${w2.$2}, Team B ${w2.$3}, Team C ${w2.$4}, Team D ${w2.$5}.', 'Use those values to work out the amount asked for: ${p.$2}.'], hint: hint));
  }
  // World 3: fruit sold.
  const w3 = ('A bar graph shows fruit sold in a day. Apples sold 18, bananas sold 12, oranges sold 15, and pears sold 9.', 18, 12, 15, 9);
  for (final p in [('How many oranges were sold?', w3.$4), ('How many more apples were sold than pears?', w3.$2 - w3.$5), ('How many bananas and oranges were sold in all?', w3.$3 + w3.$4), ('How many pieces of fruit were sold in all?', w3.$2 + w3.$3 + w3.$4 + w3.$5)]) {
    final i = 'x5bar${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Reading a bar graph', q: '${w3.$1} ${p.$1}', v: p.$2.toDouble(), deltas: const [1, -1, 2, -2, 5], steps: ['Read each bar value from the graph: apples ${w3.$2}, bananas ${w3.$3}, oranges ${w3.$4}, pears ${w3.$5}.', 'Use those values to work out the amount asked for: ${p.$2}.'], hint: hint));
  }
  // World 4: votes.
  const w4 = ('A bar graph shows votes for a class trip. The zoo got 16 votes, the museum got 8 votes, the park got 12 votes, and the beach got 20 votes.', 16, 8, 12, 20);
  for (final p in [('How many votes did the beach get?', w4.$5), ('How many more votes did the zoo get than the museum?', w4.$2 - w4.$3), ('How many votes did the museum and the park get together?', w4.$3 + w4.$4)]) {
    final i = 'x5bar${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Reading a bar graph', q: '${w4.$1} ${p.$1}', v: p.$2.toDouble(), deltas: const [1, -1, 2, -2, 5], steps: ['Read each bar value from the graph: zoo ${w4.$2}, museum ${w4.$3}, park ${w4.$4}, beach ${w4.$5}.', 'Use those values to work out the amount asked for: ${p.$2}.'], hint: hint));
  }
  // World 5: laps, with comparison and total forms.
  const w5 = ('A bar graph shows laps swum in a week. Kim swam 5 laps, Lou swam 11 laps, Pam swam 8 laps, and Zoe swam 14 laps.', 5, 11, 8, 14);
  for (final p in [('How many laps did Zoe swim?', w5.$5), ('How many more laps did Lou swim than Kim?', w5.$3 - w5.$2), ('How many laps were swum in all?', w5.$2 + w5.$3 + w5.$4 + w5.$5)]) {
    final i = 'x5bar${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Reading a bar graph', q: '${w5.$1} ${p.$1}', v: p.$2.toDouble(), deltas: const [1, -1, 2, -2, 5], steps: ['Read each bar value from the graph first.', 'Use those values to work out the amount asked for: ${p.$2}.'], hint: hint));
  }
  return out;
}

// Financial: Best value. 14 drills, money answers.
List<MathExercise> _valX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Divide the price by how many you get.';
  // Shape A: total cost from a unit price.
  for (final p in [(6, 2.0, 'markers'), (5, 3.0, 'notebooks'), (8, 1.5, 'bars'), (4, 4.0, 'muffins')]) {
    final i = 'x5val${++n}';
    final v = p.$1 * p.$2;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Best value', q: 'One item costs ${_money(p.$2)}. How much do ${p.$1} ${p.$3} cost?', v: v, ans: ans, distractors: [_money(v + 2), _money(v - 1), _money(v + 5)], steps: ['Multiply the cost of one by how many are bought.', '${p.$1} × ${_money(p.$2)} = $ans.'], hint: hint));
  }
  // Shape B: which pack, answer is the unit rate of the better pack.
  for (final p in [(4, 12.0, 6, 15.0, 'pens'), (3, 12.0, 5, 15.0, 'cups'), (2, 9.0, 4, 14.0, 'rolls')]) {
    final i = 'x5val${++n}';
    final ra = p.$2 / p.$1, rb = p.$4 / p.$3;
    final v = ra < rb ? ra : rb;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Best value', q: 'Pack A has ${p.$1} ${p.$5} for ${_money(p.$2)}. Pack B has ${p.$3} ${p.$5} for ${_money(p.$4)}. What is the cost of one in the better pack?', v: v, ans: ans, distractors: [_money(ra > rb ? ra : rb), _money(v + 2), _money(v + 0.25)], steps: ['Pack A: ${_money(p.$2)} ÷ ${p.$1} = ${_money(ra)} each. Pack B: ${_money(p.$4)} ÷ ${p.$3} = ${_money(rb)} each.', 'The lower cost for one is $ans.'], hint: hint));
  }
  // Shape C: how many can be bought.
  for (final p in [(20.0, 4.0, 'toy cars'), (30.0, 5.0, 'books'), (18.0, 3.0, 'plants'), (24.0, 6.0, 'hats')]) {
    final i = 'x5val${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.financial, topic: 'Best value', q: 'Each item costs ${_money(p.$2)}. How many ${p.$3} can be bought for ${_money(p.$1)}?', v: v, steps: ['Divide the money by the cost of one.', '${_money(p.$1)} ÷ ${_money(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: story unit cost with new items.
  for (final p in [(7.0, 2, 'kg of grapes'), (11.0, 5, 'litres of milk'), (9.0, 4, 'kg of rice')]) {
    final i = 'x5val${++n}';
    final v = p.$1 / p.$2;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Best value', q: 'A shop sells ${p.$2} ${p.$3} for ${_money(p.$1)}. What is the cost of one unit?', v: v, ans: ans, distractors: [_money(v + 0.5), _money(v + 1), _money(v + 2)], steps: ['Divide the total cost by the number of units.', '${_money(p.$1)} ÷ ${p.$2} = $ans.'], hint: hint));
  }
  return out;
}

// Financial: Budgets. 14 drills, money answers.
List<MathExercise> _budX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Work out what was spent first.';
  // Shape A: money needed still.
  for (final p in [(85.0, 47.0, 'a bike'), (64.0, 29.0, 'a scooter'), (120.0, 73.0, 'a tent'), (56.0, 38.0, 'a backpack')]) {
    final i = 'x5bud${++n}';
    final v = p.$1 - p.$2;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Budgets', q: 'A goal costs ${_money(p.$1)}. So far ${_money(p.$2)} has been saved. How much more money is needed to buy ${p.$3}?', v: v, ans: ans, distractors: [_money(v + 5), _money(v - 4), _money(v + 10)], steps: ['Subtract what has been saved from the goal cost.', '${_money(p.$1)} $minus ${_money(p.$2)} = $ans.'], hint: hint));
  }
  // Shape B: total spent.
  for (final p in [(13.0, 7.0, 9.0), (21.0, 5.0, 12.0), (8.0, 16.0, 6.0)]) {
    final i = 'x5bud${++n}';
    final v = p.$1 + p.$2 + p.$3;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Budgets', q: 'A shopper buys items for ${_money(p.$1)}, ${_money(p.$2)}, and ${_money(p.$3)}. How much was spent in all?', v: v, ans: ans, distractors: [_money(v + 3), _money(v - 2), _money(v + 8)], steps: ['Add the three costs.', '${_money(p.$1)} + ${_money(p.$2)} + ${_money(p.$3)} = $ans.'], hint: hint));
  }
  // Shape C: weekly saving goal.
  for (final p in [(9.0, 7, 'saving'), (14.0, 5, 'saving'), (11.0, 6, 'saving')]) {
    final i = 'x5bud${++n}';
    final v = p.$1 * p.$2;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Budgets', q: 'A saver puts away ${_money(p.$1)} each week for ${p.$2} weeks. How much is saved in all?', v: v, ans: ans, distractors: [_money(v + 7), _money(v - 5), _money(v + 12)], steps: ['Multiply the weekly amount by the number of weeks.', '${_money(p.$1)} × ${p.$2} = $ans.'], hint: hint));
  }
  // Shape D: change from a bill, new amounts.
  for (final p in [(50.0, 32.0, 'a game'), (100.0, 58.0, 'a jacket'), (20.0, 13.0, 'lunch'), (75.0, 41.0, 'shoes')]) {
    final i = 'x5bud${++n}';
    final ans = _money(p.$1 - p.$2);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Budgets', q: 'A buyer pays for ${p.$3} costing ${_money(p.$2)} with ${_money(p.$1)}. How much change should the buyer get?', v: p.$1 - p.$2, ans: ans, distractors: [_money(p.$1 - p.$2 + 4), _money(p.$1 - p.$2 - 3), _money(p.$1 - p.$2 + 9)], steps: ['Subtract the cost from the amount paid.', '${_money(p.$1)} $minus ${_money(p.$2)} = $ans.'], hint: hint));
  }
  return out;
}

// Financial: Cost with tax. 14 drills, 13 percent tax.
List<MathExercise> _taxX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Find the tax first, then add it.';
  // Shape A: change after paying the total with tax.
  for (final p in [40.0, 80.0, 10.0]) {
    final i = 'x5tax${++n}';
    final tax = p * 0.13;
    final total = p + tax;
    final paid = (total / 10).ceil() * 10.0;
    final v = paid - total;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Cost with tax', q: 'An item costs ${_money(p)} plus 13% tax. It is paid for with ${_money(paid)}. How much change is given?', v: v, ans: ans, distractors: [_money(v + 1), _money(v + 2), _money(paid - p)], steps: ['The tax is 13% of ${_money(p)}, which is ${_money(tax)}, so the total is ${_money(total)}.', '${_money(paid)} $minus ${_money(total)} = $ans.'], hint: hint));
  }
  // Shape B: tax on two items.
  for (final p in [(30.0, 20.0), (45.0, 55.0), (15.0, 25.0)]) {
    final i = 'x5tax${++n}';
    final base = p.$1 + p.$2;
    final v = base * 0.13;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Cost with tax', q: 'Two items cost ${_money(p.$1)} and ${_money(p.$2)}. Tax is 13% on the total. How much is the tax?', v: v, ans: ans, distractors: [_money(v + 2), _money(v - 1), _money(base * 0.1)], steps: ['Add the costs first: ${_money(p.$1)} + ${_money(p.$2)} = ${_money(base)}.', '13% of ${_money(base)} is ${_money(base)} × 0.13 = $ans.'], hint: hint));
  }
  // Shape C: total for several copies with tax.
  for (final p in [(12.0, 3), (9.0, 4), (15.0, 2)]) {
    final i = 'x5tax${++n}';
    final base = p.$1 * p.$2;
    final v = base * 1.13;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Cost with tax', q: 'Each ticket costs ${_money(p.$1)} plus 13% tax. What is the total cost of ${p.$2} tickets?', v: v, ans: ans, distractors: [_money(base), _money(v + 3), _money(v - 2)], steps: ['${p.$2} tickets cost ${p.$2} × ${_money(p.$1)} = ${_money(base)} before tax.', 'Add 13% tax: ${_money(base)} × 1.13 = $ans.'], hint: hint));
  }
  // Shape D: price before tax from the tax amount.
  for (final p in [6.5, 3.9, 10.4, 2.6, 7.8]) {
    final i = 'x5tax${++n}';
    final v = p / 0.13;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Cost with tax', q: 'The 13% tax on an item is ${_money(p)}. What was the price of the item before tax?', v: v, ans: ans, distractors: [_money(v + 10), _money(v - 5), _money(v * 2)], steps: ['The tax is 13% of the price, so divide the tax by 0.13.', '${_money(p)} ÷ 0.13 = $ans.'], hint: hint));
  }
  return out;
}

// Financial: Unit rates. 14 drills, money answers.
List<MathExercise> _urX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Work out the price of one first.';
  // Shape A: single rate only.
  for (final p in [(24.0, 8, 'crayons'), (45.0, 9, 'apples'), (17.5, 5, 'litres of gas'), (13.0, 4, 'kg of flour')]) {
    final i = 'x5ur${++n}';
    final v = p.$1 / p.$2;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Unit rates', q: '${p.$2} ${p.$3} cost ${_money(p.$1)} in all. What is the unit rate?', v: v, ans: ans, distractors: [_money(v + 1), _money(v + 0.5), _money(v + 2)], steps: ['Divide the total cost by the amount.', '${_money(p.$1)} ÷ ${p.$2} = $ans.'], hint: hint));
  }
  // Shape B: total from a unit rate.
  for (final p in [(2.5, 7, 'notebooks'), (1.25, 8, 'bars'), (3.4, 6, 'kg of cheese')]) {
    final i = 'x5ur${++n}';
    final v = p.$1 * p.$2;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Unit rates', q: 'The unit rate is ${_money(p.$1)} for each one. What is the cost of ${p.$2} ${p.$3}?', v: v, ans: ans, distractors: [_money(v + 2), _money(v - 1.5), _money(v + 5)], steps: ['Multiply the unit rate by the amount.', '${_money(p.$1)} × ${p.$2} = $ans.'], hint: hint));
  }
  // Shape C: amount from a total and a unit rate.
  for (final p in [(36.0, 4.0, 'shirts'), (27.0, 3.0, 'plants'), (52.0, 6.5, 'kg of potatoes')]) {
    final i = 'x5ur${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.financial, topic: 'Unit rates', q: 'A total of ${_money(p.$1)} is spent on ${p.$3} at ${_money(p.$2)} each. How many units were bought?', v: v, steps: ['Divide the total by the unit rate.', '${_money(p.$1)} ÷ ${_money(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: better buy where Pack A wins.
  for (final p in [(5, 10.0, 4, 9.0, 'juice boxes'), (8, 12.0, 6, 10.5, 'muffins'), (10, 15.0, 8, 13.6, 'cans'), (3, 6.0, 2, 4.6, 'bags')]) {
    final i = 'x5ur${++n}';
    final ra = p.$2 / p.$1, rb = p.$4 / p.$3;
    final v = ra < rb ? ra : rb;
    final ans = _money(v);
    out.add(_x(id: i, strand: Strand.financial, topic: 'Unit rates', q: 'Store A sells ${p.$1} ${p.$5} for ${_money(p.$2)}. Store B sells ${p.$3} ${p.$5} for ${_money(p.$4)}. What is the unit rate at the store with the better buy?', v: v, ans: ans, distractors: [_money(ra > rb ? ra : rb), _money(v + 1), _money(v + 0.75)], steps: ['Store A: ${_money(p.$2)} ÷ ${p.$1} = ${_money(ra)} each. Store B: ${_money(p.$4)} ÷ ${p.$3} = ${_money(rb)} each.', 'The lower unit rate is $ans.'], hint: hint));
  }
  return out;
}

// Number: Adding 4 digit numbers. 14 drills.
List<MathExercise> _addX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Add column by column from right to left.';
  const deltas = [10.0, -10.0, 100.0, -100.0, 1.0];
  // Shape A: missing addend.
  for (final p in [(2345, 1678), (5123, 2894), (3789, 2456), (6042, 1875)]) {
    final i = 'x5add${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding 4 digit numbers', q: 'Find the missing number: ${p.$1} + ____ = ${p.$1 + p.$2}.', v: p.$2.toDouble(), deltas: deltas, steps: ['Subtract the known part from the total.', '${p.$1 + p.$2} $minus ${p.$1} = ${p.$2}.'], hint: hint));
  }
  // Shape B: story sum.
  for (final p in [(4268, 3157), (5894, 2763), (6935, 1849)]) {
    final i = 'x5add${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding 4 digit numbers', q: 'A school collected ${p.$1} cans in spring and ${p.$2} cans in fall. How many cans did the school collect in all?', v: (p.$1 + p.$2).toDouble(), deltas: deltas, steps: addSteps(p.$1, p.$2), hint: hint));
  }
  // Shape C: error form.
  for (final p in [(3579, 4682), (7246, 1538), (2895, 5937)]) {
    final i = 'x5add${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding 4 digit numbers', q: 'A student wrote ${p.$1} + ${p.$2} = ${p.$1 + p.$2 + 100}. What is the correct sum?', v: (p.$1 + p.$2).toDouble(), deltas: deltas, steps: addSteps(p.$1, p.$2), hint: hint));
  }
  // Shape D: sum wording.
  for (final p in [(8146, 1293), (4672, 3519), (9264, 687), (5438, 2965)]) {
    final i = 'x5add${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding 4 digit numbers', q: 'What is the sum of ${p.$1} and ${p.$2}?', v: (p.$1 + p.$2).toDouble(), deltas: deltas, steps: addSteps(p.$1, p.$2), hint: hint));
  }
  return out;
}

// Number: Adding decimals. 14 drills.
List<MathExercise> _decAddX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Line the decimal points up first.';
  const deltas = [0.1, -0.1, 1.0, -1.0, 0.5];
  // Shape A: missing addend.
  for (final p in [(3.45, 2.3), (6.2, 1.85), (4.75, 3.6), (8.15, 2.45)]) {
    final i = 'x5decadd${++n}';
    final v = p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding decimals', q: 'Find the missing number: ${fmtNum(p.$1)} + ____ = ${fmtNum(p.$1 + p.$2)}.', v: v, deltas: deltas, steps: ['Subtract the known part from the total.', '${fmtNum(p.$1 + p.$2)} $minus ${fmtNum(p.$1)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story sum.
  for (final p in [(12.35, 4.6), (7.8, 5.25), (9.45, 6.3)]) {
    final i = 'x5decadd${++n}';
    final v = p.$1 + p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding decimals', q: 'A rope is ${fmtNum(p.$1)} metres long. Another rope is ${fmtNum(p.$2)} metres long. How long are the two ropes together in metres?', v: v, deltas: deltas, steps: ['Line the decimal points up and add.', '${fmtNum(p.$1)} + ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: error form.
  for (final p in [(5.65, 3.48), (11.27, 4.9), (6.54, 2.86)]) {
    final i = 'x5decadd${++n}';
    final v = p.$1 + p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding decimals', q: 'A student wrote ${fmtNum(p.$1)} + ${fmtNum(p.$2)} = ${fmtNum(v + 1)}. What is the correct sum?', v: v, deltas: deltas, steps: ['Line the decimal points up and add.', '${fmtNum(p.$1)} + ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: three numbers.
  for (final p in [(2.5, 1.75, 3.2), (4.6, 2.35, 1.5), (7.25, 0.9, 2.6), (3.4, 5.15, 0.75)]) {
    final i = 'x5decadd${++n}';
    final v = p.$1 + p.$2 + p.$3;
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding decimals', q: 'What is ${fmtNum(p.$1)} + ${fmtNum(p.$2)} + ${fmtNum(p.$3)}?', v: v, deltas: deltas, steps: ['Add the first two numbers: ${fmtNum(p.$1)} + ${fmtNum(p.$2)} = ${fmtNum(p.$1 + p.$2)}.', 'Add the third number: ${fmtNum(p.$1 + p.$2)} + ${fmtNum(p.$3)} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Comparing and ordering decimals. 14 drills, typed.
List<MathExercise> _cmpDecX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Compare the tenths first.';
  const deltas = [0.1, -0.1, 1.0, -1.0, 0.01];
  // Shape A: between form.
  for (final p in [(2.35, 2.53), (4.08, 4.8), (6.47, 6.74), (3.19, 3.91)]) {
    final i = 'x5cmpdec${++n}';
    final v = p.$1 > p.$2 ? p.$1 : p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing and ordering decimals', q: 'Which decimal is closer to 10, ${fmtNum(p.$1)} or ${fmtNum(p.$2)}?', v: v, deltas: deltas, steps: ['The decimal closer to 10 is the greater one.', 'Compare the tenths and hundredths: the greater decimal is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: difference form.
  for (final p in [(5.72, 3.45), (8.6, 5.27), (9.34, 6.81)]) {
    final i = 'x5cmpdec${++n}';
    final v = p.$1 - p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing and ordering decimals', q: 'How much greater is ${fmtNum(p.$1)} than ${fmtNum(p.$2)}?', v: v, deltas: deltas, steps: ['Subtract the smaller decimal from the greater one.', '${fmtNum(p.$1)} $minus ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: ordering, answer is the middle value.
  for (final p in [(1.45, 1.54, 1.4), (3.27, 3.72, 3.2), (5.06, 5.6, 5.16)]) {
    final i = 'x5cmpdec${++n}';
    final sorted = [p.$1, p.$2, p.$3]..sort();
    final v = sorted[1];
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing and ordering decimals', q: 'Put ${fmtNum(p.$1)}, ${fmtNum(p.$2)}, and ${fmtNum(p.$3)} in order. What is the middle value?', v: v, deltas: deltas, steps: ['In order the values are ${sorted.map(fmtNum).join(', ')}.', 'The middle value is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: story comparison.
  for (final p in [(7.85, 7.58), (4.32, 4.23), (6.97, 6.79), (2.64, 2.46)]) {
    final i = 'x5cmpdec${++n}';
    final v = p.$1 > p.$2 ? p.$1 : p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing and ordering decimals', q: 'One bag weighs ${fmtNum(p.$1)} kg and another bag weighs ${fmtNum(p.$2)} kg. What is the weight of the heavier bag in kilograms?', v: v, deltas: deltas, steps: ['Compare the tenths first, then the hundredths.', 'The heavier weight is ${fmtNum(v)} kg.'], hint: hint));
  }
  return out;
}

// Number: Comparing fractions. 10 drills, multiple choice.
List<MathExercise> _cmpFracX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Cross multiply to compare the fractions.';
  // Shape A: compare with one half.
  for (final p in [(3, 7), (5, 9), (4, 7)]) {
    final i = 'x5cmpfrac${++n}';
    final greater = p.$1 * 2 > p.$2;
    final ans = greater ? fracStr(p.$1, p.$2) : '1/2';
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing fractions', q: 'Which is greater, ${p.$1}/${p.$2} or 1/2?', v: p.$1 / p.$2, ans: ans, distractors: [greater ? '1/2' : fracStr(p.$1, p.$2), fracStr(p.$1, p.$2 + 2), fracStr(p.$1 + 1, p.$2)], steps: ['Compare ${p.$1}/${p.$2} with 1/2 by cross multiplying: ${p.$1} × 2 = ${p.$1 * 2} and 1 × ${p.$2} = ${p.$2}.', greater ? '${p.$1 * 2} is greater than ${p.$2}, so ${p.$1}/${p.$2} is greater.' : '${p.$2} is greater than ${p.$1 * 2}, so 1/2 is greater.'], hint: hint));
  }
  // Shape B: which is not greater, three options in the question.
  for (final p in [(2, 5, 3, 5), (4, 9, 5, 9)]) {
    final i = 'x5cmpfrac${++n}';
    final ans = fracStr(p.$3, p.$4);
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing fractions', q: 'Which fraction is the greatest of ${p.$1}/${p.$2}, ${p.$3}/${p.$4}, and 1/${p.$2}?', v: p.$3 / p.$4, ans: ans, distractors: [fracStr(p.$1, p.$2), fracStr(1, p.$2), fracStr(p.$3, p.$4 + 3)], steps: ['The bottoms of the first two fractions match, so compare their tops: ${p.$3} is greater than ${p.$1}.', '1/${p.$2} has the smallest top, so the greatest fraction is $ans.'], hint: hint));
  }
  // Shape C: story share form.
  for (final p in [(5, 8, 3, 4), (7, 12, 2, 3), (3, 5, 5, 7)]) {
    final i = 'x5cmpfrac${++n}';
    final firstWins = p.$1 * p.$4 > p.$3 * p.$2;
    final ans = firstWins ? fracStr(p.$1, p.$2) : fracStr(p.$3, p.$4);
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing fractions', q: 'One class ate ${p.$1}/${p.$2} of a pizza and another class ate ${p.$3}/${p.$4} of a same size pizza. What fraction did the class that ate more eat?', v: firstWins ? p.$1 / p.$2 : p.$3 / p.$4, ans: ans, distractors: [firstWins ? fracStr(p.$3, p.$4) : fracStr(p.$1, p.$2), fracStr(p.$1 + p.$3, p.$2 + p.$4), fracStr(1, 2)], steps: ['Cross multiply: ${p.$1} × ${p.$4} = ${p.$1 * p.$4} and ${p.$3} × ${p.$2} = ${p.$3 * p.$2}.', 'The greater product points to the greater fraction, $ans.'], hint: hint));
  }
  // Shape D: ordering, answer is the smallest of three.
  for (final p in [(1, 3, 2, 5), (3, 7, 1, 2)]) {
    final i = 'x5cmpfrac${++n}';
    final vals = [(p.$1, p.$2), (p.$3, p.$4), (1, 4)];
    var smallest = vals.first;
    for (final f in vals) { if (f.$1 * smallest.$2 < smallest.$1 * f.$2) smallest = f; }
    final ans = fracStr(smallest.$1, smallest.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing fractions', q: 'Which fraction is the smallest of ${p.$1}/${p.$2}, ${p.$3}/${p.$4}, and 1/4?', v: smallest.$1 / smallest.$2, ans: ans, distractors: [fracStr(p.$1, p.$2), fracStr(p.$3, p.$4), '1/4', '5/6'].where((s) => s != ans).toList(), steps: ['Compare each pair by cross multiplying.', 'The smallest fraction is $ans.'], hint: hint));
  }
  return out;
}

// Number: Comparing whole numbers. 14 drills, typed.
List<MathExercise> _cmpWholeX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Compare the biggest place first.';
  // Shape A: difference between largest and smallest in words form.
  for (final p in [(52340, 32540), (78125, 18725), (96430, 46930)]) {
    final i = 'x5cmpwhole${++n}';
    final v = (p.$1 - p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing whole numbers', q: 'How much greater is ${fmtInt(p.$1)} than ${fmtInt(p.$2)}?', v: v, deltas: const [100, -100, 1000, -1000, 10], steps: ['Subtract the smaller number from the greater one.', '${fmtInt(p.$1)} $minus ${fmtInt(p.$2)} = ${fmtInt(v.toInt())}.'], hint: hint));
  }
  // Shape B: ordering, middle value.
  for (final p in [(42315, 42135, 42351), (60842, 60482, 60824), (31579, 31759, 31597)]) {
    final i = 'x5cmpwhole${++n}';
    final sorted = [p.$1, p.$2, p.$3]..sort();
    final v = sorted[1].toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing whole numbers', q: 'Put ${fmtInt(p.$1)}, ${fmtInt(p.$2)}, and ${fmtInt(p.$3)} in order. What is the middle number?', v: v, ans: fmtInt(v.toInt()), distractors: [fmtInt(sorted[0]), fmtInt(sorted[2]), fmtInt(sorted[1] + 100)], steps: ['In order the numbers are ${sorted.map(fmtInt).join(', ')}.', 'The middle number is ${fmtInt(v.toInt())}.'], hint: hint));
  }
  // Shape C: story form, greater amount.
  for (final p in [(28473, 24873), (51260, 51620), (73904, 73094), (19548, 19485)]) {
    final i = 'x5cmpwhole${++n}';
    final v = (p.$1 > p.$2 ? p.$1 : p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing whole numbers', q: 'One town has ${fmtInt(p.$1)} people and another town has ${fmtInt(p.$2)} people. How many people live in the larger town?', v: v, ans: fmtInt(v.toInt()), distractors: [fmtInt(p.$1 > p.$2 ? p.$2 : p.$1), fmtInt(v.toInt() + 1000), fmtInt(v.toInt() - 1000)], steps: ['Compare the ten thousands, then the thousands, then the hundreds.', 'The larger number is ${fmtInt(v.toInt())}.'], hint: hint));
  }
  // Shape D: closest to a target.
  for (final p in [(50000, 49876, 50234), (30000, 29854, 30127), (75000, 74920, 75150), (120000, 119845, 120310)]) {
    final i = 'x5cmpwhole${++n}';
    final d1 = (p.$2 - p.$1).abs(), d2 = (p.$3 - p.$1).abs();
    final v = (d1 < d2 ? p.$2 : p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing whole numbers', q: 'Which number is closer to ${fmtInt(p.$1)}, ${fmtInt(p.$2)} or ${fmtInt(p.$3)}?', v: v, ans: fmtInt(v.toInt()), distractors: [fmtInt(d1 < d2 ? p.$3 : p.$2), fmtInt(p.$1), fmtInt(v.toInt() + 500)], steps: ['${fmtInt(p.$2)} is $d1 away from ${fmtInt(p.$1)} and ${fmtInt(p.$3)} is $d2 away.', 'The smaller gap wins, so the closer number is ${fmtInt(v.toInt())}.'], hint: hint));
  }
  return out;
}

// Number: Dividing 3 digit numbers. 10 drills.
List<MathExercise> _div3X() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Take away big chunks of the divisor first.';
  // Shape A: story sharing with remainder form where needed.
  for (final p in [(245, 6), (372, 8)]) {
    final i = 'x5div3${++n}';
    final q = p.$1 ~/ p.$2, r = p.$1 % p.$2;
    final ans = r == 0 ? '$q' : '$q remainder $r';
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing 3 digit numbers', q: '${p.$1} stickers are shared equally into ${p.$2} piles. How many stickers are in each pile and how many are left over? Give the answer as a quotient and remainder.', v: q.toDouble(), ans: ans, distractors: ['$q remainder ${r + 1}', '${q + 1} remainder $r', '${q - 1} remainder $r'], steps: divSteps(p.$1, p.$2), hint: hint));
  }
  // Shape B: missing divisor.
  for (final p in [(252, 7), (315, 9), (432, 12)]) {
    final i = 'x5div3${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing 3 digit numbers', q: 'Find the missing number: ${p.$1} ÷ ____ = ${p.$2}.', v: (p.$1 ~/ p.$2).toDouble(), deltas: const [1, -1, 2, -2, 10], steps: ['Divide the big number by the answer.', '${p.$1} ÷ ${p.$2} = ${p.$1 ~/ p.$2}, and ${p.$1} ÷ ${p.$1 ~/ p.$2} = ${p.$2}.'], hint: hint));
  }
  // Shape C: missing dividend.
  for (final p in [(8, 34), (6, 47), (11, 23)]) {
    final i = 'x5div3${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing 3 digit numbers', q: 'Find the missing number: ____ ÷ ${p.$1} = ${p.$2}.', v: v, deltas: const [10, -10, 1, -1, 100], steps: ['Multiply the divisor by the answer.', '${p.$1} × ${p.$2} = ${fmtNum(v)}, and ${fmtNum(v)} ÷ ${p.$1} = ${p.$2}.'], hint: hint));
  }
  // Shape D: error form with remainder.
  for (final p in [(157, 5), (263, 7)]) {
    final i = 'x5div3${++n}';
    final q = p.$1 ~/ p.$2, r = p.$1 % p.$2;
    final ans = '$q remainder $r';
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing 3 digit numbers', q: 'A student wrote ${p.$1} ÷ ${p.$2} = ${q + 1} remainder $r. What is the correct quotient and remainder?', v: q.toDouble(), ans: ans, distractors: ['${q + 1} remainder $r', '$q remainder ${r + 1}', '${q - 1} remainder $r'], steps: divSteps(p.$1, p.$2), hint: hint));
  }
  return out;
}

// Number: Division facts. 10 drills.
List<MathExercise> _divFactX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Think of the matching multiplication fact.';
  const deltas = [1.0, -1.0, 2.0, -2.0, 10.0];
  // Shape A: missing dividend.
  for (final p in [(9, 11), (7, 12), (8, 6)]) {
    final i = 'x5divfact${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Division facts', q: 'Find the missing number: ____ ÷ ${p.$1} = ${p.$2}.', v: v, deltas: const [10, -10, 1, -1, 12], steps: ['Multiply the divisor by the answer.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: missing divisor.
  for (final p in [(132, 11), (96, 8), (77, 7)]) {
    final i = 'x5divfact${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Division facts', q: 'Find the missing number: ${p.$1} ÷ ____ = ${p.$2}.', v: v, deltas: deltas, steps: ['Divide the big number by the answer.', '${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story sharing.
  for (final p in [(63, 9, 'marbles'), (88, 11, 'cards')]) {
    final i = 'x5divfact${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Division facts', q: '${p.$1} ${p.$3} are shared equally among ${p.$2} friends. How many ${p.$3} does each friend get?', v: v, deltas: deltas, steps: ['Sharing equally means dividing.', '${p.$2} × ${fmtNum(v)} = ${p.$1}, so ${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(54, 6, 8), (72, 8, 7)]) {
    final i = 'x5divfact${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Division facts', q: 'A student wrote ${p.$1} ÷ ${p.$2} = ${p.$3}. What is the correct answer?', v: v, deltas: deltas, steps: ['Ask: ${p.$2} times what equals ${p.$1}?', '${p.$2} × ${fmtNum(v)} = ${p.$1}, so ${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Equivalent fractions. 11 drills, multiple choice.
List<MathExercise> _equivFracX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiply the top and the bottom by the same number.';
  // Shape A: missing top.
  for (final p in [(3, 5, 4), (2, 7, 5), (5, 6, 3), (1, 4, 6)]) {
    final i = 'x5eqfrac${++n}';
    final ans = '${p.$1 * p.$3}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent fractions', q: '${p.$1}/${p.$2} is equal to what over ${p.$2 * p.$3}? Give the missing top number.', v: (p.$1 * p.$3).toDouble(), ans: ans, distractors: ['${p.$1 * p.$3 + 2}', '${p.$1 + p.$3}', '${p.$1 * p.$3 - 1}'], steps: ['The bottom was multiplied by ${p.$3}: ${p.$2} × ${p.$3} = ${p.$2 * p.$3}.', 'Multiply the top by ${p.$3} as well: ${p.$1} × ${p.$3} = ${p.$1 * p.$3}.'], hint: hint));
  }
  // Shape B: missing bottom.
  for (final p in [(4, 9, 3), (3, 8, 4), (2, 3, 7)]) {
    final i = 'x5eqfrac${++n}';
    final ans = '${p.$2 * p.$3}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent fractions', q: '${p.$1}/${p.$2} is equal to ${p.$1 * p.$3} over what? Give the missing bottom number.', v: (p.$2 * p.$3).toDouble(), ans: ans, distractors: ['${p.$2 * p.$3 + 2}', '${p.$2 + p.$3}', '${p.$2 * p.$3 - 1}'], steps: ['The top was multiplied by ${p.$3}: ${p.$1} × ${p.$3} = ${p.$1 * p.$3}.', 'Multiply the bottom by ${p.$3} as well: ${p.$2} × ${p.$3} = ${p.$2 * p.$3}.'], hint: hint));
  }
  // Shape C: simplify form.
  for (final p in [(12, 18), (10, 15), (14, 21)]) {
    final i = 'x5eqfrac${++n}';
    final ans = fracStr(p.$1, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent fractions', q: 'Which fraction in lowest terms is equal to ${p.$1}/${p.$2}?', v: p.$1 / p.$2, ans: ans, distractors: [fracStr(p.$1, p.$2 + 3), fracStr(p.$1 + 2, p.$2), fracStr(p.$1 * 2, p.$2)], steps: ['Divide the top and the bottom by ${gcd(p.$1, p.$2)}.', '${p.$1} ÷ ${gcd(p.$1, p.$2)} = ${p.$1 ~/ gcd(p.$1, p.$2)} and ${p.$2} ÷ ${gcd(p.$1, p.$2)} = ${p.$2 ~/ gcd(p.$1, p.$2)}, giving $ans.'], hint: hint));
  }
  // Shape D: story form.
  for (final p in [(2, 3, 3)]) {
    final i = 'x5eqfrac${++n}';
    final ans = '${p.$1 * p.$3}/${p.$2 * p.$3}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent fractions', q: 'A strip is cut into ${p.$2} equal parts and ${p.$1} of the parts are shaded. A same size strip is cut into ${p.$2 * p.$3} equal parts and the same fraction is shaded. What fraction of the second strip is shaded?', v: p.$1 / p.$2, ans: ans, distractors: [fracStr(p.$1 + 1, p.$2), fracStr(p.$1, p.$2 + 1), '${p.$1 * p.$3}/${p.$2 * p.$3 + 1}'], steps: ['Multiply the top and the bottom by ${p.$3}.', '${p.$1} × ${p.$3} = ${p.$1 * p.$3} and ${p.$2} × ${p.$3} = ${p.$2 * p.$3}, giving $ans.'], hint: hint));
  }
  return out;
}

// Number: Equivalent ratios and rates. 14 drills, typed ratio answers.
List<MathExercise> _equivRatioX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiply both parts by the same number.';
  // Shape A: missing second part.
  for (final p in [(3, 4, 5), (2, 5, 6), (5, 3, 4), (4, 7, 3)]) {
    final i = 'x5ratio${++n}';
    final ans = '${p.$1 * p.$3}:${p.$2 * p.$3}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent ratios and rates', q: 'A ratio equal to ${p.$1}:${p.$2} starts with ${p.$1 * p.$3}. What is the full ratio?', v: p.$1 / p.$2, ans: ans, distractors: ['${p.$1 * p.$3}:${p.$2 * p.$3 + 1}', '${p.$1 * p.$3}:${p.$2 + p.$3}', '${p.$1 + p.$3}:${p.$2 * p.$3}'], steps: ['The first part was multiplied by ${p.$3}: ${p.$1} × ${p.$3} = ${p.$1 * p.$3}.', 'Multiply the second part by ${p.$3} as well: ${p.$2} × ${p.$3} = ${p.$2 * p.$3}, giving $ans.'], hint: hint));
  }
  // Shape B: simplify form.
  for (final p in [(12, 18), (15, 25), (14, 21)]) {
    final i = 'x5ratio${++n}';
    final g = gcd(p.$1, p.$2);
    final ans = '${p.$1 ~/ g}:${p.$2 ~/ g}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent ratios and rates', q: 'What is the ratio ${p.$1}:${p.$2} in lowest terms?', v: p.$1 / p.$2, ans: ans, distractors: ['${p.$1 ~/ g}:${p.$2 ~/ g + 1}', '${p.$1 ~/ g + 1}:${p.$2 ~/ g}', '${p.$1}:${p.$2 ~/ g}'], steps: ['Divide both parts by $g.', '${p.$1} ÷ $g = ${p.$1 ~/ g} and ${p.$2} ÷ $g = ${p.$2 ~/ g}, giving $ans.'], hint: hint));
  }
  // Shape C: story scaling.
  for (final p in [(2, 3, 4, 'cups of flour', 'cups of milk'), (3, 5, 3, 'red beads', 'blue beads'), (1, 4, 5, 'goal', 'games')]) {
    final i = 'x5ratio${++n}';
    final ans = '${p.$1 * p.$3}:${p.$2 * p.$3}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent ratios and rates', q: 'A mix uses ${p.$1} ${p.$4} for every ${p.$2} ${p.$5}, written as the ratio ${p.$1}:${p.$2}. The mix is made ${p.$3} times bigger. What is the new ratio?', v: p.$1 / p.$2, ans: ans, distractors: ['${p.$1 * p.$3}:${p.$2 * p.$3 + 2}', '${p.$1 + p.$3}:${p.$2 + p.$3}', '${p.$1 * p.$3}:${p.$2}'], steps: ['Multiply both parts by ${p.$3}.', '${p.$1} × ${p.$3} = ${p.$1 * p.$3} and ${p.$2} × ${p.$3} = ${p.$2 * p.$3}, giving $ans.'], hint: hint));
  }
  // Shape D: unit rate as a ratio.
  for (final p in [(24, 6), (35, 5), (42, 7), (28, 4)]) {
    final i = 'x5ratio${++n}';
    final ans = '${p.$1 ~/ p.$2}:1';
    out.add(_x(id: i, strand: Strand.number, topic: 'Equivalent ratios and rates', q: 'A car travels ${p.$1} km in ${p.$2} hours at a steady speed. What is the ratio of kilometres to hours in lowest terms?', v: (p.$1 ~/ p.$2).toDouble(), ans: ans, distractors: ['${p.$1 ~/ p.$2 + 1}:1', '${p.$1 ~/ p.$2}:2', '1:${p.$1 ~/ p.$2}'], steps: ['Divide both parts by ${p.$2}.', '${p.$1} ÷ ${p.$2} = ${p.$1 ~/ p.$2} and ${p.$2} ÷ ${p.$2} = 1, giving $ans.'], hint: hint));
  }
  return out;
}

// Number: Fractions of a set. 10 drills, multiple choice.
List<MathExercise> _fracSetX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Divide by the bottom, then multiply by the top.';
  const deltas = [1.0, -1.0, 2.0, -2.0, 4.0];
  // Shape A: the rest of the set.
  for (final p in [(28, 3, 7, 'buttons'), (45, 2, 5, 'shells'), (33, 5, 11, 'stones')]) {
    final i = 'x5fracset${++n}';
    final red = p.$1 * p.$2 ~/ p.$3;
    final v = (p.$1 - red).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions of a set', q: 'There are ${p.$1} ${p.$4}. ${p.$2}/${p.$3} of them are red. How many are not red?', v: v, deltas: deltas, steps: ['${p.$1} ÷ ${p.$3} × ${p.$2} = $red are red.', '${p.$1} $minus $red = ${fmtNum(v)} are not red.'], hint: hint));
  }
  // Shape B: inverse, find the whole set.
  for (final p in [(6, 1, 4, 'pens'), (10, 1, 5, 'books'), (9, 1, 3, 'cups')]) {
    final i = 'x5fracset${++n}';
    final v = (p.$1 * p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions of a set', q: '${p.$2}/${p.$3} of a set of ${p.$4} is ${p.$1}. How many ${p.$4} are in the whole set?', v: v, deltas: deltas, steps: ['One part of the set is ${p.$1}, and there are ${p.$3} parts in all.', '${p.$1} × ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: two groups story.
  for (final p in [(36, 5, 9, 'students'), (52, 3, 13, 'players')]) {
    final i = 'x5fracset${++n}';
    final v = (p.$1 * p.$2 ~/ p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions of a set', q: 'A group has ${p.$1} ${p.$4}. ${p.$2}/${p.$3} of the group wear hats. How many ${p.$4} wear hats?', v: v, deltas: deltas, steps: ['${p.$1} ÷ ${p.$3} = ${p.$1 ~/ p.$3}.', '${p.$1 ~/ p.$3} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(40, 3, 8, 'beads'), (21, 2, 7, 'coins')]) {
    final i = 'x5fracset${++n}';
    final v = (p.$1 * p.$2 ~/ p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions of a set', q: 'A student says ${p.$2}/${p.$3} of ${p.$1} ${p.$4} is ${fmtNum(v + 3)}. What is the correct number?', v: v, deltas: deltas, steps: ['${p.$1} ÷ ${p.$3} = ${p.$1 ~/ p.$3}.', '${p.$1 ~/ p.$3} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Fractions with like denominators. 10 drills, MC.
List<MathExercise> _fracLikeX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Only the top number changes.';
  // Shape A: missing top in an addition.
  for (final p in [(2, 9, 5), (3, 11, 4), (2, 8, 7)]) {
    final i = 'x5fraclike${++n}';
    final ans = '${p.$3 - p.$1}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions with like denominators', q: 'What is the missing top number? ${p.$1}/${p.$2} + ?/${p.$2} = ${p.$3}/${p.$2}', v: (p.$3 - p.$1).toDouble(), ans: ans, distractors: ['${p.$3 - p.$1 + 1}', '${p.$3}', '${p.$1}'], steps: ['The bottoms match, so only the tops add.', '${p.$3} $minus ${p.$1} = ${p.$3 - p.$1} is the missing top.'], hint: hint));
  }
  // Shape B: story sum.
  for (final p in [(2, 10, 5, 'of a cake'), (4, 12, 5, 'of a pan of squares'), (2, 7, 3, 'of a ribbon')]) {
    final i = 'x5fraclike${++n}';
    final ans = fracStr(p.$1 + p.$3, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions with like denominators', q: 'One part is ${p.$1}/${p.$2} ${p.$4} and another part is ${p.$3}/${p.$2} ${p.$4}. How much is that in all?', v: (p.$1 + p.$3) / p.$2, ans: ans, distractors: [fracStr(p.$1 + p.$3, p.$2 * 2), fracStr(p.$3 - p.$1, p.$2), fracStr(p.$1 + p.$3 + 1, p.$2)], steps: ['Add the tops and keep the bottom: ${p.$1} + ${p.$3} = ${p.$1 + p.$3}.', 'That gives ${p.$1 + p.$3}/${p.$2}, which in lowest terms is $ans.'], hint: hint));
  }
  // Shape C: how much more.
  for (final p in [(7, 9, 4), (9, 13, 5)]) {
    final i = 'x5fraclike${++n}';
    final ans = fracStr(p.$1 - p.$3, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions with like denominators', q: 'How much more is ${p.$1}/${p.$2} than ${p.$3}/${p.$2}?', v: (p.$1 - p.$3) / p.$2, ans: ans, distractors: [fracStr(p.$1 - p.$3, p.$2 * 2), fracStr(p.$1 + p.$3, p.$2), fracStr(1, p.$2)], steps: ['Subtract the tops and keep the bottom: ${p.$1} $minus ${p.$3} = ${p.$1 - p.$3}.', 'That gives ${p.$1 - p.$3}/${p.$2}, which in lowest terms is $ans.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(5, 12, 3), (4, 10, 2)]) {
    final i = 'x5fraclike${++n}';
    final ans = fracStr(p.$1 + p.$3, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions with like denominators', q: 'A student wrote ${p.$1}/${p.$2} + ${p.$3}/${p.$2} = ${p.$1 + p.$3}/${p.$2 * 2}. What is the correct sum in lowest terms?', v: (p.$1 + p.$3) / p.$2, ans: ans, distractors: ['${p.$1 + p.$3}/${p.$2 * 2}', fracStr(p.$1 + p.$3 + 1, p.$2), fracStr(p.$3, p.$2)], steps: ['Add the tops only: ${p.$1} + ${p.$3} = ${p.$1 + p.$3}, and the bottom stays ${p.$2}.', 'That gives ${p.$1 + p.$3}/${p.$2}, which in lowest terms is $ans.'], hint: hint));
  }
  return out;
}

// Number: Multiplication facts. 10 drills.
List<MathExercise> _multFactX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Count by the second number.';
  const deltas = [6.0, -6.0, 10.0, -10.0, 12.0];
  // Shape A: missing factor.
  for (final p in [(7, 63), (9, 108), (12, 84)]) {
    final i = 'x5multfact${++n}';
    final v = (p.$2 ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplication facts', q: 'Find the missing number: ${p.$1} × ____ = ${p.$2}.', v: v, deltas: const [1, -1, 2, -2, 10], steps: ['Divide the product by the known factor.', '${p.$2} ÷ ${p.$1} = ${fmtNum(v)}, and ${p.$1} × ${fmtNum(v)} = ${p.$2}.'], hint: hint));
  }
  // Shape B: story groups.
  for (final p in [(8, 11, 'bags', 'marbles'), (12, 5, 'rows', 'chairs'), (9, 12, 'packs', 'cards')]) {
    final i = 'x5multfact${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplication facts', q: 'There are ${p.$1} ${p.$3} with ${p.$2} ${p.$4} in each. How many ${p.$4} are there in all?', v: v, deltas: deltas, steps: ['Multiply the number of groups by the size of each group.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: double fact form.
  for (final p in [(7, 6), (11, 8)]) {
    final i = 'x5multfact${++n}';
    final v = (2 * p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplication facts', q: 'What is double ${p.$1} × ${p.$2}?', v: v, deltas: deltas, steps: ['First ${p.$1} × ${p.$2} = ${p.$1 * p.$2}.', 'Double it: ${p.$1 * p.$2} × 2 = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(8, 12, 84), (6, 11, 72)]) {
    final i = 'x5multfact${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplication facts', q: 'A student wrote ${p.$1} × ${p.$2} = ${p.$3}. What is the correct product?', v: v, deltas: deltas, steps: ['Count by ${p.$2}s a total of ${p.$1} times.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Multiplying 2 digit numbers. 10 drills.
List<MathExercise> _mult2X() {
  final out = <MathExercise>[];
  var n = 0;
  // Shape A: story form, 2 digit by 1 digit.
  for (final p in [(34, 6, 'boxes', 'pens'), (48, 7, 'shelves', 'books'), (67, 5, 'buses', 'students')]) {
    final i = 'x5mult2${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying 2 digit numbers', q: 'There are ${p.$1} ${p.$3} with ${p.$2} ${p.$4} in each. How many ${p.$4} are there in all?', v: v, deltas: const [10, -10, 100, -100, 20], steps: multSteps2x1(p.$1, p.$2), hint: 'Split the 2 digit number into tens and ones.'));
  }
  // Shape B: missing factor.
  for (final p in [(24, 312), (15, 270)]) {
    final i = 'x5mult2${++n}';
    final v = (p.$2 ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying 2 digit numbers', q: 'Find the missing number: ${p.$1} × ____ = ${p.$2}.', v: v, deltas: const [1, -1, 2, -2, 10], steps: ['Divide the product by the known factor.', '${p.$2} ÷ ${p.$1} = ${fmtNum(v)}, and ${p.$1} × ${fmtNum(v)} = ${p.$2}.'], hint: 'Think of the matching division fact.'));
  }
  // Shape C: story form, 2 digit by 2 digit.
  for (final p in [(26, 13, 'teams', 'players'), (35, 12, 'pages', 'stickers'), (19, 14, 'crates', 'oranges')]) {
    final i = 'x5mult2${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying 2 digit numbers', q: 'A hall has ${p.$1} ${p.$3} with ${p.$2} ${p.$4} in each group. How many ${p.$4} are there in all?', v: v, deltas: const [10, -10, 100, -100, 20], steps: multSteps2x2(p.$1, p.$2), hint: 'Multiply by the ones, then by the tens.'));
  }
  // Shape D: error form.
  for (final p in [(42, 6), (53, 14)]) {
    final i = 'x5mult2${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying 2 digit numbers', q: 'A student wrote ${p.$1} × ${p.$2} = ${fmtNum(v + 20)}. What is the correct product?', v: v, deltas: const [10, -10, 100, -100, 20], steps: p.$2 < 10 ? multSteps2x1(p.$1, p.$2) : multSteps2x2(p.$1, p.$2), hint: 'Split the numbers and multiply in parts.'));
  }
  return out;
}

// Number: Multiplying and dividing by unit fractions. 10 drills, MC.
List<MathExercise> _unitFracX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'A unit fraction has 1 on top.';
  // Shape A: whole divided into unit parts, story form.
  for (final p in [(7, 3, 'ribbons'), (9, 4, 'ropes'), (8, 5, 'boards')]) {
    final i = 'x5unitfrac${++n}';
    final ans = '${p.$1 * p.$2}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying and dividing by unit fractions', q: '${p.$1} whole ${p.$3} are each cut into 1/${p.$2} size pieces. How many pieces are there in all?', v: (p.$1 * p.$2).toDouble(), ans: ans, distractors: ['${p.$1 + p.$2}', '${p.$1 * p.$2 + 3}', '${p.$2 * p.$2}'], steps: ['Each whole gives ${p.$2} pieces.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2} pieces.'], hint: hint));
  }
  // Shape B: unit fraction of a whole, as multiplication.
  for (final p in [(6, 5), (8, 3), (10, 4)]) {
    final i = 'x5unitfrac${++n}';
    final ans = mixedStr(p.$1, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying and dividing by unit fractions', q: 'What is ${p.$1} × 1/${p.$2} written as a mixed number or a fraction in lowest terms?', v: p.$1 / p.$2, ans: ans, distractors: [fracStr(p.$2, p.$1), fracStr(p.$1, p.$2 + 2), mixedStr(p.$1 + p.$2, p.$2)], steps: ['${p.$1} × 1/${p.$2} means ${p.$1} parts of size 1/${p.$2}, which is ${p.$1}/${p.$2}.', '${p.$1}/${p.$2} in lowest mixed form is $ans.'], hint: hint));
  }
  // Shape C: missing whole.
  for (final p in [(12, 4), (15, 5)]) {
    final i = 'x5unitfrac${++n}';
    final ans = '${p.$1 ~/ p.$2}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying and dividing by unit fractions', q: 'There are ${p.$1} pieces of size 1/${p.$2}. How many whole units do they make?', v: (p.$1 ~/ p.$2).toDouble(), ans: ans, distractors: ['${p.$1 ~/ p.$2 + 1}', '${p.$2 + 1}', '${p.$1 ~/ p.$2 - 1}'], steps: ['Every ${p.$2} pieces make one whole.', '${p.$1} ÷ ${p.$2} = ${p.$1 ~/ p.$2} wholes.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(5, 3), (7, 2)]) {
    final i = 'x5unitfrac${++n}';
    final ans = mixedStr(p.$1, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying and dividing by unit fractions', q: 'A student wrote ${p.$1} × 1/${p.$2} = 1/${p.$1 * p.$2}. What is the correct answer as a mixed number or fraction?', v: p.$1 / p.$2, ans: ans, distractors: ['1/${p.$1 * p.$2}', fracStr(p.$2, p.$1), fracStr(p.$1, p.$2 + 3)], steps: ['${p.$1} × 1/${p.$2} means ${p.$1} parts of size 1/${p.$2}, which is ${p.$1}/${p.$2}.', '${p.$1}/${p.$2} in lowest mixed form is $ans.'], hint: hint));
  }
  return out;
}

// Number: Percentages. 14 drills.
List<MathExercise> _pctX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Think of the percent as a fraction.';
  const deltas = [10.0, -10.0, 5.0, -5.0, 25.0];
  // Shape A: missing whole from a percent part.
  for (final p in [(50, 30), (25, 20), (10, 7), (75, 90)]) {
    final i = 'x5pct${++n}';
    final v = p.$2 * 100 / p.$1;
    out.add(_x(id: i, strand: Strand.number, topic: 'Percentages', q: '${p.$1}% of a number is ${p.$2}. What is the number?', v: v, deltas: deltas, steps: ['${p.$1}% is the fraction ${fracStr(p.$1, 100)}.', 'Work back from the part ${p.$2} to the whole: the number is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story percent.
  for (final p in [(20, 250, 'students', 'ride a bus'), (40, 150, 'seats', 'are filled'), (60, 200, 'pages', 'are read')]) {
    final i = 'x5pct${++n}';
    final v = p.$1 * p.$2 / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Percentages', q: 'There are ${p.$2} ${p.$3} and ${p.$1}% of them ${p.$4}. How many ${p.$3} is that?', v: v, deltas: deltas, steps: ['${p.$1}% of ${p.$2} means ${p.$1} out of every 100.', '${p.$2} × ${p.$1} ÷ 100 = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: percent remaining as a count.
  for (final p in [(30, 120), (45, 200), (15, 80)]) {
    final i = 'x5pct${++n}';
    final used = p.$1 * p.$2 / 100;
    final v = p.$2 - used;
    out.add(_x(id: i, strand: Strand.number, topic: 'Percentages', q: 'A tank holds ${p.$2} litres and ${p.$1}% of the water is used. How many litres are left?', v: v, deltas: deltas, steps: ['${p.$1}% of ${p.$2} is ${fmtNum(used)} litres used.', '${p.$2} $minus ${fmtNum(used)} = ${fmtNum(v)} litres left.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(35, 300), (55, 160), (85, 240), (5, 450)]) {
    final i = 'x5pct${++n}';
    final v = p.$1 * p.$2 / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Percentages', q: 'A student says ${p.$1}% of ${p.$2} is ${fmtNum(v + 15)}. What is the correct amount?', v: v, deltas: deltas, steps: ['${p.$1}% means ${p.$1} out of 100.', '${p.$2} × ${p.$1} ÷ 100 = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Rounding decimals. 14 drills.
List<MathExercise> _roundX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Look at the digit to the right of the place you round to.';
  // Shape A: round to a whole number.
  for (final p in [6.38, 12.74, 9.51, 23.26]) {
    final i = 'x5round${++n}';
    final v = p.round().toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'Round ${fmtNum(p)} to the nearest whole number.', v: v, deltas: const [1, -1, 10, -10, 2], steps: ['Look at the tenths digit of ${fmtNum(p)}.', 'Rounding to the nearest whole number gives ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: round to hundredths.
  for (final p in [3.476, 8.234, 5.689, 7.125]) {
    final i = 'x5round${++n}';
    final v = (p * 100).round() / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'Round ${p.toStringAsFixed(3)} to the nearest hundredth.', v: v, deltas: const [0.01, -0.01, 0.1, -0.1, 1], steps: ['Look at the thousandths digit of ${p.toStringAsFixed(3)}.', 'Rounding to the nearest hundredth gives ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story rounding to tenths.
  for (final p in [14.67, 28.43, 6.85]) {
    final i = 'x5round${++n}';
    final v = (p * 10).round() / 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'A ribbon is ${fmtNum(p)} metres long. What is its length rounded to the nearest tenth of a metre?', v: v, deltas: const [0.1, -0.1, 1, -1, 0.5], steps: ['Look at the hundredths digit. It is ${((p * 100).round()) % 10}.', 'Rounding to the nearest tenth gives ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form, nearest tenth.
  for (final p in [4.56, 7.34, 11.68]) {
    final i = 'x5round${++n}';
    final v = (p * 10).round() / 10;
    final wrong = (p * 10).floor() / 10 == v ? v + 0.3 : (p * 10).floor() / 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'A student rounded ${fmtNum(p)} to the nearest tenth and wrote ${fmtNum(wrong)}. What is the correct rounding?', v: v, deltas: const [0.1, -0.1, 1, -1, 0.5], steps: ['Look at the hundredths digit. It is ${((p * 100).round()) % 10}.', 'Rounding to the nearest tenth gives ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Subtracting 4 digit numbers. 14 drills.
List<MathExercise> _subX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Borrow when the top digit is smaller.';
  const deltas = [10.0, -10.0, 100.0, -100.0, 1.0];
  // Shape A: missing subtrahend.
  for (final p in [(8456, 3214), (6732, 2451), (9264, 5873), (7548, 3126)]) {
    final i = 'x5sub${++n}';
    final v = (p.$1 - p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting 4 digit numbers', q: 'Find the missing number: ${p.$1} $minus ____ = ${fmtInt(v.toInt())}.', v: p.$2.toDouble(), deltas: deltas, steps: ['Subtract the result from the starting number.', '${p.$1} $minus ${fmtInt(v.toInt())} = ${p.$2}.'], hint: hint));
  }
  // Shape B: story difference.
  for (final p in [(6234, 2875), (8145, 3962), (5473, 2186)]) {
    final i = 'x5sub${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting 4 digit numbers', q: 'A warehouse stored ${p.$1} boxes and shipped out ${p.$2} boxes. How many boxes are left?', v: (p.$1 - p.$2).toDouble(), deltas: deltas, steps: subSteps(p.$1, p.$2), hint: hint));
  }
  // Shape C: error form.
  for (final p in [(7352, 4681), (9046, 3578), (6581, 2794)]) {
    final i = 'x5sub${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting 4 digit numbers', q: 'A student wrote ${p.$1} $minus ${p.$2} = ${p.$1 - p.$2 - 100}. What is the correct difference?', v: (p.$1 - p.$2).toDouble(), deltas: deltas, steps: subSteps(p.$1, p.$2), hint: hint));
  }
  // Shape D: difference wording.
  for (final p in [(8723, 4516), (6315, 2847), (9862, 5739), (7450, 3285)]) {
    final i = 'x5sub${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting 4 digit numbers', q: 'What is the difference between ${p.$1} and ${p.$2}?', v: (p.$1 - p.$2).toDouble(), deltas: deltas, steps: subSteps(p.$1, p.$2), hint: hint));
  }
  return out;
}

// Number: Subtracting decimals. 14 drills.
List<MathExercise> _decSubX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Line the decimal points up first.';
  const deltas = [0.1, -0.1, 1.0, -1.0, 0.5];
  // Shape A: missing subtrahend.
  for (final p in [(9.45, 3.7), (12.8, 5.35), (7.62, 2.9), (15.25, 6.48)]) {
    final i = 'x5decsub${++n}';
    final v = p.$1 - p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting decimals', q: 'Find the missing number: ${fmtNum(p.$1)} $minus ____ = ${fmtNum(v)}.', v: p.$2, deltas: deltas, steps: ['Subtract the result from the starting number.', '${fmtNum(p.$1)} $minus ${fmtNum(v)} = ${fmtNum(p.$2)}.'], hint: hint));
  }
  // Shape B: story change in length.
  for (final p in [(18.5, 6.75), (24.3, 9.6), (11.85, 4.2)]) {
    final i = 'x5decsub${++n}';
    final v = p.$1 - p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting decimals', q: 'A board is ${fmtNum(p.$1)} metres long. A piece ${fmtNum(p.$2)} metres long is cut off. How long is the board now in metres?', v: v, deltas: deltas, steps: ['Line the decimal points up and subtract.', '${fmtNum(p.$1)} $minus ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: error form.
  for (final p in [(13.47, 5.82), (9.6, 3.75), (17.25, 8.49)]) {
    final i = 'x5decsub${++n}';
    final v = p.$1 - p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting decimals', q: 'A student wrote ${fmtNum(p.$1)} $minus ${fmtNum(p.$2)} = ${fmtNum(v - 1)}. What is the correct difference?', v: v, deltas: deltas, steps: ['Line the decimal points up and subtract.', '${fmtNum(p.$1)} $minus ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: three number form.
  for (final p in [(20.0, 4.5, 3.25), (15.6, 2.8, 1.45), (12.75, 3.5, 2.6), (18.4, 5.15, 4.3)]) {
    final i = 'x5decsub${++n}';
    final v = p.$1 - p.$2 - p.$3;
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting decimals', q: 'What is ${fmtNum(p.$1)} $minus ${fmtNum(p.$2)} $minus ${fmtNum(p.$3)}?', v: v, deltas: deltas, steps: ['Subtract in order: ${fmtNum(p.$1)} $minus ${fmtNum(p.$2)} = ${fmtNum(p.$1 - p.$2)}.', '${fmtNum(p.$1 - p.$2)} $minus ${fmtNum(p.$3)} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Tenths and hundredths. 14 drills.
List<MathExercise> _tenthX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'One tenth means divide by 10. One hundredth means divide by 100.';
  // Shape A: write as a decimal.
  for (final p in [(47, 10), (263, 100), (8, 10), (519, 100)]) {
    final i = 'x5tenth${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Tenths and hundredths', q: 'Write ${p.$1}/${p.$2} as a decimal.', v: v, deltas: const [0.1, -0.1, 1, -1, 0.01], steps: ['${p.$1}/${p.$2} means ${p.$1} divided by ${p.$2}.', '${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: missing whole.
  for (final p in [(3.6, 10), (7.5, 10), (4.2, 100)]) {
    final i = 'x5tenth${++n}';
    final v = p.$1 * p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Tenths and hundredths', q: '1/${p.$2} of a number is ${fmtNum(p.$1)}. What is the number?', v: v, deltas: const [10, -10, 100, -100, 1], steps: ['Multiply the part by ${p.$2} to get the whole.', '${fmtNum(p.$1)} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: estimate a product by rounding.
  for (final p in [(4.8, 3), (6.7, 4), (9.4, 2)]) {
    final i = 'x5tenth${++n}';
    final v = (p.$1.round() * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Tenths and hundredths', q: 'Estimate ${fmtNum(p.$1)} × ${p.$2} by rounding ${fmtNum(p.$1)} to the nearest whole number. About how much is it?', v: v, deltas: const [1, -1, 5, -5, 10], steps: ['${fmtNum(p.$1)} rounds to ${p.$1.round()}.', '${p.$1.round()} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: place value form.
  for (final p in [(0.47, '47'), (0.83, '83'), (0.29, '29'), (0.56, '56')]) {
    final i = 'x5tenth${++n}';
    final v = p.$1 * 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Tenths and hundredths', q: 'How many hundredths are in ${fmtNum(p.$1)}?', v: v, deltas: const [1, -1, 10, -10, 5], steps: ['Each tenth is 10 hundredths, and ${fmtNum(p.$1)} has ${p.$2} hundredths in all.', 'The count is ${fmtNum(v)} hundredths.'], hint: hint));
  }
  return out;
}

// Spatial: Angles in a triangle. 14 drills.
List<MathExercise> _triX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'The three angles add to 180 degrees.';
  // Shape A: two missing equal angles.
  for (final p in [70, 40, 96, 58]) {
    final i = 'x5tri${++n}';
    final v = (180 - p) ~/ 2;
    final ans = '$v°';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Angles in a triangle', q: 'One angle in a triangle is $p°. The other two angles are equal. What is the size of each of the other angles?', v: v.toDouble(), ans: ans, distractors: ['${v + 10}°', '${v - 10}°', '${180 - p}°'], steps: ['The angles left add to 180 $minus $p = ${180 - p}.', 'Split that equally: ${180 - p} ÷ 2 = $v, so each angle is $ans.'], hint: hint));
  }
  // Shape B: right triangle form.
  for (final p in [35, 52, 64]) {
    final i = 'x5tri${++n}';
    final v = 90 - p;
    final ans = '$v°';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Angles in a triangle', q: 'A right triangle has one angle of 90° and another angle of $p°. What is the third angle?', v: v.toDouble(), ans: ans, distractors: ['${v + 10}°', '${v - 5}°', '$p°'], steps: ['The angles add to 180°.', '180 $minus 90 $minus $p = $v, so the third angle is $ans.'], hint: hint));
  }
  // Shape C: error form.
  for (final p in [(55, 65), (48, 72), (81, 39)]) {
    final i = 'x5tri${++n}';
    final v = 180 - p.$1 - p.$2;
    final ans = '$v°';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Angles in a triangle', q: 'A student says the third angle of a triangle with angles ${p.$1}° and ${p.$2}° is ${v + 15}°. What is the correct third angle?', v: v.toDouble(), ans: ans, distractors: ['${v + 15}°', '${v - 10}°', '${p.$1 + p.$2}°'], steps: ['The angles add to 180°.', '180 $minus ${p.$1 + p.$2} = $v, so the third angle is $ans.'], hint: hint));
  }
  // Shape D: two angles given as a sum, find the third.
  for (final p in [(110, 45), (125, 60), (95, 35), (130, 75)]) {
    final i = 'x5tri${++n}';
    final v = 180 - p.$1;
    final ans = '$v°';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Angles in a triangle', q: 'Two angles in a triangle add to ${p.$1}° and one of them is ${p.$2}°. What is the third angle of the triangle?', v: v.toDouble(), ans: ans, distractors: ['${v + 20}°', '${v - 10}°', '${p.$1}°'], steps: ['The three angles add to 180°.', '180 $minus ${p.$1} = $v, so the third angle is $ans.'], hint: hint));
  }
  return out;
}

// Spatial: Area of a rectangle. 14 drills.
List<MathExercise> _areaX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Area is length times width.';
  const deltas = [5.0, -5.0, 10.0, -10.0, 2.0];
  // Shape A: missing side.
  for (final p in [(48, 6), (72, 8), (96, 12), (63, 7)]) {
    final i = 'x5area${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a rectangle', q: 'A rectangle has an area of ${p.$1} square centimetres and a length of ${p.$2} cm. What is its width in centimetres?', v: v, deltas: const [1, -1, 2, -2, 10], steps: ['Width is area divided by length.', '${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: square form.
  for (final p in [9, 13, 16, 7]) {
    final i = 'x5area${++n}';
    final v = (p * p).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a rectangle', q: 'A square garden has sides of $p metres. What is its area in square metres?', v: v, deltas: deltas, steps: ['A square is a rectangle with equal sides, so multiply the side by itself.', '$p × $p = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: error form.
  for (final p in [(14, 5), (18, 4), (11, 6)]) {
    final i = 'x5area${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a rectangle', q: 'A student says a rectangle ${p.$1} cm long and ${p.$2} cm wide has an area of ${fmtNum(v + (p.$1 + p.$2))} square centimetres, using the perimeter by mistake. What is the correct area in square centimetres?', v: v, deltas: deltas, steps: ['Area is length times width, not the distance around.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: combined area of two rectangles.
  for (final p in [(8, 5, 6, 4), (10, 3, 7, 5), (9, 6, 5, 5)]) {
    final i = 'x5area${++n}';
    final v = (p.$1 * p.$2 + p.$3 * p.$4).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a rectangle', q: 'Two rectangles have areas from sides ${p.$1} cm by ${p.$2} cm and ${p.$3} cm by ${p.$4} cm. What is their total area in square centimetres?', v: v, deltas: deltas, steps: ['First area: ${p.$1} × ${p.$2} = ${p.$1 * p.$2}. Second area: ${p.$3} × ${p.$4} = ${p.$3 * p.$4}.', 'Add them: ${p.$1 * p.$2} + ${p.$3 * p.$4} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Spatial: Coordinate grid. 14 drills, multiple choice.
List<MathExercise> _coordX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'The first number is across, the second is up.';
  // Shape A: move and report the new point.
  for (final p in [(3, 5, 2, 0), (6, 2, 0, 3), (1, 4, 4, 2)]) {
    final i = 'x5coord${++n}';
    final ans = '(${p.$1 + p.$3}, ${p.$2 + p.$4})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid', q: 'A point starts at (${p.$1}, ${p.$2}) and moves ${p.$3} squares right and ${p.$4} squares up. Where is it now?', v: 0, ans: ans, distractors: ['(${p.$1 + p.$4}, ${p.$2 + p.$3})', '(${p.$1}, ${p.$2})', '(${p.$1 + p.$3 + 1}, ${p.$2 + p.$4})'], steps: ['Moving right adds to the first number and moving up adds to the second number.', '${p.$1} + ${p.$3} = ${p.$1 + p.$3} and ${p.$2} + ${p.$4} = ${p.$2 + p.$4}, giving $ans.'], hint: hint));
  }
  // Shape B: distance across.
  for (final p in [(2, 5, 9, 5), (4, 1, 4, 8), (3, 7, 10, 7)]) {
    final i = 'x5coord${++n}';
    final horiz = p.$3 != p.$1;
    final v = horiz ? (p.$3 - p.$1) : (p.$4 - p.$2);
    final ans = '$v';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid', q: horiz ? 'Points (${p.$1}, ${p.$2}) and (${p.$3}, ${p.$4}) sit on the same row. How many squares apart are they?' : 'Points (${p.$1}, ${p.$2}) and (${p.$3}, ${p.$4}) sit in the same column. How many squares apart are they?', v: 0, ans: ans, distractors: ['${v + 1}', '${v - 1}', '${v + 3}'], steps: [horiz ? 'Subtract the first numbers: ${p.$3} $minus ${p.$1} = $v.' : 'Subtract the second numbers: ${p.$4} $minus ${p.$2} = $v.', 'The points are $ans squares apart.'], hint: hint));
  }
  // Shape C: which point is described in words.
  for (final p in [(5, 3), (2, 6), (7, 4), (4, 8)]) {
    final i = 'x5coord${++n}';
    final ans = '(${p.$1}, ${p.$2})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid', q: 'A point is ${p.$1} squares across and ${p.$2} squares up from the start corner. Which point is it?', v: 0, ans: ans, distractors: ['(${p.$2}, ${p.$1})', '(${p.$1}, ${p.$1})', '(${p.$2}, ${p.$2})'], steps: ['Across goes first and up goes second.', 'That gives the point $ans.'], hint: hint));
  }
  // Shape D: midpoint style, halfway point on a row.
  for (final p in [(2, 4, 8), (3, 6, 9), (1, 5, 7), (4, 2, 10)]) {
    final i = 'x5coord${++n}';
    final mid = (p.$1 + p.$3) ~/ 2;
    final ans = '($mid, ${p.$2})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid', q: 'Two points on the same row are (${p.$1}, ${p.$2}) and (${p.$3}, ${p.$2}). Which point is halfway between them?', v: 0, ans: ans, distractors: ['(${p.$1}, ${p.$2})', '(${p.$3}, ${p.$2})', '($mid, ${p.$2 + 1})'], steps: ['Halfway across is (${p.$1} + ${p.$3}) ÷ 2 = $mid, and the row number stays ${p.$2}.', 'The halfway point is $ans.'], hint: hint));
  }
  return out;
}

// Spatial: Metric conversions. 14 drills.
List<MathExercise> _metricX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Remember how many small units make one big unit.';
  // Shape A: two step conversion, metres to millimetres.
  for (final p in [2, 5, 3]) {
    final i = 'x5metric${++n}';
    final v = (p * 1000).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Metric conversions', q: 'How many millimetres are in $p metres?', v: v, deltas: const [100, -100, 10, -10, 1000], steps: ['1 metre is 100 centimetres and each centimetre is 10 millimetres, so 1 metre is 1000 millimetres.', '$p × 1000 = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form.
  for (final p in [(4500, 'grams', 'kilograms', 1000), (280, 'centimetres', 'metres', 100), (7500, 'millilitres', 'litres', 1000), (620, 'millimetres', 'centimetres', 10)]) {
    final i = 'x5metric${++n}';
    final v = p.$1 / p.$4;
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Metric conversions', q: 'A measurement is ${p.$1} ${p.$2}. How many ${p.$3} is that?', v: v, deltas: const [1, -1, 10, -10, 100], steps: ['There are ${p.$4} ${p.$2} in one unit of ${p.$3}.', '${p.$1} ÷ ${p.$4} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: comparison form, answer is the greater amount in the smaller unit.
  for (final p in [(3, 'kilometres', 2500, 'metres'), (5, 'kilograms', 4500, 'grams'), (2, 'litres', 1800, 'millilitres')]) {
    final i = 'x5metric${++n}';
    final big = p.$1 * 1000;
    final v = (big > p.$3 ? big : p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Metric conversions', q: 'Which amount is greater, ${p.$1} ${p.$2} or ${p.$3} ${p.$4}? Give the greater amount in ${p.$4}.', v: v, deltas: const [100, -100, 500, -500, 10], steps: ['Convert ${p.$1} ${p.$2} into ${p.$4}: ${p.$1} × 1000 = $big.', 'Compare $big with ${p.$3}: the greater amount is ${fmtNum(v)} ${p.$4}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(4, 'metres', 'centimetres', 100, 40), (7, 'kilograms', 'grams', 1000, 700), (9, 'centimetres', 'millimetres', 10, 900), (6, 'kilometres', 'metres', 1000, 60)]) {
    final i = 'x5metric${++n}';
    final v = (p.$1 * p.$4).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Metric conversions', q: 'A student says ${p.$1} ${p.$2} is ${p.$5} ${p.$3}. What is the correct number of ${p.$3}?', v: v, deltas: const [100, -100, 10, -10, 1000], steps: ['1 unit of ${p.$2} is ${p.$4} ${p.$3}.', '${p.$1} × ${p.$4} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Spatial: Perimeter. 14 drills.
List<MathExercise> _perX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Add up all the sides.';
  const deltas = [2.0, -2.0, 4.0, -4.0, 10.0];
  // Shape A: missing side from a perimeter.
  for (final p in [(40, 12), (54, 15), (36, 10), (62, 18)]) {
    final i = 'x5per${++n}';
    final v = (p.$1 ~/ 2 - p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Perimeter', q: 'A rectangle has a perimeter of ${p.$1} cm and a length of ${p.$2} cm. What is its width in centimetres?', v: v, deltas: const [1, -1, 2, -2, 10], steps: ['Half the perimeter is ${p.$1} ÷ 2 = ${p.$1 ~/ 2}, which is one length plus one width.', '${p.$1 ~/ 2} $minus ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: square perimeter.
  for (final p in [11, 14, 19]) {
    final i = 'x5per${++n}';
    final v = (4 * p).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Perimeter', q: 'A square has sides of $p cm. What is its perimeter in centimetres?', v: v, deltas: deltas, steps: ['A square has four equal sides.', '4 × $p = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: triangle perimeter.
  for (final p in [(7, 9, 11), (12, 8, 15), (6, 10, 13)]) {
    final i = 'x5per${++n}';
    final v = (p.$1 + p.$2 + p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Perimeter', q: 'A triangle has sides of ${p.$1} cm, ${p.$2} cm, and ${p.$3} cm. What is its perimeter in centimetres?', v: v, deltas: deltas, steps: ['Add all three sides.', '${p.$1} + ${p.$2} + ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form for a rectangle.
  for (final p in [(13, 6), (17, 8), (9, 12), (15, 9)]) {
    final i = 'x5per${++n}';
    final v = (2 * (p.$1 + p.$2)).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Perimeter', q: 'A student says the perimeter of a rectangle ${p.$1} cm long and ${p.$2} cm wide is ${fmtNum(v - 4)} cm. What is the correct perimeter in centimetres?', v: v, deltas: deltas, steps: ['Add all four sides: ${p.$1} + ${p.$2} + ${p.$1} + ${p.$2}.', 'That adds to ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Spatial: Slides, flips, and turns. 14 drills, multiple choice.
List<MathExercise> _transX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'A slide moves the point. A flip mirrors it. A turn spins it.';
  // Shape A: name the move, answer is the new point after a flip style swap.
  for (final p in [(4, 7), (6, 3), (2, 9)]) {
    final i = 'x5trans${++n}';
    final ans = '(${p.$2}, ${p.$1})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Slides, flips, and turns', q: 'A point at (${p.$1}, ${p.$2}) is flipped over the diagonal line that swaps across and up. Where does it land?', v: 0, ans: ans, distractors: ['(${p.$1}, ${p.$2})', '(${p.$1 + 1}, ${p.$2})', '(${p.$2}, ${p.$1 + 2})'], steps: ['A flip over that diagonal swaps the two numbers.', '(${p.$1}, ${p.$2}) becomes $ans.'], hint: hint));
  }
  // Shape B: two slides in a row.
  for (final p in [(2, 3, 3, 2), (5, 6, 2, 3), (7, 1, 1, 4), (3, 8, 4, 1)]) {
    final i = 'x5trans${++n}';
    final ans = '(${p.$1 + p.$3}, ${p.$2 + p.$4})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Slides, flips, and turns', q: 'A point at (${p.$1}, ${p.$2}) is slid ${p.$3} squares to the right and then ${p.$4} squares up. Where does it land?', v: 0, ans: ans, distractors: ['(${p.$1 + p.$4}, ${p.$2 + p.$3})', '(${p.$1 + p.$3}, ${p.$2})', '(${p.$1}, ${p.$2 + p.$4})'], steps: ['The slide right adds ${p.$3} to the first number: ${p.$1} + ${p.$3} = ${p.$1 + p.$3}.', 'The slide up adds ${p.$4} to the second number: ${p.$2} + ${p.$4} = ${p.$2 + p.$4}, giving $ans.'], hint: hint));
  }
  // Shape C: slide back, inverse form.
  for (final p in [(9, 5, 4), (8, 7, 3), (10, 4, 6)]) {
    final i = 'x5trans${++n}';
    final ans = '(${p.$1 - p.$3}, ${p.$2})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Slides, flips, and turns', q: 'A point lands at (${p.$1}, ${p.$2}) after sliding ${p.$3} squares to the right. Where did it start?', v: 0, ans: ans, distractors: ['(${p.$1 + p.$3}, ${p.$2})', '(${p.$1}, ${p.$2 + p.$3})', '(${p.$1 - p.$3}, ${p.$2 + p.$3})'], steps: ['Undo the slide by moving back ${p.$3} squares to the left.', '${p.$1} $minus ${p.$3} = ${p.$1 - p.$3}, and the second number stays ${p.$2}, giving $ans.'], hint: hint));
  }
  // Shape D: quarter turn of a point around the start corner.
  for (final p in [(5, 2), (3, 6), (7, 4), (2, 8)]) {
    final i = 'x5trans${++n}';
    final ans = '(${p.$2}, ${p.$1})';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Slides, flips, and turns', q: 'A point at (${p.$1}, ${p.$2}) is turned a quarter turn around the start corner of the grid, swapping its across and up distances. Where does it land?', v: 0, ans: ans, distractors: ['(${p.$1}, ${p.$2})', '(${p.$2 + 1}, ${p.$1})', '(${p.$1}, ${p.$2 + 1})'], steps: ['The turn swaps the across distance and the up distance.', '(${p.$1}, ${p.$2}) becomes $ans.'], hint: hint));
  }
  return out;
}
