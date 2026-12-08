// Grade 6 deepening drills, Ontario Mathematics 2020.
// Adds new question shapes to every grade 6 topic so each
// pool reaches at least 22 distinct questions with at least
// 4 distinct shapes. Answers are computed from the operands,
// never typed twice. All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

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
    grade: GradeLevel.six,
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

List<MathExercise> get grade6MoreDrills => [
      ..._likeTermsX(),
      ..._evalX6(),
      ..._growingX(),
      ..._ineqX6(),
      ..._patRulesX(),
      ..._eq2X(),
      ..._indepX(),
      ..._meanX6(),
      ..._medModeX(),
      ..._probFormsX(),
      ..._brokenLineX(),
      ..._goalsX(),
      ..._interestX(),
      ..._intAddX(),
      ..._compareX6(),
      ..._divFracX(),
      ..._divTenthsX(),
      ..._divDecX(),
      ..._divisX(),
      ..._fracOfX(),
      ..._fracUnlikeX(),
      ..._longDivX(),
      ..._mentalPctX(),
      ..._mult3X(),
      ..._multTenthsX(),
      ..._multDecX(),
      ..._multFracWholeX(),
      ..._primeX(),
      ..._ratiosX(),
      ..._roundX6(),
      ..._intSubX(),
      ..._unitRatesX(),
      ..._placeValX(),
      ..._areaParaX(),
      ..._areaTrapX(),
      ..._anglesX6(),
      ..._coordX6(),
      ..._quadX(),
      ..._surfAreaX(),
      ..._transX6(),
      ..._volumeX(),
    ];

// Algebra: Combining like terms. 17 drills, answers stay in
// coefficient and letter form like the existing drills.
List<MathExercise> _likeTermsX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Only add or subtract terms with the same letter.';
  void add(String q, int c, String letter, String work) {
    final i = 'x6lt${++n}';
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Combining like terms', q: q, v: 0, ans: '$c$letter', distractors: ['${c + 1}$letter', '${c - 1}$letter', '${c + 2}$letter'], steps: [work, 'The simplified form keeps the letter $letter.'], hint: hint));
  }

  // Shape A: add two terms.
  for (final p in [(4, 6, 'x'), (7, 5, 'a'), (3, 8, 'm'), (5, 9, 'y')]) {
    add('Simplify ${p.$1}${p.$3} + ${p.$2}${p.$3}.', p.$1 + p.$2, p.$3, 'Add the numbers in front of ${p.$3}: ${p.$1} + ${p.$2} = ${p.$1 + p.$2}.');
  }
  // Shape B: subtract two terms.
  for (final p in [(12, 5, 'n'), (14, 6, 'b'), (10, 3, 'p'), (15, 7, 'x')]) {
    add('Simplify ${p.$1}${p.$3} $minus ${p.$2}${p.$3}.', p.$1 - p.$2, p.$3, 'Subtract the numbers in front of ${p.$3}: ${p.$1} $minus ${p.$2} = ${p.$1 - p.$2}.');
  }
  // Shape C: three terms, add then subtract.
  for (final p in [(8, 3, 2, 'y'), (5, 4, 2, 'n'), (9, 2, 3, 'b')]) {
    add('Simplify ${p.$1}${p.$4} + ${p.$2}${p.$4} $minus ${p.$3}${p.$4}.', p.$1 + p.$2 - p.$3, p.$4, 'Work left to right: ${p.$1} + ${p.$2} $minus ${p.$3} = ${p.$1 + p.$2 - p.$3}.');
  }
  // Shape D: which expression is equal.
  for (final p in [(3, 4, 'm'), (5, 6, 'n'), (2, 7, 'a')]) {
    add('Which expression is equal to ${p.$1}${p.$3} + ${p.$2}${p.$3}?', p.$1 + p.$2, p.$3, 'Add the numbers in front of ${p.$3}: ${p.$1} + ${p.$2} = ${p.$1 + p.$2}.');
  }
  // Shape E: story form.
  for (final p in [(6, 4, 'x', 'Sam'), (3, 9, 'a', 'Maya'), (7, 2, 'm', 'Ben')]) {
    add('${p.$4} has ${p.$1}${p.$3} marbles in one bag and ${p.$2}${p.$3} marbles in another bag. How many marbles is that in all, written in simplest form?', p.$1 + p.$2, p.$3, 'Add the numbers in front of ${p.$3}: ${p.$1} + ${p.$2} = ${p.$1 + p.$2}.');
  }
  return out;
}

// Algebra: Evaluating expressions. 16 drills.
List<MathExercise> _evalX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Put the number in place of the letter first.';
  // Shape A: if form, a x plus b.
  for (final p in [(3, 6, 4), (4, 5, 7), (5, 3, 8), (6, 4, 3)]) {
    final i = 'x6ev${++n}';
    final v = (p.$1 * p.$2 + p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'If x = ${p.$2}, what is ${p.$1}x + ${p.$3}?', v: v, steps: ['Replace x with ${p.$2}: ${p.$1} × ${p.$2} + ${p.$3}.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2}, and ${p.$1 * p.$2} + ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, a x minus b.
  for (final p in [(5, 7, 6), (7, 4, 5), (4, 8, 9), (8, 3, 4)]) {
    final i = 'x6ev${++n}';
    final v = (p.$1 * p.$2 - p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'A worker packs ${p.$1} boxes with x apples in each box, then removes ${p.$3} apples. How many apples are left when x = ${p.$2}?', v: v, steps: ['The expression is ${p.$1}x $minus ${p.$3}. Replace x with ${p.$2}: ${p.$1} × ${p.$2} $minus ${p.$3}.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2}, and ${p.$1 * p.$2} $minus ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: error form.
  for (final p in [(2, 7, 9), (5, 6, 4), (3, 9, 6)]) {
    final i = 'x6ev${++n}';
    final v = (p.$1 * p.$2 + p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'A student says the value of ${p.$1}x + ${p.$3} when x = ${p.$2} is ${fmtNum(v + 5)}. What is the correct value?', v: v, steps: ['Replace x with ${p.$2}: ${p.$1} × ${p.$2} + ${p.$3}.', '${p.$1} × ${p.$2} = ${p.$1 * p.$2}, and ${p.$1 * p.$2} + ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: difference of two values.
  for (final p in [(3, 4, 8, 5), (4, 3, 7, 2), (2, 6, 10, 4)]) {
    final i = 'x6ev${++n}';
    final v = ((p.$1 * p.$3 + p.$4) - (p.$1 * p.$2 + p.$4)).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'How much greater is the value of ${p.$1}x + ${p.$4} when x = ${p.$3} than when x = ${p.$2}?', v: v, steps: ['When x = ${p.$3} the value is ${p.$1} × ${p.$3} + ${p.$4} = ${p.$1 * p.$3 + p.$4}. When x = ${p.$2} the value is ${p.$1} × ${p.$2} + ${p.$4} = ${p.$1 * p.$2 + p.$4}.', '${p.$1 * p.$3 + p.$4} $minus ${p.$1 * p.$2 + p.$4} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape E: inverse form, find x from a value.
  for (final p in [(3, 36), (7, 56)]) {
    final i = 'x6ev${++n}';
    final v = (p.$2 ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Evaluating expressions', q: 'The value of ${p.$1}x is ${p.$2}. What is the value of x?', v: v, steps: ['${p.$1}x = ${p.$2} means ${p.$1} times x is ${p.$2}.', '${p.$2} ÷ ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Algebra: Growing patterns. 16 drills.
List<MathExercise> _growingX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Find how much the pattern grows by each time.';
  // Shape A: missing middle term.
  for (final p in [(4, 5, 3), (6, 4, 4), (3, 7, 2), (8, 6, 5)]) {
    final i = 'x6gp${++n}';
    final start = p.$1, step = p.$2, pos = p.$3;
    final v = (start + step * (pos - 1)).toDouble();
    final seq = [for (var k = 0; k < 5; k++) k == pos - 1 ? '?' : '${start + step * k}'].join(', ');
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Growing patterns', q: 'What number is missing in this pattern? $seq', v: v, steps: ['Each number goes up by $step.', 'Count on from $start by ${step}s to fill the gap: the missing number is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: error form, next term.
  for (final p in [(5, 6), (9, 4), (2, 8), (12, 5)]) {
    final i = 'x6gp${++n}';
    final seq = [for (var k = 0; k < 4; k++) '${p.$1 + p.$2 * k}'].join(', ');
    final v = (p.$1 + p.$2 * 4).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Growing patterns', q: 'A student says the number after $seq is ${fmtNum(v + p.$2)}. What number really comes after $seq?', v: v, steps: ['Each number goes up by ${p.$2}.', 'The last number shown is ${p.$1 + p.$2 * 3}, and ${p.$1 + p.$2 * 3} + ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: term far ahead, words form.
  for (final p in [(4, 6, 9), (7, 3, 11), (5, 9, 7), (3, 11, 6)]) {
    final i = 'x6gp${++n}';
    final v = (p.$1 + p.$2 * (p.$3 - 1)).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Growing patterns', q: 'A pattern starts at ${p.$1} and adds ${p.$2} each time. What is the ${ordinal(p.$3)} number in the pattern?', v: v, steps: ['Start at ${p.$1} and add ${p.$2} a total of ${p.$3 - 1} times.', '${p.$1} + ${p.$2} × ${p.$3 - 1} = ${p.$1} + ${p.$2 * (p.$3 - 1)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: story form, growing plant.
  for (final p in [(6, 3, 8), (9, 2, 10), (5, 4, 7), (12, 5, 6)]) {
    final i = 'x6gp${++n}';
    final v = (p.$1 + p.$2 * p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Growing patterns', q: 'A plant is ${p.$1} cm tall and grows ${p.$2} cm each week. How tall is it after ${p.$3} weeks, in centimetres?', v: v, steps: ['In ${p.$3} weeks it grows ${p.$2} × ${p.$3} = ${p.$2 * p.$3} cm.', '${p.$1} + ${p.$2 * p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Algebra: Inequalities. 16 drills. Each question asks for one
// unique whole number, so the typed answer is exact.
List<MathExercise> _ineqX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Try the number in the inequality and check both sides.';
  // Shape A: greatest whole number, x plus a less than b.
  for (final p in [(5, 14), (7, 19), (4, 12), (8, 23)]) {
    final i = 'x6in${++n}';
    final v = (p.$2 - p.$1 - 1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the greatest whole number that makes x + ${p.$1} < ${p.$2} true?', v: v, steps: ['x + ${p.$1} must stay below ${p.$2}, so x must stay below ${p.$2 - p.$1}.', 'The greatest whole number below ${p.$2 - p.$1} is ${fmtNum(v)}, and ${fmtNum(v)} + ${p.$1} = ${fmtNum(v + p.$1)}, which is less than ${p.$2}.'], hint: hint));
  }
  // Shape B: smallest whole number, x minus a greater than b.
  for (final p in [(3, 8), (5, 7), (6, 9), (4, 12)]) {
    final i = 'x6in${++n}';
    final v = (p.$2 + p.$1 + 1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the smallest whole number that makes x $minus ${p.$1} > ${p.$2} true?', v: v, steps: ['x $minus ${p.$1} must pass ${p.$2}, so x must pass ${p.$2 + p.$1}.', 'The smallest whole number past ${p.$2 + p.$1} is ${fmtNum(v)}, and ${fmtNum(v)} $minus ${p.$1} = ${fmtNum(v - p.$1)}, which is greater than ${p.$2}.'], hint: hint));
  }
  // Shape C: greatest whole number, a x less than b.
  for (final p in [(3, 25), (5, 47), (6, 55), (4, 34)]) {
    final i = 'x6in${++n}';
    final v = ((p.$2 - 1) ~/ p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the greatest whole number that makes ${p.$1}x < ${p.$2} true?', v: v, steps: ['Try ${fmtNum(v)}: ${p.$1} × ${fmtNum(v)} = ${fmtNum(v * p.$1)}, which is less than ${p.$2}.', 'Try ${fmtNum(v + 1)}: ${p.$1} × ${fmtNum(v + 1)} = ${fmtNum((v + 1) * p.$1)}, which is not less than ${p.$2}.'], hint: hint));
  }
  // Shape D: smallest whole number, a x greater than b.
  for (final p in [(3, 17), (4, 26), (5, 33), (2, 19)]) {
    final i = 'x6in${++n}';
    final v = (p.$2 ~/ p.$1 + 1).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Inequalities', q: 'What is the smallest whole number that makes ${p.$1}x > ${p.$2} true?', v: v, steps: ['Try ${fmtNum(v)}: ${p.$1} × ${fmtNum(v)} = ${fmtNum(v * p.$1)}, which is greater than ${p.$2}.', 'Try ${fmtNum(v - 1)}: ${p.$1} × ${fmtNum(v - 1)} = ${fmtNum((v - 1) * p.$1)}, which is not greater than ${p.$2}.'], hint: hint));
  }
  return out;
}

// Algebra: Pattern rules with equations. 16 drills.
List<MathExercise> _patRulesX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Count how many steps there are from the first term.';
  // Shape A: nth term, same form as existing with new numbers.
  for (final p in [(5, 4, 9), (3, 7, 8), (9, 2, 11), (4, 6, 7)]) {
    final i = 'x6pr${++n}';
    final v = (p.$1 + (p.$3 - 1) * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Pattern rules with equations', q: 'A pattern grows by ${p.$2} each time. The first term is ${p.$1}. What is the ${ordinal(p.$3)} term?', v: v, steps: ['The nth term is ${p.$1} + (n $minus 1) × ${p.$2}.', 'For the ${ordinal(p.$3)} term: ${p.$1} + ${p.$3 - 1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: inverse form, find the first term.
  for (final p in [(6, 3, 8), (4, 5, 7), (8, 2, 9), (3, 8, 6)]) {
    final i = 'x6pr${++n}';
    final term = p.$1 + (p.$3 - 1) * p.$2;
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Pattern rules with equations', q: 'A pattern grows by ${p.$2} each time. The ${ordinal(p.$3)} term is $term. What is the first term?', v: p.$1.toDouble(), steps: ['From the first term to the ${ordinal(p.$3)} term there are ${p.$3 - 1} steps of ${p.$2}, adding ${p.$2 * (p.$3 - 1)} in all.', '$term $minus ${p.$2 * (p.$3 - 1)} = ${p.$1}.'], hint: hint));
  }
  // Shape C: find the term position.
  for (final p in [(5, 3, 9), (2, 7, 6), (9, 4, 8), (6, 5, 11)]) {
    final i = 'x6pr${++n}';
    final term = p.$1 + (p.$3 - 1) * p.$2;
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Pattern rules with equations', q: 'A pattern starts at ${p.$1} and grows by ${p.$2} each time. The number $term is which term in the pattern? Give the term number.', v: p.$3.toDouble(), steps: ['$term $minus ${p.$1} = ${term - p.$1}, and ${term - p.$1} ÷ ${p.$2} = ${p.$3 - 1} steps after the first term.', 'The first term plus ${p.$3 - 1} steps is term ${p.$3}.'], hint: hint));
  }
  // Shape D: story form.
  for (final p in [(7, 4, 9, 'Maya'), (3, 6, 10, 'Liam'), (11, 3, 7, 'Ava'), (5, 8, 6, 'Noah')]) {
    final i = 'x6pr${++n}';
    final v = (p.$1 + (p.$3 - 1) * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Pattern rules with equations', q: '${p.$4} has ${p.$1} points in week 1 of a game and gains ${p.$2} points each week after that. How many points does ${p.$4} have in week ${p.$3}?', v: v, steps: ['From week 1 to week ${p.$3} there are ${p.$3 - 1} gains of ${p.$2}.', '${p.$1} + ${p.$3 - 1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Algebra: Two step equations. 16 drills.
List<MathExercise> _eq2X() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Undo the addition or subtraction first, then undo the multiplication.';
  // Shape A: a x plus b equals c.
  for (final p in [(3, 5, 4), (4, 6, 3), (5, 4, 6), (2, 8, 9)]) {
    final i = 'x6eq${++n}';
    final c = p.$1 * p.$2 + p.$3;
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Two step equations', q: 'Solve for x. ${p.$1}x + ${p.$3} = $c', v: p.$2.toDouble(), steps: ['Subtract ${p.$3} from both sides: ${p.$1}x = ${c - p.$3}.', 'Divide both sides by ${p.$1}: x = ${p.$2}.'], hint: hint));
  }
  // Shape B: a x minus b equals c.
  for (final p in [(3, 6, 5), (5, 3, 7), (4, 7, 2), (6, 4, 4)]) {
    final i = 'x6eq${++n}';
    final c = p.$1 * p.$2 - p.$3;
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Two step equations', q: 'Solve for x. ${p.$1}x $minus ${p.$3} = $c', v: p.$2.toDouble(), steps: ['Add ${p.$3} to both sides: ${p.$1}x = ${c + p.$3}.', 'Divide both sides by ${p.$1}: x = ${p.$2}.'], hint: hint));
  }
  // Shape C: missing number form.
  for (final p in [(4, 7, 5), (3, 9, 4), (6, 5, 6), (5, 8, 3)]) {
    final i = 'x6eq${++n}';
    final c = p.$1 * p.$2 + p.$3;
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Two step equations', q: 'What number belongs in the blank? ${p.$1} × ___ + ${p.$3} = $c', v: p.$2.toDouble(), steps: ['Take away ${p.$3}: $c $minus ${p.$3} = ${c - p.$3}.', 'Divide by ${p.$1}: ${c - p.$3} ÷ ${p.$1} = ${p.$2}.'], hint: hint));
  }
  // Shape D: story form.
  for (final p in [(6, 4, 5, 'Liam'), (8, 3, 4, 'Sara'), (5, 6, 7, 'Ben'), (9, 2, 6, 'Gia')]) {
    final i = 'x6eq${++n}';
    final c = p.$1 * p.$2 + p.$3;
    out.add(_x(id: i, strand: Strand.algebra, topic: 'Two step equations', q: '${p.$4} buys some shirts at \$${p.$1} each and pays a \$${p.$3} delivery fee. The total cost is \$$c. How many shirts did ${p.$4} buy?', v: p.$2.toDouble(), steps: ['Take away the fee: \$$c $minus \$${p.$3} = \$${c - p.$3} spent on shirts.', 'Divide by the price of one shirt: \$${c - p.$3} ÷ \$${p.$1} = ${p.$2}.'], hint: hint));
  }
  return out;
}

// Data: Independent events. 16 drills, fraction answers.
List<MathExercise> _indepX() {
  const items = [
    // Shape A: coin and die.
    ('A coin is flipped and a die is rolled. What is the probability of tails and a 5?', '1/12', 'The chance of tails is 1/2.', 'The chance of a 5 is 1/6.', '1/2 × 1/6 = 1/12.'),
    ('A coin is flipped and a die is rolled. What is the probability of heads and an odd number?', '1/4', 'The chance of heads is 1/2.', 'The chance of an odd number is 3/6, or 1/2.', '1/2 × 1/2 = 1/4.'),
    ('A die is rolled and a coin is flipped. What is the probability of an even number and tails?', '1/4', 'The chance of an even number is 3/6, or 1/2.', 'The chance of tails is 1/2.', '1/2 × 1/2 = 1/4.'),
    ('A coin is flipped and a die is rolled. What is the probability of heads and a number greater than 4?', '1/6', 'The chance of heads is 1/2.', 'The chance of a number greater than 4 is 2/6, or 1/3.', '1/2 × 1/3 = 1/6.'),
    // Shape B: two coins or two dice.
    ('Two coins are flipped. What is the probability of two heads?', '1/4', 'The chance of heads is 1/2.', 'The two flips do not affect each other, so multiply.', '1/2 × 1/2 = 1/4.'),
    ('Two dice are rolled. What is the probability of rolling a 4 on both?', '1/36', 'The chance of a 4 is 1/6.', 'The two rolls do not affect each other, so multiply.', '1/6 × 1/6 = 1/36.'),
    ('Two dice are rolled. What is the probability of rolling an even number on both?', '1/4', 'The chance of an even number is 3/6, or 1/2.', 'The two rolls do not affect each other, so multiply.', '1/2 × 1/2 = 1/4.'),
    ('A spinner has 4 equal parts with 1 green part. The spinner is spun twice. What is the probability of green both times?', '1/16', 'The chance of green is 1/4.', 'The two spins do not affect each other, so multiply.', '1/4 × 1/4 = 1/16.'),
    // Shape C: picking with replacement.
    ('A bag has 4 red marbles and 4 blue marbles. A marble is picked, put back, and picked again. What is the probability of red both times?', '1/4', 'The chance of red is 4/8, or 1/2.', 'The marble is put back, so the chance stays the same.', '1/2 × 1/2 = 1/4.'),
    ('A bag has 2 red marbles and 4 blue marbles. A marble is picked, put back, and picked again. What is the probability of red both times?', '1/9', 'The chance of red is 2/6, or 1/3.', 'The marble is put back, so the chance stays the same.', '1/3 × 1/3 = 1/9.'),
    ('A jar has 3 red counters and 1 blue counter. A counter is picked, put back, and picked again. What is the probability of red both times?', '9/16', 'The chance of red is 3/4.', 'The counter is put back, so the chance stays the same.', '3/4 × 3/4 = 9/16.'),
    ('A bag has 5 red marbles and 5 yellow marbles. A marble is picked, put back, and picked again. What is the probability of yellow both times?', '1/4', 'The chance of yellow is 5/10, or 1/2.', 'The marble is put back, so the chance stays the same.', '1/2 × 1/2 = 1/4.'),
    // Shape D: spinner with a coin or a die.
    ('A spinner has 6 equal parts with 1 red part. A coin is flipped. What is the probability of red and heads?', '1/12', 'The chance of red is 1/6.', 'The chance of heads is 1/2.', '1/6 × 1/2 = 1/12.'),
    ('A spinner has 5 equal parts with 1 blue part. A die is rolled. What is the probability of blue and a 3?', '1/30', 'The chance of blue is 1/5.', 'The chance of a 3 is 1/6.', '1/5 × 1/6 = 1/30.'),
    ('A die is rolled and a spinner with 8 equal parts and 1 yellow part is spun. What is the probability of a 2 and yellow?', '1/48', 'The chance of a 2 is 1/6.', 'The chance of yellow is 1/8.', '1/6 × 1/8 = 1/48.'),
    ('Two coins are flipped and a die is rolled. What is the probability of two heads and a 2?', '1/24', 'The chance of two heads is 1/2 × 1/2 = 1/4.', 'The chance of a 2 is 1/6.', '1/4 × 1/6 = 1/24.'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      _x(
        id: 'x6ie${i + 1}',
        strand: Strand.data,
        topic: 'Independent events',
        q: items[i].$1,
        v: 0,
        ans: items[i].$2,
        distractors: ['1/2', '1/3', '1/4', '1/6', '1/8', '1/12', '1/16', '1/18', '1/24', '1/30', '1/36', '1/48', '1/9', '9/16'].where((s) => s != items[i].$2).take(3).toList(),
        steps: [items[i].$3, items[i].$4, items[i].$5],
        hint: 'Multiply the chances together when the events are independent.',
      ),
  ];
}

// Data: Mean average. 16 drills.
List<MathExercise> _meanX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Add them all up, then divide by how many there are.';
  double meanOf(List<int> xs) => xs.reduce((a, b) => a + b) / xs.length;
  // Shape A: plain mean.
  for (final xs in [[6, 9, 12, 13], [7, 11, 13, 17], [14, 18, 22, 26, 30], [3, 5, 8, 9, 10]]) {
    final i = 'x6mean${++n}';
    final v = meanOf(xs);
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean average', q: 'What is the mean of ${xs.join(', ')}?', v: v, steps: ['Add all the numbers: ${xs.join(' + ')} = ${xs.reduce((a, b) => a + b)}.', 'Divide by how many numbers there are: ${xs.reduce((a, b) => a + b)} ÷ ${xs.length} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: missing fourth number.
  for (final p in [([8, 12, 16], 14), ([5, 9, 13], 11), ([10, 15, 20], 18), ([4, 7, 10], 9)]) {
    final i = 'x6mean${++n}';
    final total = p.$2 * 4;
    final v = (total - p.$1.reduce((a, b) => a + b)).toDouble();
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean average', q: 'The mean of ${p.$1.join(', ')} and a fourth number is ${p.$2}. What is the fourth number?', v: v, steps: ['Four numbers with a mean of ${p.$2} add to 4 × ${p.$2} = $total.', 'The three known numbers add to ${p.$1.reduce((a, b) => a + b)}, and $total $minus ${p.$1.reduce((a, b) => a + b)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, quiz scores.
  for (final p in [([15, 17, 19, 21], 'Emma'), ([8, 12, 14, 18], 'Ben'), ([20, 22, 24, 26], 'Sofia'), ([6, 10, 14, 18, 22], 'Jay')]) {
    final i = 'x6mean${++n}';
    final v = meanOf(p.$1);
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean average', q: '${p.$2} scored ${p.$1.join(', ')} on quizzes. What is the mean score?', v: v, steps: ['Add all the scores: ${p.$1.join(' + ')} = ${p.$1.reduce((a, b) => a + b)}.', 'Divide by how many quizzes there are: ${p.$1.reduce((a, b) => a + b)} ÷ ${p.$1.length} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: difference of two means.
  for (final p in [([10, 20, 30], [5, 10, 15]), ([12, 16, 20, 24], [6, 8, 10, 12]), ([25, 35], [10, 20]), ([4, 8, 12, 16], [2, 4, 6, 8])]) {
    final i = 'x6mean${++n}';
    final v = meanOf(p.$1) - meanOf(p.$2);
    out.add(_x(id: i, strand: Strand.data, topic: 'Mean average', q: 'How much greater is the mean of ${p.$1.join(', ')} than the mean of ${p.$2.join(', ')}?', v: v, steps: ['The first mean is ${p.$1.reduce((a, b) => a + b)} ÷ ${p.$1.length} = ${fmtNum(meanOf(p.$1))}. The second mean is ${p.$2.reduce((a, b) => a + b)} ÷ ${p.$2.length} = ${fmtNum(meanOf(p.$2))}.', '${fmtNum(meanOf(p.$1))} $minus ${fmtNum(meanOf(p.$2))} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Data: Median and mode. 16 drills.
List<MathExercise> _medModeX() {
  final out = <MathExercise>[];
  var n = 0;
  double medianOf(List<int> xs) {
    final s = [...xs]..sort();
    final mid = s.length ~/ 2;
    return s.length.isOdd ? s[mid].toDouble() : (s[mid - 1] + s[mid]) / 2;
  }

  // Shape A: median of five numbers.
  for (final xs in [[4, 7, 10, 13, 16], [5, 9, 14, 18, 22], [12, 15, 21, 27, 30], [2, 6, 11, 15, 19]]) {
    final i = 'x6mm${++n}';
    final v = medianOf(xs);
    out.add(_x(id: i, strand: Strand.data, topic: 'Median and mode', q: 'What is the median of these numbers? ${xs.join(', ')}', v: v, steps: ['Order the numbers: ${[...xs]..sort()}.', 'The middle number is ${fmtNum(v)}.'], hint: 'The median is the middle number when they are in order.'));
  }
  // Shape B: median of an even count of numbers.
  for (final xs in [[3, 8, 11, 14], [6, 10, 15, 19], [4, 9, 13, 18, 22, 26], [7, 12, 16, 21]]) {
    final i = 'x6mm${++n}';
    final v = medianOf(xs);
    final s = [...xs]..sort();
    out.add(_x(id: i, strand: Strand.data, topic: 'Median and mode', q: 'What is the median of these numbers? ${xs.join(', ')}', v: v, steps: ['Order the numbers: $s.', 'The two middle numbers are ${s[s.length ~/ 2 - 1]} and ${s[s.length ~/ 2]}, so the median is (${s[s.length ~/ 2 - 1]} + ${s[s.length ~/ 2]}) ÷ 2 = ${fmtNum(v)}.'], hint: 'With an even count, the median is halfway between the two middle numbers.'));
  }
  // Shape C: mode.
  for (final p in [([5, 5, 8, 8, 8, 11], 8), ([3, 6, 6, 9, 9, 9], 9), ([12, 12, 15, 15, 15, 18], 15), ([7, 7, 7, 10, 13, 13], 7)]) {
    final i = 'x6mm${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Median and mode', q: 'What is the mode of these numbers? ${p.$1.join(', ')}', v: p.$2.toDouble(), steps: ['Count how often each number appears.', '${p.$2} appears three times, more than any other number.'], hint: 'The mode is the number that appears most often.'));
  }
  // Shape D: story form.
  for (final p in [([9, 11, 13, 15, 17], 'ages'), ([20, 24, 28, 32, 36], 'ages')]) {
    final i = 'x6mm${++n}';
    final v = medianOf(p.$1);
    out.add(_x(id: i, strand: Strand.data, topic: 'Median and mode', q: 'The ${p.$2} of five friends are ${p.$1.join(', ')}. What is the median age?', v: v, steps: ['Order the numbers: ${[...p.$1]..sort()}.', 'The middle number is ${fmtNum(v)}.'], hint: 'The median is the middle number when they are in order.'));
  }
  for (final p in [([6, 6, 7, 8, 8, 8], 8), ([9, 10, 10, 10, 11, 12], 10)]) {
    final i = 'x6mm${++n}';
    out.add(_x(id: i, strand: Strand.data, topic: 'Median and mode', q: 'A class lists shoe sizes: ${p.$1.join(', ')}. What is the mode shoe size?', v: p.$2.toDouble(), steps: ['Count how often each size appears.', 'Size ${p.$2} appears three times, more than any other size.'], hint: 'The mode is the number that appears most often.'));
  }
  return out;
}

// Data: Probability as a fraction, decimal, or percent. 16 drills.
List<MathExercise> _probFormsX() {
  const items = [
    // Shape A: as a percent.
    ('A bag has 5 red marbles and 15 blue marbles. What is the probability of picking a red marble, as a percent?', '25%', 25.0, ['25%', '20%', '5%', '50%'], 'There are 5 red marbles out of 20 in all.', '5 ÷ 20 = 0.25.', 'As a percent that is 25%.'),
    ('A spinner has 8 equal parts and 6 of them are blue. What is the probability of landing on blue, as a percent?', '75%', 75.0, ['75%', '60%', '25%', '6%'], 'There are 6 blue parts out of 8 in all.', '6 ÷ 8 = 0.75.', 'As a percent that is 75%.'),
    ('A raffle has 60 tickets and 18 of them win a prize. What is the probability of winning, as a percent?', '30%', 30.0, ['30%', '18%', '25%', '60%'], 'There are 18 winning tickets out of 60 in all.', '18 ÷ 60 = 0.3.', 'As a percent that is 30%.'),
    ('A class has 36 students and 9 of them wear glasses. What is the probability that a student picked at random wears glasses, as a percent?', '25%', 25.0, ['25%', '9%', '40%', '20%'], 'There are 9 students with glasses out of 36 in all.', '9 ÷ 36 = 0.25.', 'As a percent that is 25%.'),
    // Shape B: as a decimal.
    ('A spinner has 8 equal parts and 3 of them are gold. What is the probability of landing on gold, as a decimal?', '0.375', 0.375, ['0.375', '0.3', '0.8', '0.125'], 'There are 3 gold parts out of 8 in all.', '3 ÷ 8 = 0.375.', 'As a decimal that is 0.375.'),
    ('A bag has 7 red marbles out of 10 in all. What is the probability of picking a red marble, as a decimal?', '0.7', 0.7, ['0.7', '0.07', '0.3', '0.17'], 'There are 7 red marbles out of 10 in all.', '7 ÷ 10 = 0.7.', 'As a decimal that is 0.7.'),
    ('A spinner is divided into 5 equal parts and 4 of them are green. What is the probability of landing on green, as a decimal?', '0.8', 0.8, ['0.8', '0.4', '0.5', '0.08'], 'There are 4 green parts out of 5 in all.', '4 ÷ 5 = 0.8.', 'As a decimal that is 0.8.'),
    ('A bag has 1 green marble out of 4 in all. What is the probability of picking a green marble, as a decimal?', '0.25', 0.25, ['0.25', '0.4', '0.14', '0.5'], 'There is 1 green marble out of 4 in all.', '1 ÷ 4 = 0.25.', 'As a decimal that is 0.25.'),
    // Shape C: two outcomes together.
    ('A spinner has 10 equal parts. Four parts are red and 3 parts are blue. What is the probability of landing on red or blue, as a decimal?', '0.7', 0.7, ['0.7', '0.4', '0.3', '0.07'], 'Red or blue covers 4 + 3 = 7 parts out of 10.', '7 ÷ 10 = 0.7.', 'As a decimal that is 0.7.'),
    ('A bag has 3 red marbles, 2 blue marbles, and 5 green marbles. What is the probability of picking a red or a blue marble, as a percent?', '50%', 50.0, ['50%', '30%', '20%', '5%'], 'Red or blue covers 3 + 2 = 5 marbles out of 10.', '5 ÷ 10 = 0.5.', 'As a percent that is 50%.'),
    ('A spinner has 8 equal parts. Two parts are red and 2 parts are blue. What is the probability of landing on red or blue, as a decimal?', '0.5', 0.5, ['0.5', '0.25', '0.4', '0.05'], 'Red or blue covers 2 + 2 = 4 parts out of 8.', '4 ÷ 8 = 0.5.', 'As a decimal that is 0.5.'),
    ('A bag has 5 red marbles, 3 blue marbles, and 12 green marbles. What is the probability of picking a red or a blue marble, as a percent?', '40%', 40.0, ['40%', '25%', '15%', '8%'], 'Red or blue covers 5 + 3 = 8 marbles out of 20.', '8 ÷ 20 = 0.4.', 'As a percent that is 40%.'),
    // Shape D: error form.
    ('A student says the probability of picking a red marble from a bag with 3 red marbles and 7 blue marbles is 20%. What is the correct probability, as a percent?', '30%', 30.0, ['30%', '20%', '3%', '70%'], 'There are 3 red marbles out of 10 in all.', '3 ÷ 10 = 0.3.', 'As a percent that is 30%.'),
    ('A student says the probability of landing on one part of a spinner with 4 equal parts is 0.4. What is the correct probability, as a decimal?', '0.25', 0.25, ['0.25', '0.4', '0.04', '0.5'], 'There is 1 winning part out of 4 in all.', '1 ÷ 4 = 0.25.', 'As a decimal that is 0.25.'),
    ('A student says the probability of picking a red marble from a bag with 2 red marbles out of 5 in all is 0.2. What is the correct probability, as a decimal?', '0.4', 0.4, ['0.4', '0.2', '0.04', '0.5'], 'There are 2 red marbles out of 5 in all.', '2 ÷ 5 = 0.4.', 'As a decimal that is 0.4.'),
    ('A student says the probability of landing on 7 parts of a spinner with 10 equal parts is 7%. What is the correct probability, as a percent?', '70%', 70.0, ['70%', '7%', '30%', '17%'], 'There are 7 winning parts out of 10 in all.', '7 ÷ 10 = 0.7.', 'As a percent that is 70%.'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      _x(
        id: 'x6pb${i + 1}',
        strand: Strand.data,
        topic: 'Probability as a fraction, decimal, or percent',
        q: items[i].$1,
        v: items[i].$3,
        ans: items[i].$2,
        distractors: items[i].$4.sublist(1),
        steps: [items[i].$5, items[i].$6, items[i].$7],
        hint: 'Probability is the winning outcomes divided by all outcomes.',
      ),
  ];
}

// Data: Reading a broken line graph. 16 drills in four new
// data sets.
List<MathExercise> _brokenLineX() {
  const sets = [
    ('A broken line graph shows the number of books read each month: January 6, February 9, March 7, April 12, May 10.', [
      ('How many books were read in March?', 7.0, 'Find March on the graph.', 'The point sits at 7.'),
      ('How many more books were read in April than in January?', 6.0, 'April was 12 and January was 6.', '12 $minus 6 = 6.'),
      ('How much did the number of books rise from January to February?', 3.0, 'January was 6 and February was 9.', '9 $minus 6 = 3.'),
      ('How many books were read in January and May together?', 16.0, 'January was 6 and May was 10.', '6 + 10 = 16.'),
    ]),
    ('A broken line graph shows the rainfall in millimetres each day: Monday 4, Tuesday 9, Wednesday 6, Thursday 11, Friday 5.', [
      ('How many millimetres of rain fell on Wednesday?', 6.0, 'Find Wednesday on the graph.', 'The point sits at 6.'),
      ('How much did the rainfall fall from Thursday to Friday?', 6.0, 'Thursday was 11 and Friday was 5.', '11 $minus 5 = 6.'),
      ('How much more rain fell on the wettest day than on the driest day?', 7.0, 'The wettest day was Thursday with 11 and the driest was Monday with 4.', '11 $minus 4 = 7.'),
      ('How much more rain fell on Tuesday than on Friday?', 4.0, 'Tuesday was 9 and Friday was 5.', '9 $minus 5 = 4.'),
    ]),
    ('A broken line graph shows the height of a plant in centimetres each week: Week 1 is 5, Week 2 is 8, Week 3 is 14, Week 4 is 17, Week 5 is 23.', [
      ('How tall was the plant in Week 4, in centimetres?', 17.0, 'Find Week 4 on the graph.', 'The point sits at 17.'),
      ('How much did the plant grow from Week 2 to Week 3?', 6.0, 'Week 2 was 8 and Week 3 was 14.', '14 $minus 8 = 6.'),
      ('How much did the plant grow from Week 1 to Week 5?', 18.0, 'Week 1 was 5 and Week 5 was 23.', '23 $minus 5 = 18.'),
      ('How much did the plant grow from Week 3 to Week 4?', 3.0, 'Week 3 was 14 and Week 4 was 17.', '17 $minus 14 = 3.'),
    ]),
    ('A broken line graph shows the number of visitors to a library each day: Monday 25, Tuesday 30, Wednesday 22, Thursday 35, Friday 48.', [
      ('How many visitors came on Thursday?', 35.0, 'Find Thursday on the graph.', 'The point sits at 35.'),
      ('How much did the number of visitors fall from Tuesday to Wednesday?', 8.0, 'Tuesday was 30 and Wednesday was 22.', '30 $minus 22 = 8.'),
      ('How much did the number of visitors rise from Wednesday to Friday?', 26.0, 'Wednesday was 22 and Friday was 48.', '48 $minus 22 = 26.'),
      ('How many more visitors came on Friday than on Monday?', 23.0, 'Friday was 48 and Monday was 25.', '48 $minus 25 = 23.'),
    ]),
  ];
  final out = <MathExercise>[];
  var n = 0;
  for (final set in sets) {
    for (final item in set.$2) {
      final i = 'x6bl${++n}';
      out.add(_x(id: i, strand: Strand.data, topic: 'Reading a broken line graph', q: '${set.$1} ${item.$1}', v: item.$2, steps: [item.$3, item.$4], hint: 'Read the value for each day first.'));
    }
  }
  return out;
}

// Financial: Saving goals. 16 drills.
List<MathExercise> _goalsX() {
  const items = [
    ('Ana wants to save \$320 in 8 weeks. How much must she save each week?', '\$40', 40.0, ['\$40', '\$32', '\$48', '\$36'], 'Divide the total by the number of weeks.', '\$320 ÷ 8 = \$40.'),
    ('Jay wants to save \$150 in 6 weeks. How much must he save each week?', '\$25', 25.0, ['\$25', '\$30', '\$20', '\$15'], 'Divide the total by the number of weeks.', '\$150 ÷ 6 = \$25.'),
    ('Kim wants to save \$420 in 7 weeks. How much must she save each week?', '\$60', 60.0, ['\$60', '\$70', '\$42', '\$50'], 'Divide the total by the number of weeks.', '\$420 ÷ 7 = \$60.'),
    ('Lou wants to save \$270 in 9 weeks. How much must he save each week?', '\$30', 30.0, ['\$30', '\$27', '\$45', '\$24'], 'Divide the total by the number of weeks.', '\$270 ÷ 9 = \$30.'),
    ('A skateboard costs \$180. Ben saves \$15 a week. How many weeks until he can buy it?', '12', 12.0, ['12', '10', '15', '9'], 'Divide the cost by the weekly savings.', '\$180 ÷ \$15 = 12.'),
    ('Headphones cost \$96. Gia saves \$12 a week. How many weeks until she can buy them?', '8', 8.0, ['8', '6', '12', '9'], 'Divide the cost by the weekly savings.', '\$96 ÷ \$12 = 8.'),
    ('A jacket costs \$200. Dan saves \$25 a week. How many weeks until he can buy it?', '8', 8.0, ['8', '10', '5', '12'], 'Divide the cost by the weekly savings.', '\$200 ÷ \$25 = 8.'),
    ('A tablet costs \$175. Eve saves \$25 a week. How many weeks until she can buy it?', '7', 7.0, ['7', '5', '25', '9'], 'Divide the cost by the weekly savings.', '\$175 ÷ \$25 = 7.'),
    ('Mia needs \$450 for a laptop. She has \$175 saved. How much more does she need?', '\$275', 275.0, ['\$275', '\$175', '\$625', '\$225'], 'Subtract what she has from what she needs.', '\$450 $minus \$175 = \$275.'),
    ('Noah needs \$600 for a trip. He has \$240 saved. How much more does he need?', '\$360', 360.0, ['\$360', '\$240', '\$840', '\$300'], 'Subtract what he has from what he needs.', '\$600 $minus \$240 = \$360.'),
    ('Pam needs \$280 for a bike. She has \$95 saved. How much more does she need?', '\$185', 185.0, ['\$185', '\$95', '\$375', '\$150'], 'Subtract what she has from what she needs.', '\$280 $minus \$95 = \$185.'),
    ('Sam needs \$520 for a course. He has \$310 saved. How much more does he need?', '\$210', 210.0, ['\$210', '\$310', '\$830', '\$250'], 'Subtract what he has from what he needs.', '\$520 $minus \$310 = \$210.'),
    ('A music club charges a \$25 fee plus \$6 a month. How much does a year cost?', '\$97', 97.0, ['\$97', '\$72', '\$100', '\$31'], 'Twelve months cost 12 × \$6 = \$72.', 'Add the fee: \$72 + \$25 = \$97.'),
    ('A sports club charges a \$30 fee plus \$9 a month. How much does a year cost?', '\$138', 138.0, ['\$138', '\$108', '\$120', '\$39'], 'Twelve months cost 12 × \$9 = \$108.', 'Add the fee: \$108 + \$30 = \$138.'),
    ('An art club charges a \$12 fee plus \$11 a month. How much does a year cost?', '\$144', 144.0, ['\$144', '\$132', '\$123', '\$150'], 'Twelve months cost 12 × \$11 = \$132.', 'Add the fee: \$132 + \$12 = \$144.'),
    ('A swim club charges an \$18 fee plus \$7 a month. How much does a year cost?', '\$102', 102.0, ['\$102', '\$84', '\$25', '\$96'], 'Twelve months cost 12 × \$7 = \$84.', 'Add the fee: \$84 + \$18 = \$102.'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      _x(
        id: 'x6goal${i + 1}',
        strand: Strand.financial,
        topic: 'Saving goals',
        q: items[i].$1,
        v: items[i].$3,
        ans: items[i].$2,
        distractors: items[i].$4.sublist(1),
        steps: [items[i].$5, items[i].$6],
        hint: 'Work out what happens each week or month first.',
      ),
  ];
}

// Financial: Simple interest. 16 drills, money answers.
List<MathExercise> _interestX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Turn the percent into a decimal first.';
  void add(String q, double v, List<String> steps) {
    final i = 'x6int${++n}';
    out.add(_x(id: i, strand: Strand.financial, topic: 'Simple interest', q: q, v: v, ans: '\$${fmtNum(v)}', distractors: ['\$${fmtNum(v + 5)}', '\$${fmtNum(v - 5)}', '\$${fmtNum(v * 2)}'], steps: steps, hint: hint));
  }

  // Shape A: one year, new principals and rates.
  for (final p in [(350, 4), (900, 3), (650, 5)]) {
    final v = p.$1 * p.$2 / 100;
    add('How much simple interest is earned on \$${p.$1} at ${p.$2}% for 1 year?', v, ['Interest is the principal times the rate.', '\$${p.$1} × ${fmtNum(p.$2 / 100)} = \$${fmtNum(v)}.']);
  }
  // Shape B: more than one year.
  for (final p in [(400, 5, 2), (300, 4, 3), (500, 3, 2)]) {
    final v = p.$1 * p.$2 * p.$3 / 100;
    add('How much simple interest is earned on \$${p.$1} at ${p.$2}% for ${p.$3} years?', v, ['One year earns \$${p.$1} × ${fmtNum(p.$2 / 100)} = \$${fmtNum(p.$1 * p.$2 / 100)}.', 'For ${p.$3} years: \$${fmtNum(p.$1 * p.$2 / 100)} × ${p.$3} = \$${fmtNum(v)}.']);
  }
  // Shape C: total amount after one year.
  for (final p in [(500, 4), (800, 5), (250, 8), (600, 2)]) {
    final interest = p.$1 * p.$2 / 100;
    final v = p.$1 + interest;
    add('How much money is in the account after 1 year if \$${p.$1} earns simple interest at ${p.$2}%?', v, ['The interest is \$${p.$1} × ${fmtNum(p.$2 / 100)} = \$${fmtNum(interest)}.', 'Add the principal: \$${p.$1} + \$${fmtNum(interest)} = \$${fmtNum(v)}.']);
  }
  // Shape D: story form.
  for (final p in [(700, 3, 'Ana'), (350, 8, 'Ben'), (950, 2, 'Cara')]) {
    final v = p.$1 * p.$2 / 100;
    add('${p.$3} puts \$${p.$1} in a bank account that pays ${p.$2}% simple interest for 1 year. How much interest does ${p.$3} earn?', v, ['Interest is the principal times the rate.', '\$${p.$1} × ${fmtNum(p.$2 / 100)} = \$${fmtNum(v)}.']);
  }
  // Shape E: missing principal.
  for (final p in [(24, 4), (35, 5), (18, 6)]) {
    final v = (p.$1 * 100 / p.$2).toDouble();
    add('Simple interest of \$${p.$1} was earned in 1 year at ${p.$2}%. What was the principal?', v, ['The principal times ${fmtNum(p.$2 / 100)} equals \$${p.$1}.', '\$${p.$1} ÷ ${fmtNum(p.$2 / 100)} = \$${fmtNum(v)}.']);
  }
  return out;
}

// Number: Adding integers. 16 drills.
List<MathExercise> _intAddX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Adding a positive moves right. Adding a negative moves left.';
  // Shape A: plain sums with new number pairs.
  for (final p in [(-3, 8), (7, -10), (-6, -4), (12, -5)]) {
    final i = 'x6ia${++n}';
    final v = (p.$1 + p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding integers', q: 'What is ${fmtNum(p.$1.toDouble())} + ${fmtNum(p.$2.toDouble())}?', v: v, steps: ['Think of a number line.', 'Start at ${fmtNum(p.$1.toDouble())} and move ${p.$2.abs()} steps to the ${p.$2 >= 0 ? 'right' : 'left'}.', '${fmtNum(p.$1.toDouble())} + ${fmtNum(p.$2.toDouble())} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, temperature.
  for (final p in [(-2, 9, 'rose'), (5, -8, 'fell'), (-8, 3, 'rose'), (4, -11, 'fell')]) {
    final i = 'x6ia${++n}';
    final v = (p.$1 + p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding integers', q: 'The temperature was ${fmtNum(p.$1.toDouble())}°C in the morning. During the day it ${p.$3} by ${p.$2.abs()} degrees. What is the temperature now, in degrees?', v: v, steps: ['Start at ${fmtNum(p.$1.toDouble())} on a number line.', 'A ${p.$3 == 'rose' ? 'rise' : 'fall'} of ${p.$2.abs()} moves the temperature to ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: missing addend.
  for (final p in [(-4, 6), (7, -2), (-9, -3), (5, -8)]) {
    final i = 'x6ia${++n}';
    final v = (p.$2 - p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding integers', q: 'What number added to ${fmtNum(p.$1.toDouble())} gives ${fmtNum(p.$2.toDouble())}?', v: v, steps: ['Count from ${fmtNum(p.$1.toDouble())} up to ${fmtNum(p.$2.toDouble())} on a number line.', 'The gap between them is ${fmtNum(v)}, and ${fmtNum(p.$1.toDouble())} + ${fmtNum(v)} = ${fmtNum(p.$2.toDouble())}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(-6, 9), (8, -13)]) {
    final i = 'x6ia${++n}';
    final v = (p.$1 + p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding integers', q: 'A student says ${fmtNum(p.$1.toDouble())} + ${fmtNum(p.$2.toDouble())} = ${fmtNum(v + 6)}. What is the correct sum?', v: v, steps: ['Start at ${fmtNum(p.$1.toDouble())} and move ${p.$2.abs()} steps to the ${p.$2 >= 0 ? 'right' : 'left'}.', '${fmtNum(p.$1.toDouble())} + ${fmtNum(p.$2.toDouble())} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape E: comparison form, give the greater sum.
  for (final p in [((-3, 7), (2, 1)), ((-8, 3), (-2, -1))]) {
    final i = 'x6ia${++n}';
    final s1 = p.$1.$1 + p.$1.$2;
    final s2 = p.$2.$1 + p.$2.$2;
    final v = (s1 > s2 ? s1 : s2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Adding integers', q: 'Which sum is greater, ${fmtNum(p.$1.$1.toDouble())} + ${fmtNum(p.$1.$2.toDouble())} or ${fmtNum(p.$2.$1.toDouble())} + ${fmtNum(p.$2.$2.toDouble())}? Give the greater sum.', v: v, steps: ['The first sum is ${fmtNum(s1.toDouble())} and the second sum is ${fmtNum(s2.toDouble())}.', 'The greater sum is ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Subtracting integers. 16 drills.
List<MathExercise> _intSubX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Subtracting a negative is the same as adding.';
  // Shape A: plain differences with new number pairs.
  for (final p in [(4, 11), (-3, 6), (8, -4), (-7, -5)]) {
    final i = 'x6is${++n}';
    final v = (p.$1 - p.$2).toDouble();
    final second = p.$2 < 0 ? '(${fmtNum(p.$2.toDouble())})' : fmtNum(p.$2.toDouble());
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting integers', q: 'What is ${fmtNum(p.$1.toDouble())} $minus $second?', v: v, steps: [if (p.$2 < 0) 'Subtracting a negative is the same as adding: ${fmtNum(p.$1.toDouble())} $minus $second = ${fmtNum(p.$1.toDouble())} + ${p.$2.abs()}.' else 'Think of a number line. Start at ${fmtNum(p.$1.toDouble())} and move ${p.$2} steps to the left.', '${fmtNum(p.$1.toDouble())} $minus $second = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, temperature drop and debt.
  for (final p in [(6, 13, 'The temperature was 6°C at noon. By night it had dropped by 13 degrees. What is the temperature at night, in degrees?'), (-5, 4, 'A diver is 5 metres below the surface. The diver sinks 4 more metres. How many metres below the surface is the diver now? Give a negative number.'), (-2, 7, 'Sam owes 2 dollars. He borrows 7 more dollars. How many dollars does he owe now? Give a negative number.'), (0, 9, 'The temperature was 0°C in the evening. Overnight it dropped by 9 degrees. What is the temperature in the morning, in degrees?')]) {
    final i = 'x6is${++n}';
    final v = (p.$1 - p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting integers', q: p.$3, v: v, steps: ['Start at ${fmtNum(p.$1.toDouble())} and move ${p.$2} steps down or to the left.', '${fmtNum(p.$1.toDouble())} $minus ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: missing first number.
  for (final p in [(5, -8), (3, 9), (4, -11), (7, 2)]) {
    final i = 'x6is${++n}';
    final start = p.$1 + p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting integers', q: 'A number minus ${p.$1} gives ${fmtNum(p.$2.toDouble())}. What is the number?', v: start.toDouble(), steps: ['Work backwards: ${fmtNum(p.$2.toDouble())} + ${p.$1} = ${fmtNum(start.toDouble())}.', 'Check: ${fmtNum(start.toDouble())} $minus ${p.$1} = ${fmtNum(p.$2.toDouble())}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(3, 10), (-6, 3)]) {
    final i = 'x6is${++n}';
    final v = (p.$1 - p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting integers', q: 'A student says ${fmtNum(p.$1.toDouble())} $minus ${p.$2} = ${fmtNum(v + 4)}. What is the correct answer?', v: v, steps: ['Start at ${fmtNum(p.$1.toDouble())} and move ${p.$2} steps to the left.', '${fmtNum(p.$1.toDouble())} $minus ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape E: comparison form, give the greater difference.
  for (final p in [((9, 4), (2, 7)), ((-3, 5), (1, -6))]) {
    final i = 'x6is${++n}';
    final s1 = p.$1.$1 - p.$1.$2;
    final s2 = p.$2.$1 - p.$2.$2;
    final v = (s1 > s2 ? s1 : s2).toDouble();
    String show(int a, int b) => b < 0 ? '${fmtNum(a.toDouble())} $minus (${fmtNum(b.toDouble())})' : '${fmtNum(a.toDouble())} $minus $b';
    out.add(_x(id: i, strand: Strand.number, topic: 'Subtracting integers', q: 'Which difference is greater, ${show(p.$1.$1, p.$1.$2)} or ${show(p.$2.$1, p.$2.$2)}? Give the greater difference.', v: v, steps: ['The first difference is ${fmtNum(s1.toDouble())} and the second difference is ${fmtNum(s2.toDouble())}.', 'The greater difference is ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Comparing integers, decimals, and fractions. 16 drills.
List<MathExercise> _compareX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Turn the fractions into decimals first.';
  // Shape A: smallest or largest with new value sets.
  const sets = [
    (['−5', '0.75', '1/2', '−2'], '−5', -5.0, true, 'Turn each one into a decimal: −5, 0.75, 0.5, and −2.', 'The smallest is −5.'),
    (['−1', '0.4', '3/5', '−0.75'], '3/5', 0.6, false, 'Turn each one into a decimal: −1, 0.4, 0.6, and −0.75.', 'The largest is 3/5.'),
    (['2.5', '−3', '0', '−1.5'], '−3', -3.0, true, 'Turn each one into a decimal: 2.5, −3, 0, and −1.5.', 'The smallest is −3.'),
    (['−0.2', '1/4', '0.3', '−4'], '0.3', 0.3, false, 'Turn each one into a decimal: −0.2, 0.25, 0.3, and −4.', 'The largest is 0.3.'),
  ];
  for (final s in sets) {
    final i = 'x6cm${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing integers, decimals, and fractions', q: s.$4 ? 'Which is the smallest? ${s.$1.join(', ')}' : 'Which is the largest? ${s.$1.join(', ')}', v: s.$3, ans: s.$2, distractors: s.$1.where((e) => e != s.$2).toList(), steps: [s.$5, 'Compare the decimals.', s.$6], hint: hint));
  }
  // Shape B: ordering lists. The value set is named in the
  // question so each question is distinct.
  const orders = [
    ('−2, −1, 0.5, 3', ['−1, −2, 0.5, 3', '−2, 0.5, −1, 3', '3, 0.5, −1, −2'], 'In decimals the values are −2, −1, 0.5, and 3.', '0.5, −2, 3, −1'),
    ('−0.5, 0.25, 1, 2', ['0.25, −0.5, 1, 2', '−0.5, 1, 0.25, 2', '2, 1, 0.25, −0.5'], 'In decimals the values are −0.5, 0.25, 1, and 2.', '2, 0.25, −0.5, 1'),
    ('−1, 0, 1/2, 2', ['0, −1, 1/2, 2', '−1, 1/2, 0, 2', '2, 1/2, 0, −1'], 'In decimals the values are −1, 0, 0.5, and 2.', '1/2, 2, −1, 0'),
    ('−3, −1.5, 0.5, 4', ['−1.5, −3, 0.5, 4', '−3, 0.5, −1.5, 4', '4, 0.5, −1.5, −3'], 'In decimals the values are −3, −1.5, 0.5, and 4.', '0.5, −3, 4, −1.5'),
  ];
  for (final o in orders) {
    final i = 'x6cm${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing integers, decimals, and fractions', q: 'Here are four values: ${o.$4}. Which list shows them in order from smallest to largest?', v: 0, ans: o.$1, distractors: o.$2, steps: [o.$3, 'Read the decimals from the most negative to the most positive.'], hint: hint));
  }
  // Shape C: which value lies between two bounds.
  const betweens = [
    ('Which value lies between −1 and 1?', '−0.5', -0.5, ['2', '−3', '1.5'], '−0.5 is greater than −1 and less than 1. The others fall outside the bounds.'),
    ('Which value lies between 0 and 1?', '0.75', 0.75, ['−0.5', '1.5', '2'], '0.75 is greater than 0 and less than 1. The others fall outside the bounds.'),
    ('Which value lies between −2 and 0?', '−1.5', -1.5, ['1', '−3', '0.5'], '−1.5 is greater than −2 and less than 0. The others fall outside the bounds.'),
    ('Which value lies between 1 and 3?', '2.5', 2.5, ['0', '4', '−1'], '2.5 is greater than 1 and less than 3. The others fall outside the bounds.'),
  ];
  for (final b in betweens) {
    final i = 'x6cm${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing integers, decimals, and fractions', q: b.$1, v: b.$3, ans: b.$2, distractors: b.$4, steps: [b.$5], hint: hint));
  }
  // Shape D: which value is equal to a given decimal.
  const equals = [
    ('Which value is equal to 0.5?', '1/2', 0.5, ['0.05', '5', '1/5'], '1/2 means 1 ÷ 2, which is 0.5.'),
    ('Which value is equal to 0.25?', '1/4', 0.25, ['0.025', '2.5', '1/3'], '1/4 means 1 ÷ 4, which is 0.25.'),
    ('Which value is equal to −0.75?', '−3/4', -0.75, ['0.75', '−0.075', '−1/4'], '3/4 means 3 ÷ 4, which is 0.75, and the value is negative.'),
    ('Which value is equal to 1.5?', '3/2', 1.5, ['0.15', '1/5', '15'], '3/2 means 3 ÷ 2, which is 1.5.'),
  ];
  for (final e in equals) {
    final i = 'x6cm${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Comparing integers, decimals, and fractions', q: e.$1, v: e.$3, ans: e.$2, distractors: e.$4, steps: [e.$5], hint: hint));
  }
  return out;
}

// Number: Dividing by a fraction. 12 drills.
List<MathExercise> _divFracX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Count how many small pieces fit in each whole.';
  const names = {2: 'halves', 3: 'thirds', 4: 'quarters', 5: 'fifths', 6: 'sixths'};
  // Shape A: unit fractions with new pairs.
  for (final p in [(6, 4), (8, 2), (3, 3)]) {
    final i = 'x6df${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by a fraction', q: 'What is ${p.$1} ÷ 1/${p.$2}?', v: v, deltas: [2, -2, 4, -4, 1], steps: ['Ask how many ${names[p.$2]} fit in ${p.$1} wholes.', 'Each whole has ${p.$2} ${names[p.$2]}, so ${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: dividing by a non unit fraction.
  for (final p in [(6, 2, 3), (4, 2, 5), (9, 3, 4)]) {
    final i = 'x6df${++n}';
    final v = (p.$1 * p.$3 / p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by a fraction', q: 'What is ${p.$1} ÷ ${p.$2}/${p.$3}?', v: v, deltas: [2, -2, 4, -4, 1], steps: ['Each whole holds ${p.$3} pieces of size 1/${p.$3}, and each group uses ${p.$2} of those pieces.', '${p.$1} × ${p.$3} ÷ ${p.$2} = ${p.$1 * p.$3} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, cutting a ribbon.
  for (final p in [(5, 4), (7, 3), (4, 6)]) {
    final i = 'x6df${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by a fraction', q: 'A ribbon is ${p.$1} metres long. It is cut into pieces that are each 1/${p.$2} of a metre. How many pieces are there?', v: v, deltas: [2, -2, 4, -4, 1], steps: ['Each metre gives ${p.$2} pieces.', '${p.$1} × ${p.$2} = ${fmtNum(v)} pieces in all.'], hint: hint));
  }
  // Shape D: how many parts are in some wholes.
  for (final p in [(3, 4), (5, 3), (2, 6)]) {
    final i = 'x6df${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by a fraction', q: 'How many ${names[p.$2]} are in ${p.$1} wholes?', v: v, deltas: [2, -2, 4, -4, 1], steps: ['One whole has ${p.$2} ${names[p.$2]}.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Dividing by decimal tenths. 16 drills.
List<MathExercise> _divTenthsX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Dividing by a tenth makes the number bigger.';
  // Shape A: dividing by 0.1 with new numbers.
  for (final a in [14.0, 6.5, 31.0, 4.2]) {
    final i = 'x6dt${++n}';
    final v = a * 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by decimal tenths', q: 'What is ${fmtNum(a)} ÷ 0.1?', v: v, deltas: [10, -10, 1, -1, 100], steps: ['Dividing by 0.1 is the same as multiplying by 10.', '${fmtNum(a)} × 10 = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: dividing by other tenths.
  for (final p in [(9.0, 5), (7.5, 3), (4.8, 2), (6.4, 4)]) {
    final i = 'x6dt${++n}';
    final v = p.$1 * 10 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by decimal tenths', q: 'Work out ${fmtNum(p.$1)} ÷ ${fmtNum(p.$2 / 10)}.', v: v, deltas: [1, -1, 2, -2, 10], steps: ['Move both decimal points one place to the right: ${fmtNum(p.$1 * 10)} ÷ ${p.$2}.', '${fmtNum(p.$1 * 10)} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, filling bottles.
  for (final p in [(12.5, 5), (8.4, 2), (9.6, 3), (7.2, 4)]) {
    final i = 'x6dt${++n}';
    final v = p.$1 * 10 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by decimal tenths', q: 'A jug holds ${fmtNum(p.$1)} litres of water. Each bottle holds ${fmtNum(p.$2 / 10)} litres. How many bottles can be filled?', v: v, deltas: [1, -1, 2, -2, 10], steps: ['Divide the total by the size of one bottle: ${fmtNum(p.$1)} ÷ ${fmtNum(p.$2 / 10)}.', 'Move both decimal points one place: ${fmtNum(p.$1 * 10)} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: inverse form.
  for (final r in [90.0, 240.0, 55.0, 380.0]) {
    final i = 'x6dt${++n}';
    final v = r / 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing by decimal tenths', q: 'A number divided by 0.1 gives ${fmtNum(r)}. What is the number?', v: v, deltas: [1, -1, 10, -10, 100], steps: ['Undo the division by multiplying by 0.1.', '${fmtNum(r)} × 0.1 = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Dividing decimals. 16 drills.
List<MathExercise> _divDecX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Divide the whole numbers first, then place the decimal point.';
  // Shape A: plain division with new numbers.
  for (final p in [(8.4, 4), (5.6, 7), (14.4, 8), (16.8, 6)]) {
    final i = 'x6dd${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing decimals', q: 'What is ${fmtNum(p.$1)} ÷ ${p.$2}?', v: v, deltas: [0.1, -0.1, 1, -1, 0.5], steps: ['Divide as if there is no decimal point: ${(p.$1 * 10).round()} ÷ ${p.$2} = ${fmtNum(v * 10)}.', 'Put the decimal point back: ${fmtNum(v * 10)} becomes ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, sharing juice.
  for (final p in [(7.2, 4), (11.5, 5), (8.6, 2), (13.2, 6)]) {
    final i = 'x6dd${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing decimals', q: '${fmtNum(p.$1)} litres of juice are shared equally among ${p.$2} friends. How many litres does each friend get?', v: v, deltas: [0.1, -0.1, 1, -1, 0.5], steps: ['Divide the total by the number of friends: ${fmtNum(p.$1)} ÷ ${p.$2}.', '${(p.$1 * 10).round()} ÷ ${p.$2} = ${fmtNum(v * 10)}, and placing the decimal point gives ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: missing dividend.
  for (final p in [(4, 1.6), (5, 2.4), (8, 0.9), (3, 3.7)]) {
    final i = 'x6dd${++n}';
    final v = p.$1 * p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing decimals', q: 'A number divided by ${p.$1} gives ${fmtNum(p.$2)}. What is the number?', v: v, deltas: [0.1, -0.1, 1, -1, 0.5], steps: ['Undo the division by multiplying: ${p.$1} × ${fmtNum(p.$2)}.', '${p.$1} × ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: dividing by a decimal tenth, story form.
  for (final p in [(3.6, 4), (4.2, 7), (2.8, 2), (6.3, 9)]) {
    final i = 'x6dd${++n}';
    final v = p.$1 * 10 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Dividing decimals', q: 'How many cups of ${fmtNum(p.$2 / 10)} litres can be filled from a jug with ${fmtNum(p.$1)} litres of juice?', v: v, deltas: [0.5, -0.5, 1, -1, 2], steps: ['Divide the total by the size of one cup: ${fmtNum(p.$1)} ÷ ${fmtNum(p.$2 / 10)}.', 'Move both decimal points one place to the right: ${(p.$1 * 10).round()} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Divisibility rules. 16 drills. The stored answer
// for the which number form is truly divisible, and every
// other shape has one unique numeric answer.
List<MathExercise> _divisX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Use the divisibility rule.';
  // Shape A: which number is divisible, new numbers.
  const shapeA = [
    (3, '147', ['148', '149', '151'], 'A number is divisible by 3 when its digits add to a multiple of 3.', '1 + 4 + 7 = 12, and 12 is a multiple of 3.', '147 is divisible by 3.'),
    (6, '234', ['235', '236', '238'], 'A number is divisible by 6 when it is divisible by both 2 and 3.', '234 is even, and 2 + 3 + 4 = 9, a multiple of 3.', '234 is divisible by 6.'),
    (9, '315', ['314', '316', '318'], 'A number is divisible by 9 when its digits add to a multiple of 9.', '3 + 1 + 5 = 9, and 9 is a multiple of 9.', '315 is divisible by 9.'),
    (4, '248', ['246', '249', '250'], 'A number is divisible by 4 when its last two digits make a multiple of 4.', '48 is a multiple of 4.', '248 is divisible by 4.'),
  ];
  for (final s in shapeA) {
    final i = 'x6dv${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Divisibility rules', q: 'Which number is divisible by ${s.$1}? Choose from ${[s.$2, ...s.$3].join(', ')}.', v: double.parse(s.$2), ans: s.$2, distractors: s.$3, steps: [s.$4, s.$5, s.$6], hint: hint));
  }
  // Shape B: quotient of a divisible pair.
  for (final p in [(234, 6), (315, 9), (248, 4), (147, 3)]) {
    final i = 'x6dv${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Divisibility rules', q: '${p.$1} is divisible by ${p.$2}. What is ${p.$1} ÷ ${p.$2}?', v: v, steps: ['The divisibility rule shows ${p.$2} goes into ${p.$1} with nothing left over.', '${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: counting form.
  for (final p in [(3, [12, 17, 21, 30, 44]), (5, [15, 22, 35, 41, 50]), (2, [13, 26, 39, 48, 57]), (9, [18, 25, 36, 49, 54])]) {
    final i = 'x6dv${++n}';
    final count = p.$2.where((e) => e % p.$1 == 0).length;
    out.add(_x(id: i, strand: Strand.number, topic: 'Divisibility rules', q: 'How many numbers in this list are divisible by ${p.$1}? ${p.$2.join(', ')}', v: count.toDouble(), deltas: [1, -1, 2, -2, 3], steps: ['Test each number with the rule for ${p.$1}.', '${p.$2.where((e) => e % p.$1 == 0).join(', ')} pass the test, which is $count numbers.'], hint: hint));
  }
  // Shape D: story form, equal teams.
  for (final p in [(96, 8), (105, 5), (72, 9), (84, 6)]) {
    final i = 'x6dv${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Divisibility rules', q: 'There are ${p.$1} students. Teams of ${p.$2} students are made and no students are left over. How many teams are there?', v: v, steps: ['${p.$1} is divisible by ${p.$2}, so the students split evenly.', '${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Fraction of a whole number. 12 drills.
List<MathExercise> _fracOfX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Divide by the bottom, then multiply by the top.';
  // Shape A: plain form with new fractions.
  for (final p in [(3, 5, 40), (5, 8, 32), (1, 3, 21)]) {
    final i = 'x6fn${++n}';
    final v = (p.$1 * p.$3 / p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fraction of a whole number', q: 'What is ${p.$1}/${p.$2} of ${p.$3}?', v: v, deltas: [1, -1, 2, -2, 5], steps: ['${p.$1}/${p.$2} of ${p.$3} means ${p.$3} ÷ ${p.$2} × ${p.$1}.', '${p.$3} ÷ ${p.$2} = ${p.$3 ~/ p.$2}, and ${p.$3 ~/ p.$2} × ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, bus riders.
  for (final p in [(2, 3, 27), (5, 6, 24), (1, 4, 28)]) {
    final i = 'x6fn${++n}';
    final v = (p.$1 * p.$3 / p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fraction of a whole number', q: 'A class has ${p.$3} students. ${p.$1}/${p.$2} of them ride the bus. How many students ride the bus?', v: v, deltas: [1, -1, 2, -2, 5], steps: ['Find ${p.$1}/${p.$2} of ${p.$3}: ${p.$3} ÷ ${p.$2} × ${p.$1}.', '${p.$3} ÷ ${p.$2} = ${p.$3 ~/ p.$2}, and ${p.$3 ~/ p.$2} × ${p.$1} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: missing whole.
  for (final p in [(2, 3, 14), (3, 4, 18), (1, 5, 9)]) {
    final i = 'x6fn${++n}';
    final whole = p.$3 * p.$2 ~/ p.$1;
    out.add(_x(id: i, strand: Strand.number, topic: 'Fraction of a whole number', q: '${p.$1}/${p.$2} of a number is ${p.$3}. What is the number?', v: whole.toDouble(), deltas: [1, -1, 2, -2, 5], steps: ['One part is ${p.$3} ÷ ${p.$1} = ${p.$3 ~/ p.$1}.', 'The whole number has ${p.$2} parts: ${p.$3 ~/ p.$1} × ${p.$2} = $whole.'], hint: hint));
  }
  // Shape D: difference of two fractions of the same whole.
  for (final p in [(3, 4, 1, 3, 24), (2, 3, 1, 5, 30), (5, 8, 1, 4, 40)]) {
    final i = 'x6fn${++n}';
    final first = p.$1 * p.$5 ~/ p.$2;
    final second = p.$3 * p.$5 ~/ p.$4;
    final v = (first - second).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Fraction of a whole number', q: 'What is ${p.$1}/${p.$2} of ${p.$5} minus ${p.$3}/${p.$4} of ${p.$5}?', v: v, deltas: [1, -1, 2, -2, 5], steps: ['${p.$1}/${p.$2} of ${p.$5} is $first and ${p.$3}/${p.$4} of ${p.$5} is $second.', '$first $minus $second = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Fractions with unlike denominators. 12 drills.
List<MathExercise> _fracUnlikeX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Find a common bottom first.';
  List<String> fracDistr(int rn, int l, String ans) {
    final seen = <String>{ans};
    final picked = <String>[];
    for (final c in [fracStr(rn + 1, l), fracStr(rn + 2, l), fracStr(rn, l * 2), fracStr(rn + 3, l), fracStr(rn + 1, l * 2)]) {
      if (seen.add(c)) picked.add(c);
      if (picked.length == 3) break;
    }
    return picked;
  }

  void addCalc(String q, int n1, int d1, String op, int n2, int d2) {
    final i = 'x6fu${++n}';
    final l = d1 * d2 ~/ gcd(d1, d2);
    final t1 = n1 * (l ~/ d1);
    final t2 = n2 * (l ~/ d2);
    final rn = op == '+' ? t1 + t2 : t1 - t2;
    final ans = fracStr(rn, l);
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions with unlike denominators', q: q, v: rn / l, ans: ans, distractors: fracDistr(rn, l, ans), steps: ['Find a common bottom. The common bottom is $l.', '$n1/$d1 = $t1/$l and $n2/$d2 = $t2/$l, so the question becomes $t1/$l $op $t2/$l.', '$t1/$l $op $t2/$l = $rn/$l${fracStr(rn, l) == '$rn/$l' ? '' : ', which simplifies to $ans'}.'], hint: hint));
  }

  // Shape A: adding with new pairs.
  addCalc('What is 1/4 + 1/6?', 1, 4, '+', 1, 6);
  addCalc('What is 2/3 + 1/4?', 2, 3, '+', 1, 4);
  addCalc('What is 3/8 + 1/2?', 3, 8, '+', 1, 2);
  // Shape B: subtracting with new pairs.
  addCalc('What is 5/6 $minus 1/3?', 5, 6, minus, 1, 3);
  addCalc('What is 3/4 $minus 1/6?', 3, 4, minus, 1, 6);
  addCalc('What is 2/3 $minus 1/4?', 2, 3, minus, 1, 4);
  // Shape C: story form.
  addCalc('Maya eats 1/3 of a pizza and later eats 1/6 more of the same pizza. How much of the pizza does Maya eat in all?', 1, 3, '+', 1, 6);
  addCalc('A ribbon is cut and 1/4 of it is used in the morning. Another 1/8 of it is used in the afternoon. How much of the ribbon is used in all?', 1, 4, '+', 1, 8);
  addCalc('A cake is shared. Sara takes 2/5 of the cake and Ben takes 1/10 of the cake. How much of the cake do they take in all?', 2, 5, '+', 1, 10);
  // Shape D: missing fraction.
  for (final p in [(1, 4, 7, 12), (1, 3, 3, 4), (1, 6, 5, 6)]) {
    final i = 'x6fu${++n}';
    final l = p.$2 * p.$4 ~/ gcd(p.$2, p.$4);
    final missN = p.$3 * (l ~/ p.$4) - p.$1 * (l ~/ p.$2);
    final ans = fracStr(missN, l);
    out.add(_x(id: i, strand: Strand.number, topic: 'Fractions with unlike denominators', q: 'What fraction added to ${p.$1}/${p.$2} gives ${p.$3}/${p.$4}?', v: missN / l, ans: ans, distractors: fracDistr(missN, l, ans), steps: ['Use a common bottom of $l: ${p.$1}/${p.$2} = ${p.$1 * (l ~/ p.$2)}/$l and ${p.$3}/${p.$4} = ${p.$3 * (l ~/ p.$4)}/$l.', 'The missing top is ${p.$3 * (l ~/ p.$4)} $minus ${p.$1 * (l ~/ p.$2)} = $missN, so the missing fraction is $ans.'], hint: hint));
  }
  return out;
}

// Number: Long division. 12 drills, all in the existing
// operand ranges: dividend 100 to 9999, divisor 10 to 99.
List<MathExercise> _longDivX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Divide, multiply, subtract, bring down. Repeat until no digits are left.';
  void addPlain(String q, int dividend, int divisor) {
    final i = 'x6ld${++n}';
    final qq = dividend ~/ divisor;
    final rr = dividend % divisor;
    out.add(_x(id: i, strand: Strand.number, topic: 'Long division', q: q, v: qq.toDouble(), ans: rr == 0 ? '$qq' : '$qq remainder $rr', distractors: rr == 0 ? null : ['$qq remainder ${rr + 1}', '${qq + 1} remainder $rr', '${qq - 1} remainder $rr'], deltas: [1, -1, 10, -10, 2], steps: longDivSteps(dividend, divisor), hint: hint));
  }

  // Shape A: plain form with new pairs.
  addPlain('What is 385 ÷ 16?', 385, 16);
  addPlain('What is 1248 ÷ 32?', 1248, 32);
  addPlain('What is 2765 ÷ 35?', 2765, 35);
  // Shape B: story form, sharing stickers.
  addPlain('Sam shares 458 stickers equally among 17 friends. How many stickers does each friend get and how many are left over? Give the answer as a quotient or as a quotient and remainder.', 458, 17);
  addPlain('Maya shares 823 beads equally among 26 friends. How many beads does each friend get and how many are left over? Give the answer as a quotient or as a quotient and remainder.', 823, 26);
  addPlain('Ben shares 395 cards equally among 15 friends. How many cards does each friend get and how many are left over? Give the answer as a quotient or as a quotient and remainder.', 395, 15);
  // Shape C: missing dividend.
  for (final p in [(24, 35, 7), (18, 42, 5), (27, 31, 12)]) {
    final i = 'x6ld${++n}';
    final dividend = p.$1 * p.$2 + p.$3;
    out.add(_x(id: i, strand: Strand.number, topic: 'Long division', q: 'A number divided by ${p.$1} gives ${p.$2} remainder ${p.$3}. What is the number?', v: dividend.toDouble(), steps: ['Multiply the divisor by the quotient: ${p.$1} × ${p.$2} = ${p.$1 * p.$2}.', 'Add the remainder: ${p.$1 * p.$2} + ${p.$3} = $dividend.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(674, 19), (958, 24), (512, 21)]) {
    final qq = p.$1 ~/ p.$2;
    final rr = p.$1 % p.$2;
    addPlain('A student divided ${p.$1} by ${p.$2} and got ${qq + 1} remainder $rr. What is the correct answer? Give the answer as a quotient or as a quotient and remainder.', p.$1, p.$2);
  }
  return out;
}

// Number: Mental math percents. 16 drills.
List<MathExercise> _mentalPctX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Think of the percent as a fraction or build it from 10%.';
  // Shape A: multiples of ten percent.
  for (final p in [(20, 150), (30, 200), (40, 90), (70, 120)]) {
    final i = 'x6mp${++n}';
    final tenth = p.$2 / 10;
    final v = p.$1 * p.$2 / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Mental math percents', q: 'What is ${p.$1}% of ${p.$2}?', v: v, steps: ['10% of ${p.$2} is ${fmtNum(tenth)}.', '${p.$1}% is ${p.$1 ~/ 10} lots of 10%, so ${p.$1 ~/ 10} × ${fmtNum(tenth)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, sale discount.
  for (final p in [(25, 120, 'jacket'), (50, 76, 'game'), (10, 240, 'bike'), (20, 95, 'coat')]) {
    final i = 'x6mp${++n}';
    final v = p.$1 * p.$2 / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Mental math percents', q: 'A ${p.$3} costs \$${p.$2}. It is on sale for ${p.$1}% off. How many dollars are taken off the price?', v: v, steps: ['The discount is ${p.$1}% of \$${p.$2}.', '\$${p.$2} × ${fmtNum(p.$1 / 100)} = \$${fmtNum(v)}, and the answer in dollars is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: inverse form, find the whole.
  for (final p in [(10, 24), (25, 35), (50, 65), (20, 18)]) {
    final i = 'x6mp${++n}';
    final v = (p.$2 * 100 / p.$1).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Mental math percents', q: '${p.$1}% of a number is ${p.$2}. What is the number?', v: v, steps: ['Divide ${p.$2} by ${p.$1} to find 1%: ${fmtNum(p.$2 / p.$1)}.', 'Multiply by 100: ${fmtNum(p.$2 / p.$1)} × 100 = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: percents built from 10% and 5%.
  for (final p in [(15, 80), (15, 140), (35, 60), (45, 200)]) {
    final i = 'x6mp${++n}';
    final ten = p.$2 / 10;
    final five = p.$2 / 20;
    final lots = (p.$1 - 5) ~/ 10;
    final v = p.$1 * p.$2 / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Mental math percents', q: 'What is ${p.$1}% of ${p.$2}?', v: v, steps: ['10% of ${p.$2} is ${fmtNum(ten)} and 5% of ${p.$2} is ${fmtNum(five)}.', '${p.$1}% is $lots lots of 10% plus one 5%: $lots × ${fmtNum(ten)} + ${fmtNum(five)} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Multiplying 3 digit numbers. 12 drills, all in the
// existing operand ranges.
List<MathExercise> _mult3X() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiply by the ones, then the tens, then the hundreds, and add the parts.';
  void addCalc(String q, int a, int b) {
    final i = 'x6m3${++n}';
    final v = (a * b).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying 3 digit numbers', q: q, v: v, deltas: [10, -10, 100, -100, 1000], steps: multStepsBig(a, b), hint: hint));
  }

  // Shape A: plain form with new pairs.
  addCalc('What is 395 × 42?', 395, 42);
  addCalc('What is 268 × 157?', 268, 157);
  addCalc('What is 517 × 38?', 517, 38);
  // Shape B: story form, crates.
  addCalc('There are 27 crates with 346 bottles in each crate. How many bottles are there in all?', 346, 27);
  addCalc('There are 194 boxes with 583 pencils in each box. How many pencils are there in all?', 583, 194);
  addCalc('There are 48 packs with 275 cards in each pack. How many cards are there in all?', 275, 48);
  // Shape C: missing factor.
  for (final p in [(324, 36), (456, 27), (287, 43)]) {
    final i = 'x6m3${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying 3 digit numbers', q: '${p.$1} times a number equals ${p.$1 * p.$2}. What is the number?', v: p.$2.toDouble(), steps: ['Divide the product by ${p.$1}: ${p.$1 * p.$2} ÷ ${p.$1} = ${p.$2}.', 'Check: ${p.$1} × ${p.$2} = ${p.$1 * p.$2}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(376, 45), (254, 318), (693, 27)]) {
    addCalc('A student multiplied ${p.$1} by ${p.$2} and got ${p.$1 * p.$2 + p.$1}. What is the correct product?', p.$1, p.$2);
  }
  return out;
}

// Number: Multiplying by tenths. 16 drills.
List<MathExercise> _multTenthsX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiplying by 0.1 is the same as dividing by 10.';
  // Shape A: multiplying by 0.1 with new numbers.
  for (final a in [276, 934, 157, 480]) {
    final i = 'x6mt${++n}';
    final v = a / 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying by tenths', q: 'What is $a × 0.1?', v: v, deltas: [0.1, -0.1, 1, -1, 10], steps: ['Multiplying by 0.1 moves the decimal point one place to the left.', '$a becomes ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: multiplying by other tenths.
  for (final p in [(45, 2), (64, 5), (120, 3), (85, 4)]) {
    final i = 'x6mt${++n}';
    final v = p.$1 * p.$2 / 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying by tenths', q: 'What is ${p.$1} multiplied by ${fmtNum(p.$2 / 10)}?', v: v, deltas: [0.1, -0.1, 1, -1, 10], steps: ['First multiply by ${p.$2}: ${p.$1} × ${p.$2} = ${p.$1 * p.$2}.', 'Then divide by 10: ${p.$1 * p.$2} ÷ 10 = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, part of a rope.
  for (final a in [84, 126, 53, 97]) {
    final i = 'x6mt${++n}';
    final v = a / 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying by tenths', q: 'A rope is $a metres long. A piece is 0.1 of the rope. How long is the piece, in metres?', v: v, deltas: [0.1, -0.1, 1, -1, 10], steps: ['Find 0.1 of $a: $a × 0.1.', 'Multiplying by 0.1 moves the decimal point one place to the left, giving ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: inverse form.
  for (final a in [6.3, 12.9, 4.7, 25.6]) {
    final i = 'x6mt${++n}';
    final v = a * 10;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying by tenths', q: 'A number multiplied by 0.1 gives ${fmtNum(a)}. What is the number?', v: v, deltas: [1, -1, 10, -10, 100], steps: ['Undo the multiplication by dividing by 0.1, which is the same as multiplying by 10.', '${fmtNum(a)} × 10 = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Multiplying decimals. 16 drills.
List<MathExercise> _multDecX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiply the whole numbers first, then place the decimal point.';
  // Shape A: decimal times a whole number, new pairs.
  for (final p in [(3.5, 35, 1, 3), (0.75, 75, 2, 4), (4.2, 42, 1, 5), (1.25, 125, 2, 6)]) {
    final i = 'x6dm${++n}';
    final v = p.$1 * p.$4;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying decimals', q: 'What is ${fmtNum(p.$1)} × ${p.$4}?', v: v, deltas: [0.1, -0.1, 1, -1, 10], steps: ['Multiply as if there is no decimal point: ${p.$2} × ${p.$4} = ${p.$2 * p.$4}.', 'Put the decimal point back. There are ${p.$3} decimal places, so the answer is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: decimal times a decimal tenth.
  for (final p in [(12, 3), (25, 4), (6, 7), (31, 2)]) {
    final i = 'x6dm${++n}';
    final v = p.$1 * p.$2 / 100;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying decimals', q: 'Multiply ${fmtNum(p.$1 / 10)} by ${fmtNum(p.$2 / 10)}.', v: v, deltas: [0.01, -0.01, 0.1, -0.1, 1], steps: ['Multiply as if there are no decimal points: ${p.$1} × ${p.$2} = ${p.$1 * p.$2}.', 'There are 2 decimal places in all, so the answer is ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, ticket cost.
  for (final p in [(4.5, 4), (2.75, 3), (6.2, 5), (0.85, 6)]) {
    final i = 'x6dm${++n}';
    final v = p.$1 * p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying decimals', q: 'One ticket costs \$${fmtNum(p.$1)}. How much do ${p.$2} tickets cost, in dollars?', v: v, deltas: [0.1, -0.1, 1, -1, 10], steps: ['Multiply the price by the number of tickets: ${fmtNum(p.$1)} × ${p.$2}.', '${fmtNum(p.$1)} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: missing factor.
  for (final p in [(2.5, 4), (0.5, 9), (1.2, 6), (3.4, 3)]) {
    final i = 'x6dm${++n}';
    final v = p.$2.toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying decimals', q: 'A number multiplied by ${fmtNum(p.$1)} gives ${fmtNum(p.$1 * p.$2)}. What is the number?', v: v, deltas: [1, -1, 2, -2, 10], steps: ['Divide the result by ${fmtNum(p.$1)}: ${fmtNum(p.$1 * p.$2)} ÷ ${fmtNum(p.$1)} = ${fmtNum(v)}.', 'Check: ${fmtNum(p.$1)} × ${fmtNum(v)} = ${fmtNum(p.$1 * p.$2)}.'], hint: hint));
  }
  return out;
}

// Number: Multiplying fractions by a whole number. 12 drills.
List<MathExercise> _multFracWholeX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiply the top number only.';
  void addCalc(String q, int w, int nn, int d) {
    final i = 'x6mf${++n}';
    final ans = mixedStr(w * nn, d);
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying fractions by a whole number', q: q, v: w * nn / d, ans: ans, distractors: [fracStr(w * nn + 1, d), fracStr(w * nn, d + 1), fracStr(nn, d)].where((s) => s != ans).toList(), steps: ['Multiply the top by the whole number: $w × $nn = ${w * nn}.', 'The bottom stays $d, so the result is ${fracStr(w * nn, d)}${ans == fracStr(w * nn, d) ? '' : ', which is $ans as a mixed number'}.'], hint: hint));
  }

  // Shape A: plain form with new triples.
  addCalc('What is 4 × 2/7?', 4, 2, 7);
  addCalc('What is 5 × 3/8?', 5, 3, 8);
  addCalc('What is 3 × 5/9?', 3, 5, 9);
  // Shape B: story form, recipe batches.
  addCalc('One batch of muffins needs 3/4 of a cup of flour. How many cups of flour do 3 batches need?', 3, 3, 4);
  addCalc('One batch of cookies needs 2/5 of a cup of sugar. How many cups of sugar do 4 batches need?', 4, 2, 5);
  addCalc('One batch of soup needs 1/3 of a cup of rice. How many cups of rice do 5 batches need?', 5, 1, 3);
  // Shape C: repeated addition form.
  for (final p in [(3, 1, 4), (4, 3, 5), (2, 2, 7)]) {
    addCalc('What is ${List.filled(p.$1, '${p.$2}/${p.$3}').join(' + ')}?', p.$1, p.$2, p.$3);
  }
  // Shape D: missing whole number.
  for (final p in [(4, 2, 3), (3, 3, 5), (6, 1, 4)]) {
    final i = 'x6mf${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Multiplying fractions by a whole number', q: 'A whole number times ${p.$2}/${p.$3} equals ${mixedStr(p.$1 * p.$2, p.$3)}. What is the whole number?', v: p.$1.toDouble(), deltas: [1, -1, 2, -2, 3], steps: ['The result top is ${p.$1 * p.$2} before simplifying, and ${p.$1 * p.$2} ÷ ${p.$2} = ${p.$1}.', 'Check: ${p.$1} × ${p.$2}/${p.$3} = ${mixedStr(p.$1 * p.$2, p.$3)}.'], hint: hint));
  }
  return out;
}

// Number: Prime factorization. 16 drills, answers stay in
// product of primes form like the existing drills.
List<MathExercise> _primeX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Keep breaking the factors down until only primes are left.';
  // Shape A: plain form with new numbers.
  const shapeA = [
    (30, '2 × 3 × 5', ['2 × 15', '3 × 10', '5 × 6'], 'Break 30 into factors: 30 = 5 × 6.', '6 = 2 × 3 and 5 is prime.'),
    (45, '3 × 3 × 5', ['5 × 9', '3 × 15', '45'], 'Break 45 into factors: 45 = 5 × 9.', '9 = 3 × 3 and 5 is prime.'),
    (56, '2 × 2 × 2 × 7', ['7 × 8', '2 × 28', '4 × 14'], 'Break 56 into factors: 56 = 7 × 8.', '8 = 2 × 2 × 2 and 7 is prime.'),
    (64, '2 × 2 × 2 × 2 × 2 × 2', ['8 × 8', '4 × 16', '2 × 32'], 'Break 64 into factors: 64 = 8 × 8.', 'Each 8 is 2 × 2 × 2.'),
  ];
  for (final s in shapeA) {
    final i = 'x6pf${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Prime factorization', q: 'Write ${s.$1} as a product of prime numbers.', v: s.$1.toDouble(), ans: s.$2, distractors: s.$3, steps: [s.$4, s.$5], hint: hint));
  }
  // Shape B: factor tree wording.
  const shapeB = [
    (81, '3 × 3 × 3 × 3', ['9 × 9', '3 × 27', '81'], 'Break 81 into factors: 81 = 9 × 9.', 'Each 9 is 3 × 3.'),
    (84, '2 × 2 × 3 × 7', ['4 × 21', '2 × 42', '7 × 12'], 'Break 84 into factors: 84 = 7 × 12.', '12 = 2 × 2 × 3 and 7 is prime.'),
    (96, '2 × 2 × 2 × 2 × 2 × 3', ['8 × 12', '4 × 24', '2 × 48'], 'Break 96 into factors: 96 = 8 × 12.', '8 = 2 × 2 × 2 and 12 = 2 × 2 × 3.'),
    (28, '2 × 2 × 7', ['4 × 7', '2 × 14', '28'], 'Break 28 into factors: 28 = 4 × 7.', '4 = 2 × 2 and 7 is prime.'),
  ];
  for (final s in shapeB) {
    final i = 'x6pf${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Prime factorization', q: 'Use a factor tree. Write ${s.$1} as a product of prime numbers.', v: s.$1.toDouble(), ans: s.$2, distractors: s.$3, steps: [s.$4, s.$5], hint: hint));
  }
  // Shape C: error form.
  const shapeC = [
    (50, '2 × 5 × 5', '2 × 25', ['2 × 25', '5 × 10', '50'], 'Break 50 into factors: 50 = 2 × 25.', '25 = 5 × 5 and 2 is prime.'),
    (75, '3 × 5 × 5', '3 × 25', ['5 × 15', '3 × 25', '75'], 'Break 75 into factors: 75 = 3 × 25.', '25 = 5 × 5 and 3 is prime.'),
    (44, '2 × 2 × 11', '4 × 11', ['2 × 22', '4 × 11', '44'], 'Break 44 into factors: 44 = 4 × 11.', '4 = 2 × 2 and 11 is prime.'),
    (63, '3 × 3 × 7', '9 × 7', ['3 × 21', '9 × 7', '63'], 'Break 63 into factors: 63 = 9 × 7.', '9 = 3 × 3 and 7 is prime.'),
  ];
  for (final s in shapeC) {
    final i = 'x6pf${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Prime factorization', q: 'A student wrote ${s.$1} as ${s.$3}, but one factor is not prime. Which is the correct prime factorization of ${s.$1}?', v: s.$1.toDouble(), ans: s.$2, distractors: s.$4, steps: [s.$5, s.$6], hint: hint));
  }
  // Shape D: which number has this factorization, answered
  // in product form by matching pairs.
  const shapeD = [
    (54, '2 × 3 × 3 × 3', '2 × 3 × 5', ['2 × 3 × 5', '2 × 2 × 3 × 3', '3 × 3 × 5'], 'Multiply the primes: 2 × 3 × 3 × 3 = 54.', 'Now write 54 as a product of primes in order.'),
    (88, '2 × 2 × 2 × 11', '2 × 2 × 11', ['2 × 2 × 11', '2 × 11 × 11', '4 × 22'], 'Multiply the primes: 2 × 2 × 2 × 11 = 88.', 'Now write 88 as a product of primes in order.'),
    (105, '3 × 5 × 7', '3 × 5 × 5', ['3 × 5 × 5', '5 × 21', '3 × 35'], 'Multiply the primes: 3 × 5 × 7 = 105.', 'Now write 105 as a product of primes in order.'),
    (120, '2 × 2 × 2 × 3 × 5', '2 × 2 × 3 × 5', ['2 × 2 × 3 × 5', '2 × 2 × 2 × 5', '3 × 5 × 8'], 'Multiply the primes: 2 × 2 × 2 × 3 × 5 = 120.', 'Now write 120 as a product of primes in order.'),
  ];
  for (final s in shapeD) {
    final i = 'x6pf${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Prime factorization', q: 'Which prime factorization belongs to ${s.$1}? A student guessed ${s.$3}.', v: s.$1.toDouble(), ans: s.$2, distractors: s.$4, steps: [s.$5, s.$6], hint: hint));
  }
  return out;
}

// Number: Ratios. 16 drills.
List<MathExercise> _ratiosX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Find what one part is worth first.';
  // Shape A: boys and girls with new ratios.
  for (final p in [(2, 7, 16), (5, 3, 35), (3, 8, 21), (6, 5, 42)]) {
    final i = 'x6ra${++n}';
    final part = p.$3 ~/ p.$1;
    final v = (p.$2 * part).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Ratios', q: 'The ratio of boys to girls is ${p.$1}:${p.$2}. There are ${p.$3} boys. How many girls are there?', v: v, deltas: [1, -1, 5, -5, 10], steps: ['${p.$1} parts is ${p.$3}, so 1 part is ${p.$3} ÷ ${p.$1} = $part.', '${p.$2} parts is ${p.$2} × $part = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, marbles.
  for (final p in [(4, 5, 28, 'red'), (3, 2, 27, 'blue'), (5, 4, 40, 'green'), (2, 9, 14, 'yellow')]) {
    final i = 'x6ra${++n}';
    final part = p.$3 ~/ p.$1;
    final v = (p.$2 * part).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Ratios', q: 'The ratio of ${p.$4} marbles to white marbles is ${p.$1}:${p.$2}. There are ${p.$3} ${p.$4} marbles. How many white marbles are there?', v: v, deltas: [1, -1, 5, -5, 10], steps: ['${p.$1} parts is ${p.$3}, so 1 part is ${p.$3} ÷ ${p.$1} = $part.', '${p.$2} parts is ${p.$2} × $part = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: total form, find one part of a total.
  for (final p in [(3, 5, 40), (2, 3, 45), (4, 1, 30), (5, 7, 60)]) {
    final i = 'x6ra${++n}';
    final part = p.$3 ~/ (p.$1 + p.$2);
    final v = (p.$1 * part).toDouble();
    out.add(_x(id: i, strand: Strand.number, topic: 'Ratios', q: 'A ribbon is cut into two pieces in the ratio ${p.$1}:${p.$2}. The whole ribbon is ${p.$3} cm long. How long is the first piece, in centimetres?', v: v, steps: ['There are ${p.$1} + ${p.$2} = ${p.$1 + p.$2} parts in all, so 1 part is ${p.$3} ÷ ${p.$1 + p.$2} = $part cm.', 'The first piece has ${p.$1} parts: ${p.$1} × $part = ${fmtNum(v)} cm.'], hint: hint));
  }
  // Shape D: simplify a ratio, answer in ratio form.
  for (final p in [(6, 9), (10, 15), (8, 12), (14, 21)]) {
    final i = 'x6ra${++n}';
    final g = gcd(p.$1, p.$2);
    out.add(_x(id: i, strand: Strand.number, topic: 'Ratios', q: 'Write the ratio ${p.$1}:${p.$2} in lowest terms.', v: 0, ans: '${p.$1 ~/ g}:${p.$2 ~/ g}', distractors: ['${p.$1 ~/ g + 1}:${p.$2 ~/ g}', '${p.$1 ~/ g}:${p.$2 ~/ g + 1}', '${p.$1}:${p.$2 ~/ g}'], steps: ['Both numbers divide by $g.', '${p.$1} ÷ $g = ${p.$1 ~/ g} and ${p.$2} ÷ $g = ${p.$2 ~/ g}.'], hint: 'Divide both sides of the ratio by the same number.'));
  }
  return out;
}

// Number: Rounding decimals. 16 drills.
List<MathExercise> _roundX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Look at the digit after the place you are rounding to.';
  // Shape A: nearest tenth, a new place.
  for (final p in [(3.47, 3.5), (6.82, 6.8), (9.25, 9.3), (4.64, 4.6)]) {
    final i = 'x6rd${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'Round ${fmtNum(p.$1)} to the nearest tenth.', v: p.$2, deltas: [0.1, -0.1, 0.01, -0.01, 1], steps: ['Look at the hundredths digit.', 'The hundredths digit decides whether the tenths digit rounds up or stays.', '${fmtNum(p.$1)} rounded to the nearest tenth is ${fmtNum(p.$2)}.'], hint: hint));
  }
  // Shape B: nearest whole number and hundredth with new values.
  for (final p in [(6.38, 6.0, 'whole number'), (12.74, 13.0, 'whole number'), (4.382, 4.38, 'hundredth'), (7.519, 7.52, 'hundredth')]) {
    final i = 'x6rd${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'Round ${fmtNum(p.$1)} to the nearest ${p.$3}.', v: p.$2, deltas: p.$3 == 'whole number' ? [1, -1, 2, -2, 10] : [0.01, -0.01, 0.1, -0.1, 1], steps: ['Look at the digit after the place you are rounding to.', 'That digit decides whether to round up or down.', '${fmtNum(p.$1)} rounded to the nearest ${p.$3} is ${fmtNum(p.$2)}.'], hint: hint));
  }
  // Shape C: story form, measurements.
  for (final p in [(2.67, 2.7, 'A ribbon is 2.67 metres long. Round its length to the nearest tenth of a metre.'), (5.43, 5.4, 'A jug holds 5.43 litres. Round the amount to the nearest tenth of a litre.'), (8.56, 8.6, 'A bag has a mass of 8.56 kilograms. Round the mass to the nearest tenth of a kilogram.'), (3.14, 3.1, 'A plant is 3.14 metres tall. Round its height to the nearest tenth of a metre.')]) {
    final i = 'x6rd${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: p.$3, v: p.$2, deltas: [0.1, -0.1, 0.01, -0.01, 1], steps: ['Look at the hundredths digit of ${fmtNum(p.$1)}.', 'The hundredths digit decides whether the tenths digit rounds up or stays.', '${fmtNum(p.$1)} rounded to the nearest tenth is ${fmtNum(p.$2)}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(4.73, 4.7, 5.0), (6.25, 6.3, 6.0)]) {
    final i = 'x6rd${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'A student rounded ${fmtNum(p.$1)} to the nearest tenth and got ${fmtNum(p.$3)}. What is the correct rounding to the nearest tenth?', v: p.$2, deltas: [0.1, -0.1, 0.01, -0.01, 1], steps: ['Look at the hundredths digit of ${fmtNum(p.$1)}.', 'The hundredths digit decides whether the tenths digit rounds up or stays.', '${fmtNum(p.$1)} rounded to the nearest tenth is ${fmtNum(p.$2)}.'], hint: hint));
  }
  // Shape E: which number rounds to a target. Each list has
  // exactly one number that rounds to the target.
  for (final p in [(5.0, 4.62, [4.62, 5.96, 6.34, 3.48]), (8.0, 7.51, [7.51, 8.62, 6.84, 9.27])]) {
    final i = 'x6rd${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Rounding decimals', q: 'Which of these numbers rounds to ${fmtNum(p.$1)} when rounded to the nearest whole number? ${p.$3.map(fmtNum).join(', ')} Give that number.', v: p.$2, deltas: [0.1, -0.1, 1, -1, 2], steps: ['Round each number to the nearest whole number and compare.', 'Only ${fmtNum(p.$2)} rounds to ${fmtNum(p.$1)}.'], hint: hint));
  }
  return out;
}

// Number: Unit rates. 16 drills.
List<MathExercise> _unitRatesX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'A unit rate tells you the amount for 1 of something.';
  // Shape A: car rates with new numbers.
  for (final p in [(180.0, 12.0), (252.0, 14.0), (165.0, 15.0), (308.0, 22.0)]) {
    final i = 'x6ur${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Unit rates', q: 'A car travels ${fmtNum(p.$1)} km on ${fmtNum(p.$2)} litres. How many km per litre?', v: v, steps: ['Divide the distance by the litres.', '${fmtNum(p.$1)} ÷ ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: price per item.
  for (final p in [(24.0, 6, 'pens'), (45.0, 9, 'notebooks'), (17.5, 5, 'apples'), (39.0, 13, 'muffins')]) {
    final i = 'x6ur${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Unit rates', q: '${p.$2} ${p.$3} cost \$${fmtNum(p.$1)} in all. How many dollars does one cost?', v: v, deltas: [0.5, -0.5, 1, -1, 2], steps: ['Divide the total cost by the number of ${p.$3}.', '\$${fmtNum(p.$1)} ÷ ${p.$2} = \$${fmtNum(v)}, so one costs ${fmtNum(v)} dollars.'], hint: hint));
  }
  // Shape C: speed.
  for (final p in [(150.0, 3.0), (264.0, 4.0), (95.0, 5.0), (182.0, 7.0)]) {
    final i = 'x6ur${++n}';
    final v = p.$1 / p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Unit rates', q: 'A bus travels ${fmtNum(p.$1)} km in ${fmtNum(p.$2)} hours at a steady speed. How many km does it travel in one hour?', v: v, steps: ['Divide the distance by the hours.', '${fmtNum(p.$1)} ÷ ${fmtNum(p.$2)} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: using a unit rate to find a total.
  for (final p in [(13.0, 8), (16.0, 6), (11.0, 9), (14.5, 4)]) {
    final i = 'x6ur${++n}';
    final v = p.$1 * p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Unit rates', q: 'A car travels ${fmtNum(p.$1)} km on each litre of fuel. How many km can it travel on ${p.$2} litres?', v: v, steps: ['Multiply the unit rate by the number of litres.', '${fmtNum(p.$1)} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Number: Whole numbers to 1,000,000. 16 drills.
List<MathExercise> _placeValX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Find which place the digit sits in.';
  // Shape A: value of a digit with new numbers.
  for (final p in [(356218, 5, 50000, 'ten thousands'), (724905, 4, 4000, 'thousands'), (219678, 6, 600, 'hundreds'), (845312, 8, 800000, 'hundred thousands')]) {
    final i = 'x6pv${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Whole numbers to 1,000,000', q: 'What is the value of the digit ${p.$2} in ${fmtInt(p.$1)}?', v: p.$3.toDouble(), ans: fmtInt(p.$3), distractors: [fmtInt(p.$3 * 10), fmtInt(p.$3 ~/ 10), fmtInt(p.$3 * 100)], steps: ['The ${p.$2} is in the ${p.$4} place.', '${p.$2} ${p.$4} is ${fmtInt(p.$3)}.'], hint: hint));
  }
  // Shape B: place wording changed.
  for (final p in [(493150, 9, 90000, 'ten thousands'), (681427, 1, 1000, 'thousands'), (307854, 7, 7000, 'thousands'), (562039, 2, 2000, 'thousands')]) {
    final i = 'x6pv${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Whole numbers to 1,000,000', q: 'In ${fmtInt(p.$1)}, the digit in the ${p.$4} place is worth how much?', v: p.$3.toDouble(), ans: fmtInt(p.$3), distractors: [fmtInt(p.$3 * 10), fmtInt(p.$3 ~/ 10), fmtInt(p.$3 * 100)], steps: ['The digit in the ${p.$4} place is ${p.$2}.', '${p.$2} ${p.$4} is ${fmtInt(p.$3)}.'], hint: hint));
  }
  // Shape C: comparison form, give the larger number.
  for (final p in [(458213, 458312), (729845, 729854), (306517, 306571)]) {
    final i = 'x6pv${++n}';
    final big = p.$1 > p.$2 ? p.$1 : p.$2;
    out.add(_x(id: i, strand: Strand.number, topic: 'Whole numbers to 1,000,000', q: 'Which number is larger, ${fmtInt(p.$1)} or ${fmtInt(p.$2)}? Give the larger number.', v: big.toDouble(), ans: fmtInt(big), distractors: [fmtInt(p.$1 < p.$2 ? p.$1 : p.$2), fmtInt(big + 1000), fmtInt(big - 1000)], steps: ['Compare the digits place by place from the left.', 'The first place where they differ decides which number is larger.'], hint: 'Compare the digits from the left, place by place.'));
  }
  // Shape D: story form, stadium crowds.
  for (final p in [(274518, 7, 70000, 'ten thousands'), (519264, 1, 10000, 'ten thousands'), (638471, 3, 30000, 'ten thousands')]) {
    final i = 'x6pv${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Whole numbers to 1,000,000', q: 'A stadium reports a crowd of ${fmtInt(p.$1)} people. What is the value of the digit ${p.$2} in that number?', v: p.$3.toDouble(), ans: fmtInt(p.$3), distractors: [fmtInt(p.$3 * 10), fmtInt(p.$3 ~/ 10), fmtInt(p.$3 * 100)], steps: ['The ${p.$2} is in the ${p.$4} place.', '${p.$2} ${p.$4} is ${fmtInt(p.$3)}.'], hint: hint));
  }
  // Shape E: expanded form part.
  for (final p in [(452718, 20000), (916304, 300)]) {
    final i = 'x6pv${++n}';
    out.add(_x(id: i, strand: Strand.number, topic: 'Whole numbers to 1,000,000', q: 'The number ${fmtInt(p.$1)} is written in expanded form. Which part of the expanded form comes from the digit in the ${p.$2 == 20000 ? 'ten thousands' : 'hundreds'} place?', v: p.$2.toDouble(), ans: fmtInt(p.$2), distractors: [fmtInt(p.$2 * 10), fmtInt(p.$2 ~/ 10), fmtInt(p.$2 * 100)], steps: ['Find the digit in that place and multiply it by the place value.', 'That part of the expanded form is ${fmtInt(p.$2)}.'], hint: hint));
  }
  return out;
}

// Spatial: Area of a parallelogram. 16 drills.
List<MathExercise> _areaParaX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Area is base times height.';
  // Shape A: plain form with new pairs.
  for (final p in [(14, 5), (10, 11), (13, 4), (8, 12)]) {
    final i = 'x6ap${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a parallelogram', q: 'A parallelogram has a base of ${p.$1} cm and a height of ${p.$2} cm. What is its area in square centimetres?', v: v, deltas: [5, -5, 10, -10, 2], steps: ['The area of a parallelogram is base times height.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: missing base.
  for (final p in [(72, 8), (90, 9), (56, 7), (84, 12)]) {
    final i = 'x6ap${++n}';
    final v = (p.$1 ~/ p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a parallelogram', q: 'A parallelogram has an area of ${p.$1} square centimetres and a height of ${p.$2} cm. What is its base, in centimetres?', v: v, deltas: [1, -1, 2, -2, 5], steps: ['Area is base times height, so the base is the area divided by the height.', '${p.$1} ÷ ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, garden.
  for (final p in [(16, 6), (9, 14), (18, 5), (7, 15)]) {
    final i = 'x6ap${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a parallelogram', q: 'A garden shaped like a parallelogram has a base of ${p.$1} m and a height of ${p.$2} m. What is its area in square metres?', v: v, deltas: [5, -5, 10, -10, 2], steps: ['The area of a parallelogram is base times height.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form, slant side used by mistake.
  for (final p in [(11, 6, 8), (13, 5, 9), (9, 8, 12), (15, 7, 10)]) {
    final i = 'x6ap${++n}';
    final v = (p.$1 * p.$2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a parallelogram', q: 'A parallelogram has a base of ${p.$1} cm, a height of ${p.$2} cm, and a slant side of ${p.$3} cm. A student multiplied the base by the slant side and got ${p.$1 * p.$3}. What is the correct area in square centimetres?', v: v, deltas: [5, -5, 10, -10, 2], steps: ['Area uses the height, not the slant side.', '${p.$1} × ${p.$2} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Spatial: Area of a trapezoid. 16 drills.
List<MathExercise> _areaTrapX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Area of a trapezoid is the average of the bases times the height.';
  // Shape A: plain form with new triples.
  for (final p in [(9, 7, 6), (13, 7, 4), (15, 9, 6), (6, 4, 9)]) {
    final i = 'x6at${++n}';
    final v = ((p.$1 + p.$2) * p.$3 / 2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a trapezoid', q: 'A trapezoid has bases ${p.$1} cm and ${p.$2} cm and a height of ${p.$3} cm. What is its area?', v: v, deltas: [5, -5, 10, -10, 2], steps: ['Add the two bases: ${p.$1} + ${p.$2} = ${p.$1 + p.$2}.', 'Halve it and multiply by the height: ${p.$1 + p.$2} ÷ 2 × ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: missing height.
  for (final p in [(8, 12, 50), (6, 10, 40), (9, 11, 60), (5, 15, 70)]) {
    final i = 'x6at${++n}';
    final v = (2 * p.$3 / (p.$1 + p.$2)).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a trapezoid', q: 'A trapezoid has bases ${p.$1} cm and ${p.$2} cm and an area of ${p.$3} square centimetres. What is its height, in centimetres?', v: v, deltas: [1, -1, 2, -2, 5], steps: ['The average of the bases is (${p.$1} + ${p.$2}) ÷ 2 = ${(p.$1 + p.$2) ~/ 2}.', 'The height is the area divided by that average: ${p.$3} ÷ ${(p.$1 + p.$2) ~/ 2} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: story form, field.
  for (final p in [(18, 12, 7), (20, 14, 5), (11, 7, 9), (13, 9, 8)]) {
    final i = 'x6at${++n}';
    final v = ((p.$1 + p.$2) * p.$3 / 2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a trapezoid', q: 'A field shaped like a trapezoid has bases ${p.$1} m and ${p.$2} m and a height of ${p.$3} m. What is its area in square metres?', v: v, deltas: [5, -5, 10, -10, 2], steps: ['Add the two bases: ${p.$1} + ${p.$2} = ${p.$1 + p.$2}.', 'Halve it and multiply by the height: ${p.$1 + p.$2} ÷ 2 × ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form, forgetting to halve.
  for (final p in [(10, 6, 4), (12, 4, 5), (9, 7, 3), (14, 10, 6)]) {
    final i = 'x6at${++n}';
    final v = ((p.$1 + p.$2) * p.$3 / 2).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Area of a trapezoid', q: 'A student found the area of a trapezoid with bases ${p.$1} cm and ${p.$2} cm and a height of ${p.$3} cm by adding the bases and multiplying by the height, getting ${(p.$1 + p.$2) * p.$3}. What is the correct area?', v: v, deltas: [5, -5, 10, -10, 2], steps: ['The student forgot to halve the sum of the bases.', '(${p.$1} + ${p.$2}) ÷ 2 × ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}

// Spatial: Complementary and supplementary angles. 16 drills.
List<MathExercise> _anglesX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Complementary angles add to 90. Supplementary angles add to 180.';
  void add(String q, int given, int total) {
    final i = 'x6ang${++n}';
    final v = total - given;
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Complementary and supplementary angles', q: q, v: v.toDouble(), ans: '$v°', distractors: ['${v + 10}°', '${v - 10}°', '$given°'], steps: ['The two angles add to $total°.', '$total $minus $given = $v.'], hint: hint));
  }

  // Shape A: pair form with new angles.
  add('Two angles are complementary. One is 42°. What is the other angle?', 42, 90);
  add('Two angles are supplementary. One is 63°. What is the other angle?', 63, 180);
  add('Two angles are complementary. One is 58°. What is the other angle?', 58, 90);
  add('Two angles are supplementary. One is 145°. What is the other angle?', 145, 180);
  // Shape B: complement wording.
  add('What is the complement of 27°?', 27, 90);
  add('What is the complement of 64°?', 64, 90);
  add('What is the complement of 18°?', 18, 90);
  add('What is the complement of 49°?', 49, 90);
  // Shape C: supplement wording.
  add('What is the supplement of 88°?', 88, 180);
  add('What is the supplement of 121°?', 121, 180);
  add('What is the supplement of 37°?', 37, 180);
  add('What is the supplement of 96°?', 96, 180);
  // Shape D: story form.
  add('Two angles form a right angle in the corner of a page. One angle is 33°. What is the other angle?', 33, 90);
  add('Two angles form a right angle where two walls meet. One angle is 71°. What is the other angle?', 71, 90);
  add('Two angles sit on a straight line. One angle is 124°. What is the other angle?', 124, 180);
  add('Two angles sit on a straight fence line. One angle is 82°. What is the other angle?', 82, 180);
  return out;
}

// Spatial: Coordinate grid in four quadrants. 16 drills.
List<MathExercise> _coordX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'The first number is x, the second is y.';
  String point(int x, int y) => '(${fmtNum(x.toDouble())}, ${fmtNum(y.toDouble())})';
  List<String> pointDistr(int x, int y) {
    final ans = point(x, y);
    final seen = <String>{ans};
    final picked = <String>[];
    for (final c in [point(-x, y), point(x, -y), point(-x, -y), point(0, 0), point(1, 1), point(-1, -1)]) {
      if (seen.add(c)) picked.add(c);
      if (picked.length == 3) break;
    }
    return picked;
  }

  // Shape A: which point is at a location, new points.
  for (final p in [(2, -3), (-5, -1), (1, 4), (-6, 3)]) {
    final i = 'x6cq${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid in four quadrants', q: 'Which point is at ${point(p.$1, p.$2)} on the coordinate grid?', v: 0, ans: point(p.$1, p.$2), distractors: pointDistr(p.$1, p.$2), steps: ['The first number is x. ${fmtNum(p.$1.toDouble())} is ${p.$1 < 0 ? 'to the left of 0' : 'to the right of 0'}.', 'The second number is y. ${fmtNum(p.$2.toDouble())} is ${p.$2 < 0 ? 'below 0' : 'above 0'}.'], hint: hint));
  }
  // Shape B: which quadrant.
  for (final p in [(-4, 5, 'Quadrant 2'), (3, -2, 'Quadrant 4'), (-3, -6, 'Quadrant 3'), (5, 1, 'Quadrant 1')]) {
    final i = 'x6cq${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid in four quadrants', q: 'In which quadrant is the point ${point(p.$1, p.$2)}?', v: 0, ans: p.$3, distractors: ['Quadrant 1', 'Quadrant 2', 'Quadrant 3', 'Quadrant 4'].where((s) => s != p.$3).toList(), steps: ['x is ${p.$1 < 0 ? 'negative' : 'positive'} and y is ${p.$2 < 0 ? 'negative' : 'positive'}.', 'That sign pair belongs to ${p.$3}.'], hint: hint));
  }
  // Shape C: which point is in a named quadrant.
  for (final p in [('Quadrant 3', -2, -3), ('Quadrant 1', 4, 2), ('Quadrant 4', 3, -5), ('Quadrant 2', -1, 6)]) {
    final i = 'x6cq${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid in four quadrants', q: 'Which point is in ${p.$1}?', v: 0, ans: point(p.$2, p.$3), distractors: pointDistr(p.$2, p.$3), steps: ['Check the signs of x and y for each point.', 'Only ${point(p.$2, p.$3)} has the signs for ${p.$1}.'], hint: hint));
  }
  // Shape D: x and y described in words.
  for (final p in [(-2, 5), (6, -4), (0, -3), (-7, -2)]) {
    final i = 'x6cq${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Coordinate grid in four quadrants', q: 'Which point has an x value of ${fmtNum(p.$1.toDouble())} and a y value of ${fmtNum(p.$2.toDouble())}?', v: 0, ans: point(p.$1, p.$2), distractors: pointDistr(p.$1, p.$2), steps: ['Match the x value first, then the y value.', 'The point with x = ${fmtNum(p.$1.toDouble())} and y = ${fmtNum(p.$2.toDouble())} is ${point(p.$1, p.$2)}.'], hint: hint));
  }
  return out;
}

// Spatial: Quadrilaterals. 16 drills.
List<MathExercise> _quadX() {
  const items = [
    // Shape A: property clues with exclusions.
    ('Which quadrilateral has all sides equal and diagonals that are equal?', 'Square', ['Square', 'Rhombus', 'Kite', 'Trapezoid'], 'The shape has four equal sides.', 'Equal diagonals rule out a plain rhombus.', 'The answer is Square.'),
    ('Which quadrilateral has all sides equal but its angles are not 90° and its diagonals are not equal?', 'Rhombus', ['Rhombus', 'Square', 'Rectangle', 'Kite'], 'The shape has four equal sides.', 'Its angles are not 90°, so it is not a square.', 'The answer is Rhombus.'),
    ('Which quadrilateral has exactly one pair of parallel sides and two right angles?', 'Trapezoid', ['Trapezoid', 'Parallelogram', 'Rectangle', 'Kite'], 'The shape has four sides.', 'Only one pair of opposite sides is parallel.', 'The answer is Trapezoid.'),
    ('Which quadrilateral has two pairs of opposite sides parallel, no right angles, and sides that are not all equal?', 'Parallelogram', ['Parallelogram', 'Rectangle', 'Rhombus', 'Trapezoid'], 'The shape has two pairs of parallel sides.', 'It has no right angles and its sides are not all equal.', 'The answer is Parallelogram.'),
    ('Which quadrilateral has two pairs of adjacent sides equal and one pair of opposite angles equal?', 'Kite', ['Kite', 'Square', 'Trapezoid', 'Parallelogram'], 'The shape has four sides.', 'The equal sides are next to each other in two pairs.', 'The answer is Kite.'),
    ('Which quadrilateral has all angles 90° and opposite sides equal, but adjacent sides are not equal?', 'Rectangle', ['Rectangle', 'Square', 'Rhombus', 'Trapezoid'], 'The shape has four right angles.', 'Adjacent sides are not equal, so it is not a square.', 'The answer is Rectangle.'),
    // Shape B: true statement form.
    ('Which statement about a square is true?', 'All four sides are equal.', ['All four sides are equal.', 'Only one pair of sides is parallel.', 'All angles are obtuse.', 'It has three sides.'], 'A square is a quadrilateral.', 'All of its sides match in length.', 'The true statement is: All four sides are equal.'),
    ('Which statement about a trapezoid is true?', 'It has exactly one pair of parallel sides.', ['It has exactly one pair of parallel sides.', 'All sides are equal.', 'All angles are 90°.', 'It has no parallel sides.'], 'A trapezoid is a quadrilateral.', 'One pair of opposite sides is parallel and the other pair is not.', 'The true statement is: It has exactly one pair of parallel sides.'),
    ('Which statement about a kite is true?', 'Two pairs of adjacent sides are equal.', ['Two pairs of adjacent sides are equal.', 'All angles are 90°.', 'Both pairs of opposite sides are parallel.', 'All sides are equal.'], 'A kite is a quadrilateral.', 'The equal sides sit next to each other.', 'The true statement is: Two pairs of adjacent sides are equal.'),
    ('Which statement about a parallelogram is true?', 'Opposite sides are parallel and equal.', ['Opposite sides are parallel and equal.', 'All angles are 90°.', 'All sides are equal.', 'It has exactly one pair of parallel sides.'], 'A parallelogram is a quadrilateral.', 'Both pairs of opposite sides run parallel and match in length.', 'The true statement is: Opposite sides are parallel and equal.'),
    // Shape C: not a quadrilateral.
    ('Which shape is not a quadrilateral?', 'Triangle', ['Triangle', 'Square', 'Rectangle', 'Kite'], 'A quadrilateral has four sides.', 'A triangle has three sides.', 'The answer is Triangle.'),
    ('One of these shapes has five sides instead of four. Which shape is not a quadrilateral?', 'Pentagon', ['Pentagon', 'Rhombus', 'Trapezoid', 'Parallelogram'], 'A quadrilateral has four sides.', 'A pentagon has five sides.', 'The answer is Pentagon.'),
    // Shape D: two clue descriptions.
    ('A quadrilateral has no parallel sides, but two pairs of adjacent sides are equal. What is it?', 'Kite', ['Kite', 'Square', 'Trapezoid', 'Parallelogram'], 'The shape has four sides and no parallel sides.', 'The equal sides are next to each other.', 'The answer is Kite.'),
    ('A quadrilateral has all sides equal, diagonals that are equal, and all angles 90°. What is it?', 'Square', ['Square', 'Rhombus', 'Rectangle', 'Kite'], 'The shape has four equal sides.', 'Equal diagonals and right angles complete the picture.', 'The answer is Square.'),
    ('A quadrilateral has both pairs of opposite sides parallel, diagonals that are equal, and sides that are not all equal. What is it?', 'Rectangle', ['Rectangle', 'Square', 'Rhombus', 'Trapezoid'], 'The shape has two pairs of parallel sides.', 'Its diagonals are equal but its sides are not all equal.', 'The answer is Rectangle.'),
    ('A quadrilateral has exactly one pair of parallel sides, and those sides have different lengths. What is it?', 'Trapezoid', ['Trapezoid', 'Parallelogram', 'Kite', 'Rectangle'], 'The shape has four sides.', 'Only one pair of opposite sides is parallel.', 'The answer is Trapezoid.'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      _x(
        id: 'x6qu${i + 1}',
        strand: Strand.spatial,
        topic: 'Quadrilaterals',
        q: items[i].$1,
        v: 0,
        ans: items[i].$2,
        distractors: items[i].$3.sublist(1),
        steps: [items[i].$4, items[i].$5, items[i].$6],
        hint: 'Think about the sides and the angles.',
      ),
  ];
}

// Spatial: Surface area of a rectangular prism. 16 drills.
List<MathExercise> _surfAreaX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Add up all six faces. Opposite faces match.';
  List<String> saSteps(int l, int w, int h) => [
        'Surface area is the total of all six faces.',
        'Front and back: 2 × ($l × $w) = ${2 * l * w}.',
        'Top and bottom: 2 × ($l × $h) = ${2 * l * h}.',
        'Sides: 2 × ($w × $h) = ${2 * w * h}.',
        '${2 * l * w} + ${2 * l * h} + ${2 * w * h} = ${2 * (l * w + l * h + w * h)} square centimetres.',
      ];
  int sa(int l, int w, int h) => 2 * (l * w + l * h + w * h);
  // Shape A: plain form with new dimensions.
  for (final p in [(9, 4, 3), (6, 6, 2), (11, 3, 5), (5, 7, 2)]) {
    final i = 'x6sa${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Surface area of a rectangular prism', q: 'A rectangular prism is ${p.$1} cm long, ${p.$2} cm wide, and ${p.$3} cm tall. What is its surface area in square centimetres?', v: sa(p.$1, p.$2, p.$3).toDouble(), deltas: [10, -10, 4, -4, 20], steps: saSteps(p.$1, p.$2, p.$3), hint: hint));
  }
  // Shape B: story form, wrapping a gift box.
  for (final p in [(7, 5, 3), (10, 4, 4), (6, 3, 6), (8, 8, 3)]) {
    final i = 'x6sa${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Surface area of a rectangular prism', q: 'A gift box is ${p.$1} cm long, ${p.$2} cm wide, and ${p.$3} cm tall. How much wrapping paper is needed to cover the whole box, in square centimetres?', v: sa(p.$1, p.$2, p.$3).toDouble(), deltas: [10, -10, 4, -4, 20], steps: saSteps(p.$1, p.$2, p.$3), hint: hint));
  }
  // Shape C: cube form.
  for (final s in [4, 7, 9, 11]) {
    final i = 'x6sa${++n}';
    final v = (6 * s * s).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Surface area of a rectangular prism', q: 'A cube has edges of $s cm. What is its surface area in square centimetres?', v: v, deltas: [10, -10, 4, -4, 20], steps: ['A cube has six faces that are all the same.', 'Each face is $s × $s = ${s * s} square centimetres.', 'Six faces give 6 × ${s * s} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: error form.
  for (final p in [(5, 4, 3), (6, 2, 4), (9, 3, 2), (4, 6, 5)]) {
    final i = 'x6sa${++n}';
    final claim = 2 * (p.$1 + p.$2 + p.$3);
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Surface area of a rectangular prism', q: 'A student found the surface area of a prism that is ${p.$1} cm long, ${p.$2} cm wide, and ${p.$3} cm tall by adding the three sides and doubling, getting $claim. What is the correct surface area in square centimetres?', v: sa(p.$1, p.$2, p.$3).toDouble(), deltas: [10, -10, 4, -4, 20], steps: saSteps(p.$1, p.$2, p.$3), hint: hint));
  }
  return out;
}

// Spatial: Transformations. 16 drills.
List<MathExercise> _transX6() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Sliding left or right changes x. Sliding up or down changes y.';
  String point(int x, int y) => '(${fmtNum(x.toDouble())}, ${fmtNum(y.toDouble())})';
  void add(String q, int ax, int ay, List<String> steps) {
    final i = 'x6tr${++n}';
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Transformations', q: q, v: 0, ans: point(ax, ay), distractors: [point(ax + 1, ay), point(ax, ay + 1), point(ax - 1, ay)], steps: steps, hint: hint));
  }

  // Shape A: slides with new points and moves.
  for (final p in [(4, 2, 0, -5), (-5, 3, 2, 0), (1, -4, 0, 4), (-2, -6, 5, 0)]) {
    final nx = p.$1 + p.$3;
    final ny = p.$2 + p.$4;
    final move = p.$3 != 0 ? 'slid ${p.$3.abs()} squares to the ${p.$3 > 0 ? 'right' : 'left'}' : 'slid ${p.$4.abs()} squares ${p.$4 > 0 ? 'up' : 'down'}';
    add('A point at ${point(p.$1, p.$2)} is $move. Where does it land?', nx, ny, [p.$3 != 0 ? 'Sliding left or right changes x.' : 'Sliding up or down changes y.', p.$3 != 0 ? '${fmtNum(p.$1.toDouble())} ${p.$3 > 0 ? '+' : minus} ${p.$3.abs()} = ${fmtNum(nx.toDouble())}, and y stays ${fmtNum(p.$2.toDouble())}.' : '${fmtNum(p.$2.toDouble())} ${p.$4 > 0 ? '+' : minus} ${p.$4.abs()} = ${fmtNum(ny.toDouble())}, and x stays ${fmtNum(p.$1.toDouble())}.']);
  }
  // Shape B: flip over the x axis.
  for (final p in [(3, 4), (-2, 5), (6, -1), (-4, -3)]) {
    add('A point at ${point(p.$1, p.$2)} is flipped over the x axis. Where does it land?', p.$1, -p.$2, ['A flip over the x axis keeps x the same and changes the sign of y.', 'y changes from ${fmtNum(p.$2.toDouble())} to ${fmtNum((-p.$2).toDouble())}, and x stays ${fmtNum(p.$1.toDouble())}.']);
  }
  // Shape C: flip over the y axis.
  for (final p in [(5, 2), (-3, 6), (2, -4), (-1, -7)]) {
    add('A point at ${point(p.$1, p.$2)} is flipped over the y axis. Where does it land?', -p.$1, p.$2, ['A flip over the y axis changes the sign of x and keeps y the same.', 'x changes from ${fmtNum(p.$1.toDouble())} to ${fmtNum((-p.$1).toDouble())}, and y stays ${fmtNum(p.$2.toDouble())}.']);
  }
  // Shape D: inverse slide, find the start.
  for (final p in [(5, 3, 4, 'right'), (-1, 2, 3, 'left'), (4, 6, 5, 'up'), (-2, -5, 4, 'down')]) {
    final sx = p.$4 == 'right' ? p.$1 - p.$3 : p.$4 == 'left' ? p.$1 + p.$3 : p.$1;
    final sy = p.$4 == 'up' ? p.$2 - p.$3 : p.$4 == 'down' ? p.$2 + p.$3 : p.$2;
    final dirPhrase = (p.$4 == 'right' || p.$4 == 'left') ? 'to the ${p.$4}' : p.$4;
    add('A point lands at ${point(p.$1, p.$2)} after sliding ${p.$3} squares $dirPhrase. Where did it start?', sx, sy, ['Work backwards from the landing point.', 'Undo the slide of ${p.$3} squares $dirPhrase: the start is ${point(sx, sy)}.']);
  }
  return out;
}

// Spatial: Volume of a rectangular prism. 16 drills.
List<MathExercise> _volumeX() {
  final out = <MathExercise>[];
  var n = 0;
  const hint = 'Multiply all three sides together.';
  // Shape A: plain form with new dimensions.
  for (final p in [(7, 3, 6), (9, 5, 3), (11, 4, 2), (6, 8, 5)]) {
    final i = 'x6vp${++n}';
    final v = (p.$1 * p.$2 * p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Volume of a rectangular prism', q: 'A rectangular prism is ${p.$1} cm long, ${p.$2} cm wide, and ${p.$3} cm high. What is its volume?', v: v, deltas: [10, -10, 20, -20, 5], steps: ['Volume is length times width times height.', '${p.$1} × ${p.$2} × ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape B: story form, storage box.
  for (final p in [(8, 6, 4), (12, 5, 3), (9, 2, 7), (15, 4, 3)]) {
    final i = 'x6vp${++n}';
    final v = (p.$1 * p.$2 * p.$3).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Volume of a rectangular prism', q: 'A storage box is ${p.$1} cm long, ${p.$2} cm wide, and ${p.$3} cm high. What is its volume in cubic centimetres?', v: v, deltas: [10, -10, 20, -20, 5], steps: ['Volume is length times width times height.', '${p.$1} × ${p.$2} × ${p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape C: missing height.
  for (final p in [(120, 6, 4), (168, 7, 3), (96, 8, 6), (150, 10, 5)]) {
    final i = 'x6vp${++n}';
    final v = (p.$1 ~/ (p.$2 * p.$3)).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Volume of a rectangular prism', q: 'A rectangular prism has a volume of ${p.$1} cubic centimetres. It is ${p.$2} cm long and ${p.$3} cm wide. How high is it, in centimetres?', v: v, deltas: [1, -1, 2, -2, 5], steps: ['The base area is ${p.$2} × ${p.$3} = ${p.$2 * p.$3} square centimetres.', 'The height is the volume divided by the base area: ${p.$1} ÷ ${p.$2 * p.$3} = ${fmtNum(v)}.'], hint: hint));
  }
  // Shape D: cube form.
  for (final s in [5, 7, 9, 4]) {
    final i = 'x6vp${++n}';
    final v = (s * s * s).toDouble();
    out.add(_x(id: i, strand: Strand.spatial, topic: 'Volume of a rectangular prism', q: 'A cube has edges of $s cm. What is its volume in cubic centimetres?', v: v, deltas: [10, -10, 20, -20, 5], steps: ['Volume is length times width times height, and all sides of a cube are $s.', '$s × $s × $s = ${fmtNum(v)}.'], hint: hint));
  }
  return out;
}
