// Grade 7 extra drills: deepens every grade 7 topic pool to at
// least 22 distinct questions with at least 4 distinct shapes.
// Answers and steps are computed from the operands in code.
// All user facing text avoids dashes; negatives come from
// fmtNum or the minus const.

import '../models.dart';
import 'builders.dart';

MathExercise _num(
  String id,
  Strand strand,
  String topic,
  String question,
  double value,
  List<String> steps,
  String hint, {
  List<double> deltas = const [1, -1, 2, -2, 10],
}) {
  return drill(
    id: id,
    grade: GradeLevel.seven,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: value,
    options: numOptions(value, deltas, id),
    steps: steps,
    hint: hint,
  );
}

MathExercise _txt(
  String id,
  Strand strand,
  String topic,
  String question,
  double value,
  String answerText,
  List<String> distractors,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.seven,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: value,
    answerText: answerText,
    options: strOptions(answerText, distractors, id),
    steps: steps,
    hint: hint,
  );
}

String _m(double v) => '\$${fmtNum(v)}';

/// A decimal shown with up to three decimal places, so a value
/// like 0.125 is not rounded away to two places.
String _decText(double v) {
  var s = v.toStringAsFixed(3);
  while (s.endsWith('0')) {
    s = s.substring(0, s.length - 1);
  }
  if (s.endsWith('.')) s = s.substring(0, s.length - 1);
  return s;
}

List<MathExercise> get grade7MoreDrills => [
  ..._x7likeTerms(),
  ..._x7equations(),
  ..._x7evaluate(),
  ..._x7inequalities(),
  ..._x7patterns(),
  ..._x7proportion(),
  ..._x7dependent(),
  ..._x7independent(),
  ..._x7meanChanges(),
  ..._x7circleGraph(),
  ..._x7budgets(),
  ..._x7loanRates(),
  ..._x7exchange(),
  ..._x7exchangeCadUs(),
  ..._x7interest(),
  ..._x7intAddSub(),
  ..._x7equivalents(),
  ..._x7rationalOrder(),
  ..._x7divFractions(),
  ..._x7divIntegers(),
  ..._x7exponents(),
  ..._x7factors(),
  ..._x7fracUnlike(),
  ..._x7fracDecPct(),
  ..._x7mult4(),
  ..._x7decimals(),
  ..._x7multFractions(),
  ..._x7multIntegers(),
  ..._x7numbersBetween(),
  ..._x7orderOps(),
  ..._x7pctChange(),
  ..._x7rounding(),
  ..._x7wholeNumbers(),
  ..._x7circleArea(),
  ..._x7circumference(),
  ..._x7scale(),
  ..._x7cylinderSA(),
  ..._x7transformations(),
  ..._x7volumeCapacity(),
  ..._x7cylinderVolume(),
];

List<MathExercise> _x7likeTerms() {
  const t = 'Combining like terms';
  final out = <MathExercise>[];
  const aItems = [(2, 3, 5, 1), (4, 2, 1, 6), (3, 5, 2, 4), (6, 1, 2, 3)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b, c, d) = aItems[i];
    final ans = '${a + c}x + ${b + d}y';
    out.add(
      _txt(
        'x7lt${i + 1}',
        Strand.algebra,
        t,
        'Simplify ${a}x + ${b}y + ${c}x + ${d}y.',
        0,
        ans,
        ['${a + c}x + ${b}y', '${a}x + ${b + d}y', '${a + c + 1}x + ${b + d}y'],
        [
          'Group the x terms: ${a}x + ${c}x = ${a + c}x.',
          'Group the y terms: ${b}y + ${d}y = ${b + d}y.',
          'The simplest form is $ans.',
        ],
        'Only terms with the same letter can be combined.',
      ),
    );
  }
  const bItems = [(3, 4), (5, 2), (6, 7), (2, 9)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b) = bItems[i];
    final ans = '${a + b}x';
    out.add(
      _txt(
        'x7lt${i + 5}',
        Strand.algebra,
        t,
        'One crate holds ${a}x bolts and another holds ${b}x bolts. Write the total number of bolts in simplest form.',
        0,
        ans,
        ['${a * b}x', '${a + b + 2}x', '${a + b - 1}x'],
        [
          'Add the like terms: ${a}x + ${b}x.',
          '$a + $b = ${a + b}.',
          'The total in simplest form is $ans.',
        ],
        'Crates with the same letter combine by adding.',
      ),
    );
  }
  const cItems = [(4, 3, 2), (7, 2, 3), (5, 4, 1)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, c) = cItems[i];
    final wrong = '${a + b}x + ${c}y';
    final ans = '${a + c}x + ${b}y';
    out.add(
      _txt(
        'x7lt${i + 9}',
        Strand.algebra,
        t,
        'Sam simplified ${a}x + ${b}y + ${c}x as $wrong. What is the correct simplification?',
        0,
        ans,
        [wrong, '${a + c}x + ${b + c}y', '${a}x + ${b}y'],
        [
          'The x terms are ${a}x and ${c}x, and they combine to ${a + c}x.',
          'The y term ${b}y does not change.',
          'The correct simplification is $ans.',
        ],
        'Check which terms share the same letter.',
      ),
    );
  }
  const dItems = [(3, 4), (5, 2), (2, 7)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b) = dItems[i];
    final ans = '${4 * a}x + ${4 * b}';
    out.add(
      _txt(
        'x7lt${i + 12}',
        Strand.algebra,
        t,
        'A square has side length ${a}x + $b. Its perimeter is written as ${a}x + $b + ${a}x + $b + ${a}x + $b + ${a}x + $b. Simplify the perimeter.',
        0,
        ans,
        ['${2 * a}x + ${2 * b}', '${a}x + ${4 * b}', '${4 * a}x + $b'],
        [
          'Add the x terms: $a + $a + $a + $a = ${4 * a}, giving ${4 * a}x.',
          'Add the numbers: $b + $b + $b + $b = ${4 * b}.',
          'The perimeter in simplest form is $ans.',
        ],
        'Combine the x terms and the plain numbers separately.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7equations() {
  const t = 'Equations with x on both sides';
  final out = <MathExercise>[];
  // Each item is (a, c, x0, b) and d is built so x0 solves it.
  const aItems = [(5, 2, 4, 3), (4, 1, 5, 2), (6, 3, 3, 4), (7, 2, 2, 5)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, c, x0, b) = aItems[i];
    final d = b + (a - c) * x0;
    out.add(
      _num(
        'x7eq${i + 1}',
        Strand.algebra,
        t,
        'Solve for x. ${a}x + $b = ${c}x + $d',
        x0.toDouble(),
        [
          'Take ${c}x away from both sides: ${a - c}x + $b = $d.',
          'Take $b away from both sides: ${a - c}x = ${d - b}.',
          'Divide both sides by ${a - c}: x = $x0.',
        ],
        'Get all the x terms on one side first.',
      ),
    );
  }
  const bItems = [(3, 1, 6, 10), (4, 2, 5, 8), (5, 2, 4, 6), (6, 3, 3, 12)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, c, x0, b) = bItems[i];
    final d = b + (a - c) * x0;
    out.add(
      _num(
        'x7eq${i + 5}',
        Strand.algebra,
        t,
        'Plan A costs ${_m(b.toDouble())} to join plus ${_m(a.toDouble())} per month. Plan B costs ${_m(d.toDouble())} to join plus ${_m(c.toDouble())} per month. After how many months do the two plans cost the same?',
        x0.toDouble(),
        [
          'Set the costs equal: ${a}x + $b = ${c}x + $d.',
          'Take ${c}x away from both sides: ${a - c}x + $b = $d, then take $b away: ${a - c}x = ${d - b}.',
          'Divide by ${a - c}: the plans cost the same after $x0 months.',
        ],
        'Write both costs with x for the number of months and set them equal.',
      ),
    );
  }
  const cItems = [(4, 2, 5, 3), (5, 1, 4, 2), (6, 2, 3, 5)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, c, x0, b) = cItems[i];
    final d = (a - c) * x0 - b;
    out.add(
      _num(
        'x7eq${i + 9}',
        Strand.algebra,
        t,
        'What value of x makes ${a}x $minus $b equal to ${c}x + $d?',
        x0.toDouble(),
        [
          'Set them equal: ${a}x $minus $b = ${c}x + $d.',
          'Take ${c}x away from both sides and add $b to both sides: ${a - c}x = ${d + b}.',
          'Divide both sides by ${a - c}: x = $x0.',
        ],
        'Set the two expressions equal and gather the x terms.',
      ),
    );
  }
  const dItems = [(5, 3, 4, 1), (3, 1, 6, 2), (6, 4, 5, 3)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, c, x0, b) = dItems[i];
    final d = b + (a - c) * x0;
    final wrong = x0 + 2;
    out.add(
      _num(
        'x7eq${i + 12}',
        Strand.algebra,
        t,
        'Sam solved ${a}x + $b = ${c}x + $d and got x = $wrong. What is the correct value of x?',
        x0.toDouble(),
        [
          'Take ${c}x away from both sides: ${a - c}x + $b = $d.',
          'Take $b away from both sides: ${a - c}x = ${d - b}.',
          'Divide both sides by ${a - c}: the correct value is x = $x0.',
        ],
        'Solve it yourself step by step and compare.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7evaluate() {
  const t = 'Evaluating expressions';
  final out = <MathExercise>[];
  const aItems = [(2, 3, 4, 5), (3, 2, 6, 3), (4, 1, 3, 7), (5, 2, 2, 6)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b, x, y) = aItems[i];
    final v = a * x + b * y;
    out.add(
      _num(
        'x7ev${i + 1}',
        Strand.algebra,
        t,
        'Find the value of ${a}x + ${b}y when x = $x and y = $y.',
        v.toDouble(),
        [
          'Swap in the values: $a × $x + $b × $y.',
          '$a × $x = ${a * x} and $b × $y = ${b * y}.',
          '${a * x} + ${b * y} = $v.',
        ],
        'Swap each letter for its number, then work it out.',
      ),
    );
  }
  const bItems = [(3, 5, 4), (2, 7, 3), (6, 2, 5), (4, 4, 6)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b, x) = bItems[i];
    final v = a * x - b;
    out.add(
      _num(
        'x7ev${i + 5}',
        Strand.algebra,
        t,
        'Find the value of ${a}x $minus $b when x = $x.',
        v.toDouble(),
        [
          'Swap in the value: $a × $x $minus $b.',
          '$a × $x = ${a * x}.',
          '${a * x} $minus $b = ${fmtNum(v.toDouble())}.',
        ],
        'Multiply first, then subtract.',
      ),
    );
  }
  const cItems = [(5, 3), (7, 2), (4, 5)];
  for (var i = 0; i < cItems.length; i++) {
    final (x, k) = cItems[i];
    final v = x * x + k * x;
    out.add(
      _num(
        'x7ev${i + 9}',
        Strand.algebra,
        t,
        'Evaluate x² + ${k}x when x = $x.',
        v.toDouble(),
        [
          'Swap in the value: $x² + $k × $x.',
          '$x² = ${x * x} and $k × $x = ${k * x}.',
          '${x * x} + ${k * x} = $v.',
        ],
        'A squared number means the number times itself.',
      ),
    );
  }
  const dItems = [(2, 3, 5, 1), (3, 4, 2, 6), (5, 2, 3, 4)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, x, target) = dItems[i];
    // Solve a*x + b = result for the missing multiplier story:
    final v = a * x + b;
    out.add(
      _num(
        'x7ev${i + 12}',
        Strand.algebra,
        t,
        'Sam evaluated ${a}x + $b when x = $x and got ${v + target}. What is the correct value?',
        v.toDouble(),
        [
          'Swap in the value: $a × $x + $b.',
          '$a × $x = ${a * x}.',
          '${a * x} + $b = $v.',
        ],
        'Multiply before you add.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7inequalities() {
  const t = 'Inequalities';
  final out = <MathExercise>[];
  // Answers must truly satisfy the statement. Each item is
  // (a, b, rhs, answer) for a x + b < rhs, answer below bound.
  const aItems = [(2, 4, 18, 5), (3, 2, 20, 4), (4, 1, 25, 5), (5, 3, 28, 3)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b, rhs, ans) = aItems[i];
    final lv = a * ans + b;
    out.add(
      _num(
        'x7in${i + 1}',
        Strand.algebra,
        t,
        'Which number makes ${a}x + $b < $rhs true?',
        ans.toDouble(),
        [
          'Try x = $ans: $a × $ans + $b = $lv.',
          '$lv is less than $rhs, so the statement holds.',
          'A number that makes it true is $ans.',
        ],
        'Try a number and check whether the statement holds.',
      ),
    );
  }
  const bItems = [(2, 5, 9, 8), (3, 4, 13, 6), (4, 2, 14, 6), (5, 1, 21, 5)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b, rhs, ans) = bItems[i];
    final lv = a * ans - b;
    out.add(
      _num(
        'x7in${i + 5}',
        Strand.algebra,
        t,
        'Which number makes ${a}x $minus $b > $rhs true?',
        ans.toDouble(),
        [
          'Try x = $ans: $a × $ans $minus $b = $lv.',
          '$lv is greater than $rhs, so the statement holds.',
          'A number that makes it true is $ans.',
        ],
        'Try a number and check whether the statement holds.',
      ),
    );
  }
  const cItems = [(3, 6, 1), (2, 9, 3), (4, 10, 2)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, rhs, ans) = cItems[i];
    final lv = a * ans;
    out.add(
      _num(
        'x7in${i + 9}',
        Strand.algebra,
        t,
        'Which number makes ${a}x < $rhs true?',
        ans.toDouble(),
        [
          'Try x = $ans: $a × $ans = $lv.',
          '$lv is less than $rhs, so the statement holds.',
          'A number that makes it true is $ans.',
        ],
        'Think about which values keep the left side small.',
      ),
    );
  }
  const dItems = [(2, 3, 15, 4), (3, 1, 20, 5), (5, 2, 22, 3)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, rhs, ans) = dItems[i];
    final lv = a * ans + b;
    out.add(
      _num(
        'x7in${i + 12}',
        Strand.algebra,
        t,
        'A ride uses points given by ${a}x + $b, and riders need a total below $rhs points to enter the junior zone. Which number makes ${a}x + $b < $rhs true?',
        ans.toDouble(),
        [
          'Try x = $ans: $a × $ans + $b = $lv.',
          '$lv is less than $rhs, so the statement holds.',
          'A number that makes it true is $ans.',
        ],
        'Swap the number in and check the total.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7patterns() {
  const t = 'Patterns with integers';
  final out = <MathExercise>[];
  const aItems = [(4, 3, 5), (7, -2, 6), (-3, 4, 7), (12, -5, 5)];
  for (var i = 0; i < aItems.length; i++) {
    final (start, change, n) = aItems[i];
    final v = start + change * (n - 1);
    out.add(
      _num(
        'x7pi${i + 1}',
        Strand.algebra,
        t,
        'The terms of a pattern are ${fmtNum(start.toDouble())}, ${fmtNum((start + change).toDouble())}, ${fmtNum((start + 2 * change).toDouble())}, and so on. What is the ${ordinal(n)} term?',
        v.toDouble(),
        [
          'Each term changes by ${fmtNum(change.toDouble())} from the one before.',
          'From the 1st term to the ${ordinal(n)} term there are ${n - 1} steps of ${fmtNum(change.toDouble())}: ${n - 1} × ${fmtNum(change.toDouble())} = ${fmtNum((change * (n - 1)).toDouble())}.',
          '${fmtNum(start.toDouble())} + ${fmtNum((change * (n - 1)).toDouble())} = ${fmtNum(v.toDouble())}.',
        ],
        'Find the change between terms first.',
      ),
    );
  }
  const bItems = [(20, 3, 8), (5, 4, -4), (30, 2, 10)];
  for (var i = 0; i < bItems.length; i++) {
    final (start, n, target) = bItems[i];
    final change = (target - start) ~/ (n - 1);
    out.add(
      _num(
        'x7pi${i + 5}',
        Strand.algebra,
        t,
        'A pattern starts at $start and its ${ordinal(n)} term is ${fmtNum(target.toDouble())}. By how much does the pattern change each time?',
        change.toDouble(),
        [
          'From the 1st term to the ${ordinal(n)} term there are ${n - 1} equal steps.',
          'The total change is ${fmtNum(target.toDouble())} $minus $start = ${fmtNum((target - start).toDouble())}.',
          '${fmtNum((target - start).toDouble())} ÷ ${n - 1} = ${fmtNum(change.toDouble())}, so the pattern changes by ${fmtNum(change.toDouble())} each time.',
        ],
        'Divide the total change by the number of steps.',
      ),
    );
  }
  const cItems = [(2, 5, 4), (10, -3, 5), (6, 4, 6), (15, -4, 4)];
  for (var i = 0; i < cItems.length; i++) {
    final (start, change, n) = cItems[i];
    final v = start + change * (n - 1);
    out.add(
      _num(
        'x7pi${i + 8}',
        Strand.algebra,
        t,
        'A lift starts at floor $start of a tower. Each minute it moves ${fmtNum(change.toDouble())} floors, where a negative move means going down. What floor is it on after ${n - 1} minutes, counting the starting floor as minute zero and the floor it reaches as the ${ordinal(n)} position?',
        v.toDouble(),
        [
          'The lift makes ${n - 1} moves of ${fmtNum(change.toDouble())} floors: ${n - 1} × ${fmtNum(change.toDouble())} = ${fmtNum((change * (n - 1)).toDouble())}.',
          'Add the moves to the start: $start + ${fmtNum((change * (n - 1)).toDouble())}.',
          'The lift is on floor ${fmtNum(v.toDouble())}.',
        ],
        'Multiply the move by the number of minutes, then add the start.',
      ),
    );
  }
  const dItems = [(3, 2, 7), (4, 3, 10), (8, -2, 4)];
  for (var i = 0; i < dItems.length; i++) {
    final (start, change, term3) = dItems[i];
    final v = start + change * 4;
    out.add(
      _num(
        'x7pi${i + 12}',
        Strand.algebra,
        t,
        'Sam says the 5th term of the pattern starting at $start and changing by ${fmtNum(change.toDouble())} each time is ${v + 3}. The 3rd term is $term3. What is the correct 5th term?',
        v.toDouble(),
        [
          'Check the 3rd term: $start + 2 × ${fmtNum(change.toDouble())} = $term3, so the change is right.',
          'The 5th term is 4 steps on: $start + 4 × ${fmtNum(change.toDouble())} = ${fmtNum((start + change * 4).toDouble())}.',
          'The correct 5th term is ${fmtNum(v.toDouble())}.',
        ],
        'Count the steps from the first term.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7proportion() {
  const t = 'Proportional relationships';
  final out = <MathExercise>[];
  const aItems = [(2, 6, 9), (4, 12, 15), (5, 10, 12), (3, 12, 20)];
  for (var i = 0; i < aItems.length; i++) {
    final (per, base, ask) = aItems[i];
    // unit price story: base items cost base*per? Use unit rate form.
    final unit = base;
    final v = unit * ask ~/ per;
    out.add(
      _num(
        'x7pr${i + 1}',
        Strand.algebra,
        t,
        'A machine fills $per bottles in $base minutes at a steady rate. How many minutes does it take to fill $ask bottles?',
        v.toDouble(),
        [
          'Find the unit rate: $base ÷ $per = ${base ~/ per} minutes per bottle.',
          'Multiply by the new amount: ${base ~/ per} × $ask.',
          'It takes $v minutes.',
        ],
        'Find how long one bottle takes first.',
      ),
    );
  }
  const bItems = [(250, 5, 8), (120, 4, 9), (90, 3, 7), (300, 6, 4)];
  for (var i = 0; i < bItems.length; i++) {
    final (dist, hrs, ask) = bItems[i];
    final v = dist ~/ hrs * ask;
    out.add(
      _num(
        'x7pr${i + 5}',
        Strand.algebra,
        t,
        'A bus travels $dist km in $hrs hours at a steady speed. How many hours does a trip of $v km take at the same speed?',
        ask.toDouble(),
        [
          'Find the speed: $dist ÷ $hrs = ${dist ~/ hrs} km per hour.',
          'The trip is ${dist ~/ hrs * ask} km, and ${dist ~/ hrs * ask} ÷ ${dist ~/ hrs} = $ask.',
          'The trip takes $ask hours.',
        ],
        'Find the speed first, then divide the distance by it.',
      ),
    );
  }
  const cItems = [(4, 6, 12), (2, 9, 6), (5, 4, 15)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, ask) = cItems[i];
    final v = b * ask ~/ a;
    out.add(
      _num(
        'x7pr${i + 9}',
        Strand.algebra,
        t,
        'A paint mix uses $a parts blue for every $b parts white. How many parts white are needed with $ask parts blue?',
        v.toDouble(),
        [
          'Each part of blue needs $b ÷ $a parts white, and the mix scales evenly.',
          'Scale up: $ask ÷ $a = ${ask ~/ a} lots, and ${ask ~/ a} × $b = $v.',
          'You need $v parts white.',
        ],
        'Work out how many times bigger the new amount is.',
      ),
    );
  }
  const dItems = [(6, 15, 10), (8, 12, 6), (10, 25, 14)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, cost, ask) = dItems[i];
    final v = cost * ask ~/ a;
    final ansText = _m(v.toDouble());
    out.add(
      _txt(
        'x7pr${i + 12}',
        Strand.algebra,
        t,
        'Sam says $ask pens cost ${_m((v + 5).toDouble())} when $a pens cost ${_m(cost.toDouble())}. What is the correct cost of $ask pens?',
        v.toDouble(),
        ansText,
        [
          _m((v + 5).toDouble()),
          _m((v - 5).toDouble()),
          _m((v + 10).toDouble()),
        ],
        [
          'One pen costs $cost ÷ $a = ${_m(cost / a)}.',
          'Multiply by $ask: ${_m(cost / a)} × $ask = $ansText.',
          'The correct cost is $ansText.',
        ],
        'Find the cost of one pen first.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7dependent() {
  const t = 'Dependent events';
  final out = <MathExercise>[];
  // (red, blue, first colour code, second colour code)
  const aItems = [(3, 2), (2, 4), (4, 3), (5, 2)];
  for (var i = 0; i < aItems.length; i++) {
    final (r, g) = aItems[i];
    final total = r + g;
    final ans = fracStr(r * g, total * (total - 1));
    final av = r * g / (total * (total - 1));
    out.add(
      _txt(
        'x7de${i + 1}',
        Strand.data,
        t,
        'A bag has $r red marbles and $g green marbles. Two are drawn without replacement. What is the probability of drawing red first and green second?',
        av,
        ans,
        [
          fracStr(r * g + 1, total * (total - 1)),
          fracStr(g, total - 1),
          fracStr(r, total),
        ],
        [
          'The chance of red first is ${fracStr(r, total)}.',
          'One marble is gone, so the chance of green second is ${fracStr(g, total - 1)}.',
          'Multiply: ${fracStr(r, total)} × ${fracStr(g, total - 1)} = $ans.',
        ],
        'The second draw has one fewer marble in the bag.',
      ),
    );
  }
  const bItems = [(6, 3), (4, 4), (7, 2), (3, 5)];
  for (var i = 0; i < bItems.length; i++) {
    final (w, l) = bItems[i];
    final total = w + l;
    final ans = fracStr(w * (w - 1), total * (total - 1));
    final av = w * (w - 1) / (total * (total - 1));
    out.add(
      _txt(
        'x7de${i + 5}',
        Strand.data,
        t,
        'A team won $w games and lost $l games. Two game results are picked at random without replacement from the season record. What is the probability that both picks are wins?',
        av,
        ans,
        [
          fracStr(w * w, total * total),
          fracStr(w - 1, total - 1),
          fracStr(w, total),
        ],
        [
          'The chance the first pick is a win is ${fracStr(w, total)}.',
          'One win is used, so the chance the second pick is a win is ${fracStr(w - 1, total - 1)}.',
          'Multiply: ${fracStr(w, total)} × ${fracStr(w - 1, total - 1)} = $ans.',
        ],
        'After one win is picked, both counts drop by one.',
      ),
    );
  }
  const cItems = [(5, 3), (4, 2), (6, 4)];
  for (var i = 0; i < cItems.length; i++) {
    final (r, b) = cItems[i];
    final total = r + b;
    // Probability second is blue given counting both draws blue first? Use single draw after one red removed:
    final ans = fracStr(b, total - 1);
    final av = b / (total - 1);
    out.add(
      _txt(
        'x7de${i + 9}',
        Strand.data,
        t,
        'A bag has $r red marbles and $b blue marbles. One red marble is drawn and kept out of the bag. What is the probability that the next draw is blue?',
        av,
        ans,
        [fracStr(b, total), fracStr(b + 1, total), fracStr(r, total - 1)],
        [
          'After the red marble is kept out, ${total - 1} marbles are left.',
          'All $b blue marbles are still in the bag.',
          'The probability is ${fracStr(b, total - 1)} = $ans.',
        ],
        'Count what is left in the bag after the first draw.',
      ),
    );
  }
  const dItems = [(4, 2), (3, 3), (5, 4)];
  for (var i = 0; i < dItems.length; i++) {
    final (r, b) = dItems[i];
    final total = r + b;
    final wrong = fracStr(r * (r - 1), total * total);
    final ans = fracStr(r * (r - 1), total * (total - 1));
    final av = r * (r - 1) / (total * (total - 1));
    out.add(
      _txt(
        'x7de${i + 12}',
        Strand.data,
        t,
        'Sam says the probability of drawing two red marbles without replacement from a bag of $r red and $b blue marbles is $wrong. What is the correct probability?',
        av,
        ans,
        [wrong, fracStr(r, total), fracStr(r - 1, total)],
        [
          'The chance of red first is ${fracStr(r, total)}.',
          'The chance of red again is ${fracStr(r - 1, total - 1)} because one red and one marble in total are gone.',
          'Multiply: ${fracStr(r, total)} × ${fracStr(r - 1, total - 1)} = $ans.',
        ],
        'Without replacement means the bag shrinks for the second draw.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7independent() {
  const t = 'Independent events';
  final out = <MathExercise>[];
  const aItems = [3, 5, 2, 6];
  for (var i = 0; i < aItems.length; i++) {
    final n = aItems[i];
    final ans = fracStr(1, 12);
    out.add(
      _txt(
        'x7ie${i + 1}',
        Strand.data,
        t,
        'A spinner with 6 equal sections is spun and a coin is flipped. What is the probability of landing on $n and getting tails?',
        1 / 12,
        ans,
        ['1/6', '1/3', '1/2'],
        [
          'The chance of landing on $n is 1/6.',
          'The chance of tails is 1/2, and the two do not affect each other.',
          'Multiply: 1/6 × 1/2 = $ans.',
        ],
        'Multiply the two chances because the events are independent.',
      ),
    );
  }
  const bItems = [1, 2, 3, 5];
  for (var i = 0; i < bItems.length; i++) {
    final fav = bItems[i];
    final ans = fracStr(fav, 12);
    final av = fav / 12;
    const pool = ['1/2', '1/3', '1/6', '1/12', '2/3', '1/4', '5/12', '1/9'];
    final distr = [
      for (final p in pool)
        if (p != ans) p,
    ].sublist(0, 3);
    out.add(
      _txt(
        'x7ie${i + 5}',
        Strand.data,
        t,
        'A fair die is rolled and a coin is flipped. What is the probability of rolling one of $fav winning numbers out of the 6 die faces and getting heads?',
        av,
        ans,
        distr,
        [
          'The chance of a winning number is ${fracStr(fav, 6)}.',
          'The chance of heads is 1/2.',
          'Multiply: ${fracStr(fav, 6)} × 1/2 = $ans.',
        ],
        'The die and the coin do not affect each other.',
      ),
    );
  }
  const cItems = [2, 3, 4];
  for (var i = 0; i < cItems.length; i++) {
    final k = cItems[i];
    var den = 1;
    for (var j = 0; j < k; j++) {
      den *= 6;
    }
    final ans = fracStr(1, den);
    out.add(
      _txt(
        'x7ie${i + 9}',
        Strand.data,
        t,
        'A die is rolled $k times. What is the probability of rolling a 1 every time?',
        1 / den,
        ans,
        [fracStr(1, 6 * k), fracStr(k, den), '1/6'],
        [
          'Each roll has a 1/6 chance of being a 1.',
          'The rolls do not affect each other, so multiply 1/6 by itself $k times.',
          'The probability is $ans.',
        ],
        'Multiply the chance for each roll together.',
      ),
    );
  }
  const dItems = [(1, 4), (2, 3), (3, 6)];
  for (var i = 0; i < dItems.length; i++) {
    final (fav, total) = dItems[i];
    final ans = fracStr(fav, total * 2);
    final av = fav / (total * 2);
    out.add(
      _txt(
        'x7ie${i + 12}',
        Strand.data,
        t,
        'A card is drawn from a set where $fav of $total cards are stars, the card is put back, and a coin is flipped. What is the probability of drawing a star and getting heads?',
        av,
        ans,
        [
          for (final p in [
            '1/2',
            '1/3',
            '1/6',
            '1/12',
            '2/3',
            '1/4',
            '5/12',
            '1/9',
          ])
            if (p != ans) p,
        ].sublist(0, 3),
        [
          'Putting the card back keeps the chance of a star at ${fracStr(fav, total)}.',
          'The chance of heads is 1/2.',
          'Multiply: ${fracStr(fav, total)} × 1/2 = $ans.',
        ],
        'Replacement keeps the first chance the same.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7meanChanges() {
  const t = 'Mean, median, and mode changes';
  final out = <MathExercise>[];
  const aItems = [(2, 4, 9), (3, 5, 10), (6, 8, 13), (1, 7, 12)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b, added) = aItems[i];
    final oldMean = (a + b) / 2;
    final v = (a + b + added) / 3;
    out.add(
      _num(
        'x7mc${i + 1}',
        Strand.data,
        t,
        'The mean of $a and $b is ${fmtNum(oldMean)}. A new value of $added joins the set. What is the mean of the three values? Round your answer to two decimal places.',
        v,
        [
          'The total of the first two values is $a + $b = ${a + b}.',
          'Add the new value: ${a + b} + $added = ${a + b + added}.',
          'Divide by 3 values: ${a + b + added} ÷ 3 ${(a + b + added) % 3 == 0 ? '=' : '≈'} ${fmtNum(v)}.',
        ],
        'Add all the values, then divide by how many there are.',
      ),
    );
  }
  const bItems = [(4, 6, 8, 4), (5, 7, 9, 5), (10, 12, 14, 10), (3, 6, 9, 3)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b, c, removed) = bItems[i];
    final rest = [a, b, c].where((x) => x != removed).toList();
    final v = rest.reduce((x, y) => x + y) / rest.length;
    out.add(
      _num(
        'x7mc${i + 5}',
        Strand.data,
        t,
        'The set $a, $b, $c has the value $removed taken away. What is the median of the values that are left?',
        v,
        [
          'Taking $removed away leaves ${rest.join(' and ')}.',
          'With two values left, the median is halfway between them.',
          'The median of the values left is ${fmtNum(v)}.',
        ],
        'The median of two values is halfway between them.',
      ),
    );
  }
  const cItems = [(2, 2, 5, 9), (4, 7, 7, 1), (3, 8, 8, 6)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, c, added) = cItems[i];
    final counts = <int, int>{};
    for (final x in [a, b, c, added]) {
      counts[x] = (counts[x] ?? 0) + 1;
    }
    var mode = a;
    var best = 0;
    counts.forEach((k, v2) {
      if (v2 > best) {
        best = v2;
        mode = k;
      }
    });
    out.add(
      _num(
        'x7mc${i + 9}',
        Strand.data,
        t,
        'The set $a, $b, $c gains a new value of $added. What is the mode of the new set?',
        mode.toDouble(),
        [
          'Count how often each value shows up in $a, $b, $c, $added.',
          'The value $mode shows up $best times, more than any other.',
          'The mode of the new set is $mode.',
        ],
        'The mode is the value that shows up most often.',
      ),
    );
  }
  const dItems = [(5, 5, 8, 20), (2, 4, 4, 16), (6, 9, 9, 24)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, c, added) = dItems[i];
    final v = (a + b + c + added) / 4;
    out.add(
      _num(
        'x7mc${i + 12}',
        Strand.data,
        t,
        'Sam says adding $added to the set $a, $b, $c gives a mean of ${fmtNum(v + 2)}. What is the correct new mean?',
        v,
        [
          'Add all four values: $a + $b + $c + $added = ${a + b + c + added}.',
          'There are now 4 values.',
          '${a + b + c + added} ÷ 4 = ${fmtNum(v)}, so the correct new mean is ${fmtNum(v)}.',
        ],
        'Divide by the new count of values, not the old one.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7circleGraph() {
  const t = 'Reading a circle graph';
  final out = <MathExercise>[];
  // Graph: total T, percents (bus, walk, car, bike) as in existing.
  const aItems = [(400, 25), (300, 20), (500, 10), (240, 50)];
  for (var i = 0; i < aItems.length; i++) {
    final (total, pct) = aItems[i];
    final v = total * pct ~/ 100;
    out.add(
      _num(
        'x7cg${i + 1}',
        Strand.data,
        t,
        'A circle graph of $total students shows $pct% ride a bike to school, 40% take the bus, and the rest walk or ride in a car. How many students ride a bike?',
        v.toDouble(),
        [
          'Find $pct% of $total.',
          '$total × $pct ÷ 100 = $v.',
          '$v students ride a bike.',
        ],
        'A percent of a total means that part out of every hundred.',
      ),
    );
  }
  const bItems = [(200, 30, 45), (400, 25, 35), (300, 20, 50), (600, 15, 45)];
  for (var i = 0; i < bItems.length; i++) {
    final (total, p1, p2) = bItems[i];
    final v = total * (p1 + p2) ~/ 100;
    out.add(
      _num(
        'x7cg${i + 5}',
        Strand.data,
        t,
        'A circle graph of $total students shows $p1% walk and $p2% take the bus. How many students walk or take the bus in total?',
        v.toDouble(),
        [
          'Add the percents: $p1% + $p2% = ${p1 + p2}%.',
          'Find ${p1 + p2}% of $total: $total × ${p1 + p2} ÷ 100 = $v.',
          '$v students walk or take the bus.',
        ],
        'Add the two parts first, then find that percent of the total.',
      ),
    );
  }
  const cItems = [(200, 50, 25), (400, 60, 20), (300, 45, 15)];
  for (var i = 0; i < cItems.length; i++) {
    final (total, p1, p2) = cItems[i];
    final v = total * (p1 - p2) ~/ 100;
    out.add(
      _num(
        'x7cg${i + 9}',
        Strand.data,
        t,
        'On a circle graph of $total students, $p1% play soccer and $p2% play hockey. How many more students play soccer than hockey?',
        v.toDouble(),
        [
          'Soccer: $total × $p1 ÷ 100 = ${total * p1 ~/ 100}. Hockey: $total × $p2 ÷ 100 = ${total * p2 ~/ 100}.',
          'Take the smaller count away from the bigger count.',
          '${total * p1 ~/ 100} $minus ${total * p2 ~/ 100} = $v, so $v more students play soccer.',
        ],
        'Find each count, then compare them.',
      ),
    );
  }
  const dItems = [(200, 40, 90), (500, 20, 120), (400, 40, 150)];
  for (var i = 0; i < dItems.length; i++) {
    final (total, count, wrong) = dItems[i];
    final v = count * 100 ~/ total;
    out.add(
      _num(
        'x7cg${i + 12}',
        Strand.data,
        t,
        'A circle graph survey of $total students found $count students chose art. Sam labelled the art slice $wrong%. What percent of the students chose art?',
        v.toDouble(),
        [
          'Divide the part by the total: $count ÷ $total = ${fmtNum(count / total)}.',
          'Turn it into a percent by multiplying by 100.',
          '$count out of $total is $v%.',
        ],
        'Percent means the part divided by the total, times 100.',
        deltas: const [5, -5, 10, -10, 20],
      ),
    );
  }
  return out;
}

List<MathExercise> _x7budgets() {
  const t = 'Budgets for savings goals';
  final out = <MathExercise>[];
  const aItems = [
    (100, 60, 400),
    (150, 90, 480),
    (80, 50, 300),
    (200, 120, 640),
  ];
  for (var i = 0; i < aItems.length; i++) {
    final (earn, spend, goal) = aItems[i];
    final weekly = earn - spend;
    final v = goal ~/ weekly;
    out.add(
      _txt(
        'x7bu${i + 1}',
        Strand.financial,
        t,
        'Ana earns ${_m(earn.toDouble())} a week and spends ${_m(spend.toDouble())}, saving the rest. She wants to save ${_m(goal.toDouble())}. How many weeks of saving does she need?',
        v.toDouble(),
        '$v',
        ['${v + 2}', '${v - 1}', '${v + 5}'],
        [
          'Each week she saves $earn $minus $spend = ${_m(weekly.toDouble())}.',
          'Divide the goal by the weekly saving: $goal ÷ $weekly = $v.',
          'She needs $v weeks.',
        ],
        'Find the weekly saving first, then divide the goal by it.',
      ),
    );
  }
  const bItems = [(90, 65, 6), (140, 100, 9), (75, 45, 8), (180, 130, 7)];
  for (var i = 0; i < bItems.length; i++) {
    final (earn, spend, weeks) = bItems[i];
    final v = (earn - spend) * weeks;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7bu${i + 5}',
        Strand.financial,
        t,
        'Ben earns ${_m(earn.toDouble())} a week, spends ${_m(spend.toDouble())}, and saves the rest. How much has he saved after $weeks weeks?',
        v.toDouble(),
        ans,
        [
          _m((v + 25).toDouble()),
          _m((v - 25).toDouble()),
          _m((v + 50).toDouble()),
        ],
        [
          'Each week he saves $earn $minus $spend = ${_m((earn - spend).toDouble())}.',
          'Multiply by $weeks weeks: ${earn - spend} × $weeks = $v.',
          'He has saved $ans.',
        ],
        'Weekly saving times the number of weeks.',
      ),
    );
  }
  const cItems = [(500, 35, 10), (800, 45, 8), (400, 25, 6)];
  for (var i = 0; i < cItems.length; i++) {
    final (goal, weekly, weeks) = cItems[i];
    final saved = weekly * weeks;
    final v = goal - saved;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7bu${i + 9}',
        Strand.financial,
        t,
        'Cara wants to save ${_m(goal.toDouble())} for a bike. She saves ${_m(weekly.toDouble())} a week. How much more does she need after $weeks weeks?',
        v.toDouble(),
        ans,
        [
          _m((v + 20).toDouble()),
          _m((v - 20).toDouble()),
          _m(saved.toDouble()),
        ],
        [
          'In $weeks weeks she saves $weekly × $weeks = ${_m(saved.toDouble())}.',
          'Take that away from the goal: $goal $minus $saved = $v.',
          'She still needs $ans.',
        ],
        'Work out what she has saved, then take it away from the goal.',
      ),
    );
  }
  const dItems = [(60, 40, 12, 260), (100, 70, 10, 320), (85, 55, 9, 300)];
  for (var i = 0; i < dItems.length; i++) {
    final (earn, spend, weeks, wrong) = dItems[i];
    final v = (earn - spend) * weeks;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7bu${i + 12}',
        Strand.financial,
        t,
        'Sam says that earning ${_m(earn.toDouble())} a week and spending ${_m(spend.toDouble())} saves ${_m(wrong.toDouble())} in $weeks weeks. What is the correct amount saved?',
        v.toDouble(),
        ans,
        [
          _m(wrong.toDouble()),
          _m((v + 40).toDouble()),
          _m((v - 20).toDouble()),
        ],
        [
          'Each week the saving is $earn $minus $spend = ${_m((earn - spend).toDouble())}.',
          'In $weeks weeks: ${earn - spend} × $weeks = $v.',
          'The correct amount saved is $ans.',
        ],
        'Check the weekly saving before multiplying.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7loanRates() {
  const t = 'Comparing loan rates';
  final out = <MathExercise>[];
  const aItems = [(4, 7, 800), (3, 6, 1500), (5, 8, 600), (2, 6, 2000)];
  for (var i = 0; i < aItems.length; i++) {
    final (ra, rb, amt) = aItems[i];
    final ia = amt * ra ~/ 100;
    final ans = _m(ia.toDouble());
    out.add(
      _txt(
        'x7lr${i + 1}',
        Strand.financial,
        t,
        'Bank A charges $ra% interest on a ${_m(amt.toDouble())} loan and Bank B charges $rb% on the same loan. How much interest does Bank A charge?',
        ia.toDouble(),
        ans,
        [
          _m((amt * rb ~/ 100).toDouble()),
          _m((ia + 10).toDouble()),
          _m((ia - 5).toDouble()),
        ],
        [
          'Interest is the percent of the loan: $amt × $ra ÷ 100.',
          '$amt × $ra ÷ 100 = $ia.',
          'Bank A charges $ans.',
        ],
        'Interest for one year is the rate percent of the amount.',
      ),
    );
  }
  const bItems = [
    (5, 9, 1000, 2),
    (4, 6, 500, 3),
    (3, 7, 2000, 2),
    (6, 8, 800, 2),
  ];
  for (var i = 0; i < bItems.length; i++) {
    final (ra, rb, amt, years) = bItems[i];
    final diff = amt * (rb - ra) ~/ 100 * years;
    final ans = _m(diff.toDouble());
    out.add(
      _txt(
        'x7lr${i + 5}',
        Strand.financial,
        t,
        'Bank A charges $ra% a year on a ${_m(amt.toDouble())} loan and Bank B charges $rb% a year. How much less interest does Bank A charge over $years years?',
        diff.toDouble(),
        ans,
        [
          _m((diff + 20).toDouble()),
          _m((diff - 10).toDouble()),
          _m((amt * (rb - ra) ~/ 100).toDouble()),
        ],
        [
          'Each year Bank A charges ${_m((amt * ra ~/ 100).toDouble())} and Bank B charges ${_m((amt * rb ~/ 100).toDouble())}, a difference of ${_m((amt * (rb - ra) ~/ 100).toDouble())}.',
          'Over $years years: ${amt * (rb - ra) ~/ 100} × $years = $diff.',
          'Bank A charges $ans less.',
        ],
        'Find the yearly difference, then multiply by the years.',
      ),
    );
  }
  const cItems = [(1200, 5, 4), (900, 6, 3), (1600, 4, 2)];
  for (var i = 0; i < cItems.length; i++) {
    final (amt, ra, rb) = cItems[i];
    final v = amt * (ra - rb) ~/ 100;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7lr${i + 9}',
        Strand.financial,
        t,
        'A loan of ${_m(amt.toDouble())} at $ra% costs more than the same loan at $rb%. How much more interest does the $ra% loan cost?',
        v.toDouble(),
        ans,
        [
          _m((v + 12).toDouble()),
          _m((v - 8).toDouble()),
          _m((amt * ra ~/ 100).toDouble()),
        ],
        [
          'At $ra% the interest is ${_m((amt * ra ~/ 100).toDouble())} and at $rb% it is ${_m((amt * rb ~/ 100).toDouble())}.',
          'Take the smaller away from the bigger: ${amt * ra ~/ 100} $minus ${amt * rb ~/ 100} = $v.',
          'The $ra% loan costs $ans more.',
        ],
        'Work out both interest amounts and compare.',
      ),
    );
  }
  const dItems = [(1000, 5, 7, 30), (600, 4, 9, 40), (2000, 3, 5, 50)];
  for (var i = 0; i < dItems.length; i++) {
    final (amt, ra, rb, wrong) = dItems[i];
    final v = amt * (rb - ra) ~/ 100;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7lr${i + 12}',
        Strand.financial,
        t,
        'Sam says Bank A at $ra% charges ${_m(wrong.toDouble())} less interest than Bank B at $rb% on a ${_m(amt.toDouble())} loan. What is the correct difference?',
        v.toDouble(),
        ans,
        [_m(wrong.toDouble()), _m((v + 15).toDouble()), _m((v - 5).toDouble())],
        [
          'Bank A interest: ${_m((amt * ra ~/ 100).toDouble())}. Bank B interest: ${_m((amt * rb ~/ 100).toDouble())}.',
          'The difference is ${amt * rb ~/ 100} $minus ${amt * ra ~/ 100} = $v.',
          'The correct difference is $ans.',
        ],
        'Compute each interest amount on its own first.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7exchange() {
  const t = 'Exchange rates';
  final out = <MathExercise>[];
  const aItems = [(1.4, 30), (1.25, 40), (1.5, 24), (1.2, 50)];
  for (var i = 0; i < aItems.length; i++) {
    final (rate, amt) = aItems[i];
    final v = rate * amt;
    final ans = _m(v);
    out.add(
      _txt(
        'x7ex${i + 1}',
        Strand.financial,
        t,
        'The exchange rate is 1 US dollar = ${fmtNum(rate)} Canadian dollars. How many Canadian dollars is $amt US dollars?',
        v,
        ans,
        [_m(v + 5), _m(v - 5), _m(amt.toDouble())],
        [
          'Multiply the US amount by the rate: $amt × ${fmtNum(rate)}.',
          '$amt × ${fmtNum(rate)} = ${fmtNum(v)}.',
          '$amt US dollars is $ans.',
        ],
        'Multiply by the rate to go from US to Canadian dollars.',
      ),
    );
  }
  const bItems = [
    (1.45, 20, 'euros'),
    (1.6, 15, 'pounds'),
    (1.35, 60, 'US dollars'),
    (1.5, 36, 'euros'),
  ];
  for (var i = 0; i < bItems.length; i++) {
    final (rate, amt, name) = bItems[i];
    final v = rate * amt;
    final ans = _m(v);
    out.add(
      _txt(
        'x7ex${i + 5}',
        Strand.financial,
        t,
        'One traveller changes $amt $name into Canadian dollars at 1 unit = ${fmtNum(rate)} Canadian dollars. How many Canadian dollars does the traveller get?',
        v,
        ans,
        [_m(v - 4), _m(v + 6), _m(amt / rate)],
        [
          'Multiply the amount by the rate: $amt × ${fmtNum(rate)}.',
          '$amt × ${fmtNum(rate)} = ${fmtNum(v)}.',
          'The traveller gets $ans.',
        ],
        'Each unit is worth the rate in Canadian dollars.',
      ),
    );
  }
  const cItems = [(54, 1.35), (70, 1.4), (90, 1.5)];
  for (var i = 0; i < cItems.length; i++) {
    final (cad, rate) = cItems[i];
    final v = cad / rate;
    final ans = _m(v);
    out.add(
      _txt(
        'x7ex${i + 9}',
        Strand.financial,
        t,
        'At a rate of 1 US dollar = ${fmtNum(rate)} Canadian dollars, how many US dollars can you buy with ${_m(cad.toDouble())} Canadian?',
        v,
        ans,
        [_m(v + 10), _m(v * 2), _m(cad * rate)],
        [
          'Divide the Canadian amount by the rate: ${fmtNum(cad.toDouble())} ÷ ${fmtNum(rate)}.',
          '${fmtNum(cad.toDouble())} ÷ ${fmtNum(rate)} = ${fmtNum(v)}.',
          'You can buy $ans.',
        ],
        'Divide by the rate to go from Canadian to US dollars.',
      ),
    );
  }
  const dItems = [(1.35, 25, 40), (1.45, 12, 20), (1.25, 33, 40)];
  for (var i = 0; i < dItems.length; i++) {
    final (rate, wrong, amt) = dItems[i];
    final v = rate * amt;
    final ans = _m(v);
    out.add(
      _txt(
        'x7ex${i + 12}',
        Strand.financial,
        t,
        'Sam says $amt US dollars is ${_m(wrong.toDouble())} Canadian at a rate of 1 US dollar = ${fmtNum(rate)} Canadian dollars. What is the correct Canadian amount?',
        v,
        ans,
        [_m(wrong.toDouble()), _m(v - 5), _m(amt.toDouble())],
        [
          'Multiply the US amount by the rate: $amt × ${fmtNum(rate)}.',
          '$amt × ${fmtNum(rate)} = ${fmtNum(v)}.',
          'The correct amount is $ans.',
        ],
        'Multiply, do not divide, when going to Canadian dollars.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7exchangeCadUs() {
  const t = 'Exchange rates, Canadian to US';
  final out = <MathExercise>[];
  const aItems = [94.5, 54.0, 121.5, 148.5];
  for (var i = 0; i < aItems.length; i++) {
    final cad = aItems[i];
    final v = cad / 1.35;
    final ans = _m(v);
    out.add(
      _txt(
        'x7ec${i + 1}',
        Strand.financial,
        t,
        '1 US dollar = 1.35 Canadian dollars. How many US dollars is ${_m(cad)} Canadian?',
        v,
        ans,
        [_m(v * 0.5), _m(v * 1.5), _m(v * 2)],
        [
          'Divide by the rate: ${fmtNum(cad)} ÷ 1.35.',
          '${fmtNum(cad)} ÷ 1.35 = ${fmtNum(v)}.',
          '${_m(cad)} Canadian is $ans in US dollars.',
        ],
        'Divide the Canadian amount by the exchange rate.',
      ),
    );
  }
  const bItems = [(40.0, 54.0), (70.0, 94.5), (25.0, 33.75), (90.0, 121.5)];
  for (var i = 0; i < bItems.length; i++) {
    final (usd, cad) = bItems[i];
    final ans = _m(cad.toDouble());
    out.add(
      _txt(
        'x7ec${i + 5}',
        Strand.financial,
        t,
        'A shopper has ${fmtNum(usd)} US dollars. At 1 US dollar = 1.35 Canadian dollars, how many Canadian dollars is that worth?',
        cad.toDouble(),
        ans,
        [_m(usd.toDouble()), _m(cad / 2), _m(cad + 13.5)],
        [
          'Multiply by the rate: ${fmtNum(usd)} × 1.35.',
          '$usd × 1.35 = ${fmtNum(cad.toDouble())}.',
          'It is worth $ans.',
        ],
        'Multiply by the rate to find the Canadian value.',
      ),
    );
  }
  const cItems = [(200.0, 270.0), (150.0, 202.5), (60.0, 81.0)];
  for (var i = 0; i < cItems.length; i++) {
    final (usd, cad) = cItems[i];
    final ans = _m(usd.toDouble());
    out.add(
      _txt(
        'x7ec${i + 9}',
        Strand.financial,
        t,
        'A trip costs ${_m(cad.toDouble())} Canadian. At 1 US dollar = 1.35 Canadian dollars, how many US dollars does the trip cost?',
        usd.toDouble(),
        ans,
        [_m(cad.toDouble()), _m(usd * 1.5), _m(usd - 25)],
        [
          'Divide by the rate: ${fmtNum(cad.toDouble())} ÷ 1.35.',
          '${fmtNum(cad.toDouble())} ÷ 1.35 = ${fmtNum(usd)}.',
          'The trip costs $ans.',
        ],
        'Canadian to US means dividing by 1.35.',
      ),
    );
  }
  const dItems = [(67.5, 40.0), (108.0, 70.0), (40.5, 25.0)];
  for (var i = 0; i < dItems.length; i++) {
    final (cad, wrong) = dItems[i];
    final v = cad / 1.35;
    final ans = _m(v);
    out.add(
      _txt(
        'x7ec${i + 12}',
        Strand.financial,
        t,
        'Sam says ${_m(cad)} Canadian is ${_m(wrong.toDouble())} US at a rate of 1 US dollar = 1.35 Canadian dollars. What is the correct US amount?',
        v,
        ans,
        [_m(wrong.toDouble()), _m(v + 10), _m(cad)],
        [
          'Divide by the rate: ${fmtNum(cad)} ÷ 1.35.',
          '${fmtNum(cad)} ÷ 1.35 = ${fmtNum(v)}.',
          'The correct US amount is $ans.',
        ],
        'Check Sam answer by dividing, not multiplying.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7interest() {
  const t = 'Interest on savings and loans';
  final out = <MathExercise>[];
  const aItems = [(600, 4, 2), (1000, 5, 3), (400, 6, 2), (1500, 3, 2)];
  for (var i = 0; i < aItems.length; i++) {
    final (amt, rate, years) = aItems[i];
    final v = amt * rate ~/ 100 * years;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7ib${i + 1}',
        Strand.financial,
        t,
        'How much interest is earned on ${_m(amt.toDouble())} at $rate% a year for $years years?',
        v.toDouble(),
        ans,
        [
          _m((amt * rate ~/ 100).toDouble()),
          _m((v + 20).toDouble()),
          _m((v - 10).toDouble()),
        ],
        [
          'One year of interest: $amt × $rate ÷ 100 = ${_m((amt * rate ~/ 100).toDouble())}.',
          'For $years years: ${amt * rate ~/ 100} × $years = $v.',
          'The interest earned is $ans.',
        ],
        'Find one year of interest, then multiply by the years.',
      ),
    );
  }
  const bItems = [
    (800, 5, 840),
    (1200, 4, 1248),
    (500, 6, 530),
    (2000, 3, 2060),
  ];
  for (var i = 0; i < bItems.length; i++) {
    final (amt, rate, total) = bItems[i];
    final v = amt * rate ~/ 100;
    final ans = _m((amt + v).toDouble());
    out.add(
      _txt(
        'x7ib${i + 5}',
        Strand.financial,
        t,
        'A savings account has ${_m(amt.toDouble())} at $rate% for 1 year. How much money is in the account after the interest is added?',
        (amt + v).toDouble(),
        ans,
        [_m(v.toDouble()), _m(total + 10), _m((amt + v - 15).toDouble())],
        [
          'The interest is $amt × $rate ÷ 100 = ${_m(v.toDouble())}.',
          'Add it to the starting amount: $amt + $v = ${amt + v}.',
          'The account holds $ans.',
        ],
        'Add the interest to the starting amount.',
      ),
    );
  }
  const cItems = [(700, 5), (900, 4), (1100, 6)];
  for (var i = 0; i < cItems.length; i++) {
    final (amt, rate) = cItems[i];
    final v = amt * rate ~/ 100;
    final ans = _m((amt + v).toDouble());
    out.add(
      _txt(
        'x7ib${i + 9}',
        Strand.financial,
        t,
        'A loan of ${_m(amt.toDouble())} at $rate% for 1 year must be paid back in full. How much is paid back in total?',
        (amt + v).toDouble(),
        ans,
        [
          _m(v.toDouble()),
          _m((amt + v + 25).toDouble()),
          _m((amt - v).toDouble()),
        ],
        [
          'The interest is $amt × $rate ÷ 100 = ${_m(v.toDouble())}.',
          'Add the interest to the loan: $amt + $v = ${amt + v}.',
          'The total paid back is $ans.',
        ],
        'The payback is the loan plus its interest.',
      ),
    );
  }
  const dItems = [(1000, 6, 50, 2), (800, 5, 30, 3), (1200, 4, 40, 2)];
  for (var i = 0; i < dItems.length; i++) {
    final (amt, rate, wrong, years) = dItems[i];
    final v = amt * rate ~/ 100 * years;
    final ans = _m(v.toDouble());
    out.add(
      _txt(
        'x7ib${i + 12}',
        Strand.financial,
        t,
        'Sam says the interest on ${_m(amt.toDouble())} at $rate% a year for $years years is ${_m(wrong.toDouble())}. What is the correct interest?',
        v.toDouble(),
        ans,
        [
          _m(wrong.toDouble()),
          _m((v + 12).toDouble()),
          _m((amt * rate ~/ 100).toDouble()),
        ],
        [
          'One year of interest: $amt × $rate ÷ 100 = ${_m((amt * rate ~/ 100).toDouble())}.',
          'For $years years: ${amt * rate ~/ 100} × $years = $v.',
          'The correct interest is $ans.',
        ],
        'Do not forget to multiply by the number of years.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7intAddSub() {
  const t = 'Adding and subtracting integers';
  final out = <MathExercise>[];
  const aItems = [(-4, 9), (7, -11), (-8, -5), (3, -14)];
  for (var i = 0; i < aItems.length; i++) {
    final (start, change) = aItems[i];
    final v = start + change;
    out.add(
      _num(
        'x7ia${i + 1}',
        Strand.number,
        t,
        'The temperature was ${fmtNum(start.toDouble())} degrees. It changed by ${fmtNum(change.toDouble())} degrees. What is the temperature now?',
        v.toDouble(),
        [
          'Add the change to the start: ${fmtNum(start.toDouble())} + ${fmtNum(change.toDouble())}.',
          'Count on a number line from ${fmtNum(start.toDouble())}.',
          'The temperature now is ${fmtNum(v.toDouble())}.',
        ],
        'A negative change means the temperature goes down.',
      ),
    );
  }
  const bItems = [(-3, 8), (5, -7), (-9, 2), (6, -1)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, result) = bItems[i];
    final v = result - a;
    out.add(
      _num(
        'x7ia${i + 5}',
        Strand.number,
        t,
        'What number added to ${fmtNum(a.toDouble())} gives ${fmtNum(result.toDouble())}?',
        v.toDouble(),
        [
          'Work backwards from ${fmtNum(result.toDouble())}: ${fmtNum(result.toDouble())} $minus ${fmtNum(a.toDouble())}.',
          '${fmtNum(result.toDouble())} $minus ${fmtNum(a.toDouble())} = ${fmtNum(v.toDouble())}.',
          'The number added is ${fmtNum(v.toDouble())}.',
        ],
        'Use the opposite operation to work backwards.',
      ),
    );
  }
  const cItems = [(-7, 3, -2), (4, -6, 1), (-5, -4, 6)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, c) = cItems[i];
    final v = a + b + c;
    out.add(
      _num(
        'x7ia${i + 9}',
        Strand.number,
        t,
        'What is ${fmtNum(a.toDouble())} + ${fmtNum(b.toDouble())} + ${fmtNum(c.toDouble())}?',
        v.toDouble(),
        [
          'Add the first two: ${fmtNum(a.toDouble())} + ${fmtNum(b.toDouble())} = ${fmtNum((a + b).toDouble())}.',
          'Add the last one: ${fmtNum((a + b).toDouble())} + ${fmtNum(c.toDouble())}.',
          '${fmtNum(a.toDouble())} + ${fmtNum(b.toDouble())} + ${fmtNum(c.toDouble())} = ${fmtNum(v.toDouble())}.',
        ],
        'Add two numbers at a time.',
      ),
    );
  }
  const dItems = [(-6, 5, -12), (9, -4, 6), (-2, -7, -8)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, wrong) = dItems[i];
    final v = a - b;
    out.add(
      _num(
        'x7ia${i + 12}',
        Strand.number,
        t,
        'Sam says ${fmtNum(a.toDouble())} $minus ${fmtNum(b.toDouble())} = ${fmtNum(wrong.toDouble())}. What is the correct value?',
        v.toDouble(),
        [
          'Subtracting ${fmtNum(b.toDouble())} from ${fmtNum(a.toDouble())} moves ${b.abs()} steps ${b > 0 ? 'left' : 'right'} on a number line.',
          'Start at ${fmtNum(a.toDouble())} and count.',
          'The correct value is ${fmtNum(v.toDouble())}.',
        ],
        'Use a number line and count carefully.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7equivalents() {
  const t = 'Common equivalents';
  final out = <MathExercise>[];
  const aItems = [(1, 8), (3, 8), (5, 8), (7, 8)];
  for (var i = 0; i < aItems.length; i++) {
    final (n, d) = aItems[i];
    final v = n / d;
    final ans = '${fmtNum(v * 100)}%';
    out.add(
      _txt(
        'x7ce${i + 1}',
        Strand.number,
        t,
        'Which percent is equal to ${fracStr(n, d)}?',
        v * 100,
        ans,
        [
          '${fmtNum(v * 100 + 5)}%',
          '${fmtNum(v * 100 - 5)}%',
          '${fmtNum(v * 10)}%',
        ],
        [
          'Turn the fraction into a decimal: $n ÷ $d = ${fmtNum(v)}.',
          'Multiply by 100 to get a percent.',
          '${fracStr(n, d)} is equal to $ans.',
        ],
        'Divide the top by the bottom, then multiply by 100.',
      ),
    );
  }
  const bItems = [(4, 16), (6, 10), (8, 20), (12, 15)];
  for (var i = 0; i < bItems.length; i++) {
    final (n, d) = bItems[i];
    final g = gcd(n, d);
    final top = n ~/ g;
    final v = n / d;
    out.add(
      _txt(
        'x7ce${i + 5}',
        Strand.number,
        t,
        'When ${fmtNum(v)} is written as a fraction in lowest terms, what is the top number of the fraction?',
        top.toDouble(),
        fmtNum(top.toDouble()),
        ['${top + 1}', '${top + 2}', '${top + 3}'],
        [
          '${fmtNum(v)} is the same as ${fracStr(n, d)} before simplifying.',
          'Divide the top and bottom by $g: the top becomes $n ÷ $g = $top.',
          'The top number in lowest terms is $top.',
        ],
        'Write the decimal as a fraction, simplify it, then read the top number.',
      ),
    );
  }
  const cItems = [(25, 1, 4), (60, 3, 5), (90, 9, 10)];
  for (var i = 0; i < cItems.length; i++) {
    final (pct, n, d) = cItems[i];
    final v = pct / 100;
    out.add(
      _num(
        'x7ce${i + 9}',
        Strand.number,
        t,
        'Which decimal is equal to $pct%, given that $pct% is the same as ${fracStr(n, d)}?',
        v,
        [
          '${fracStr(n, d)} as a decimal is $n ÷ $d = ${fmtNum(v)}.',
          'A percent is that decimal times 100, so the decimal form matches.',
          'The decimal equal to $pct% is ${fmtNum(v)}.',
        ],
        'Divide the top of the fraction by the bottom.',
      ),
    );
  }
  const dItems = [(1, 2, 40), (3, 4, 80), (1, 5, 25)];
  for (var i = 0; i < dItems.length; i++) {
    final (n, d, wrong) = dItems[i];
    final v = n / d * 100;
    out.add(
      _num(
        'x7ce${i + 12}',
        Strand.number,
        t,
        'Sam says ${fracStr(n, d)} is equal to $wrong%. What percent is ${fracStr(n, d)} really equal to?',
        v,
        [
          'Turn the fraction into a decimal: $n ÷ $d = ${fmtNum(n / d)}.',
          'Multiply by 100: ${fmtNum(n / d)} × 100 = ${fmtNum(v)}.',
          '${fracStr(n, d)} is really equal to ${fmtNum(v)}%.',
        ],
        'Fraction to decimal first, then decimal to percent.',
        deltas: const [5, -5, 10, -10, 25],
      ),
    );
  }
  return out;
}

List<MathExercise> _x7rationalOrder() {
  const t = 'Comparing and ordering rational numbers';
  final out = <MathExercise>[];
  // Items are (list of (text, value) in question order, index of answer, kind)
  const aItems = [
    ('0.6', 0.6, '3/4', 0.75, '0.5', 0.5, '2/3', 0.67),
    ('1/2', 0.5, '0.45', 0.45, '0.55', 0.55, '2/5', 0.4),
    ('0.8', 0.8, '7/8', 0.875, '0.75', 0.75, '3/5', 0.6),
    ('1/3', 0.34, '0.3', 0.3, '0.35', 0.35, '1/4', 0.25),
  ];
  for (var i = 0; i < aItems.length; i++) {
    final it = aItems[i];
    final vals = [it.$2, it.$4, it.$6, it.$8];
    var best = 0;
    for (var j = 1; j < 4; j++) {
      if (vals[j] > vals[best]) best = j;
    }
    final texts = [it.$1, it.$3, it.$5, it.$7];
    final ans = texts[best];
    final ansDec = fmtNum(vals[best]);
    out.add(
      _txt(
        'x7ro${i + 1}',
        Strand.number,
        t,
        'Which is the greatest? ${texts.join(', ')} Give your answer as a decimal to two decimal places.',
        vals[best],
        ansDec,
        [
          for (var j = 0; j < 4; j++)
            if (j != best) fmtNum(vals[j]),
        ],
        [
          'Turn each number into a decimal: ${texts[0]} is about ${fmtNum(vals[0])}, ${texts[1]} is about ${fmtNum(vals[1])}, ${texts[2]} is about ${fmtNum(vals[2])}, ${texts[3]} is about ${fmtNum(vals[3])}.',
          'Compare the decimals.',
          'The greatest is $ans, which is $ansDec as a decimal.',
        ],
        'Turn fractions into decimals to compare them.',
      ),
    );
  }
  const bItems = [
    (
      '${minus}0.4',
      -0.4,
      '${minus}1/2',
      -0.5,
      '0.1',
      0.1,
      '${minus}0.75',
      -0.75,
    ),
    ('${minus}2/3', -0.67, '${minus}0.5', -0.5, '${minus}0.8', -0.8, '0', 0.0),
    ('0.2', 0.2, '${minus}1/4', -0.25, '${minus}0.1', -0.1, '1/10', 0.1),
    (
      '${minus}0.9',
      -0.9,
      '${minus}3/4',
      -0.75,
      '${minus}0.6',
      -0.6,
      '${minus}1',
      -1.0,
    ),
  ];
  for (var i = 0; i < bItems.length; i++) {
    final it = bItems[i];
    final vals = [it.$2, it.$4, it.$6, it.$8];
    var best = 0;
    for (var j = 1; j < 4; j++) {
      if (vals[j] < vals[best]) best = j;
    }
    final texts = [it.$1, it.$3, it.$5, it.$7];
    final ans = texts[best];
    final ansDec = fmtNum(vals[best]);
    out.add(
      _txt(
        'x7ro${i + 5}',
        Strand.number,
        t,
        'Which is the least? ${texts.join(', ')} Give your answer as a decimal.',
        vals[best],
        ansDec,
        [
          for (var j = 0; j < 4; j++)
            if (j != best) fmtNum(vals[j]),
        ],
        [
          'Turn each number into a decimal: ${texts[0]} is about ${fmtNum(vals[0])}, ${texts[1]} is about ${fmtNum(vals[1])}, ${texts[2]} is about ${fmtNum(vals[2])}, ${texts[3]} is about ${fmtNum(vals[3])}.',
          'The most negative decimal is the least.',
          'The least is $ans, which is $ansDec as a decimal.',
        ],
        'With negatives, the number furthest below zero is least.',
      ),
    );
  }
  const cItems = [
    ('0.25', 0.25, '1/2', 0.5, '0.75', 0.75),
    ('${minus}0.5', -0.5, '0', 0.0, '0.5', 0.5),
    ('1/4', 0.25, '1/2', 0.5, '3/4', 0.75),
  ];
  for (var i = 0; i < cItems.length; i++) {
    final it = cItems[i];
    // Middle value is the second in sorted order; items are already sorted.
    // The topic is typed, so the answer is the decimal form.
    final ans = fmtNum(it.$4);
    out.add(
      _txt(
        'x7ro${i + 9}',
        Strand.number,
        t,
        'The numbers ${it.$1}, ${it.$3}, ${it.$5} are in order from least to greatest. Which number is in the middle? Give your answer as a decimal.',
        it.$4,
        ans,
        [fmtNum(it.$2), fmtNum(it.$6), '2'],
        [
          'In order from least to greatest, the middle spot is the second number.',
          'The second number in the list is ${it.$3}.',
          it.$3 == ans
              ? 'The number in the middle is $ans.'
              : 'The number in the middle is ${it.$3}, which is $ans as a decimal.',
        ],
        'Count to the second spot in the ordered list.',
      ),
    );
  }
  const dItems = [
    ('0.7', 0.7, '3/4', 0.75),
    ('2/5', 0.4, '0.45', 0.45),
    ('${minus}0.3', -0.3, '${minus}1/4', -0.25),
  ];
  for (var i = 0; i < dItems.length; i++) {
    final (ta, va, tb, vb) = dItems[i];
    final bigger = va > vb ? ta : tb;
    final bv = va > vb ? va : vb;
    // The topic is typed, so the answer is the decimal form.
    final ansDec = fmtNum(bv);
    out.add(
      _txt(
        'x7ro${i + 12}',
        Strand.number,
        t,
        'Sam says $ta is greater than $tb. Which number is actually greater, $ta or $tb? Give your answer as a decimal.',
        bv,
        ansDec,
        [fmtNum(va > vb ? vb : va), '0', fmtNum(bv + 1)],
        [
          'As decimals, $ta is about ${fmtNum(va)} and $tb is about ${fmtNum(vb)}.',
          'Compare the two decimals.',
          'The number that is actually greater is $bigger, which is $ansDec as a decimal.',
        ],
        'Compare both numbers as decimals.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7divFractions() {
  const t = 'Dividing fractions';
  final out = <MathExercise>[];
  const aItems = [(2, 3, 4, 5), (3, 5, 2, 3), (4, 7, 1, 2), (5, 6, 3, 4)];
  for (var i = 0; i < aItems.length; i++) {
    final (n1, d1, n2, d2) = aItems[i];
    final ans = fracStr(n1 * d2, d1 * n2);
    final av = n1 * d2 / (d1 * n2);
    out.add(
      _txt(
        'x7df${i + 1}',
        Strand.number,
        t,
        'What is ${fracStr(n1, d1)} ÷ ${fracStr(n2, d2)}?',
        av,
        ans,
        [
          fracStr(n1 * n2, d1 * d2),
          fracStr(n1 + n2, d1 + d2),
          fracStr(d1 * n2, n1 * d2),
        ],
        [
          'Flip the second fraction and multiply: ${fracStr(n1, d1)} × ${fracStr(d2, n2)}.',
          'Multiply the tops and the bottoms: ${n1 * d2}/${d1 * n2}.',
          'Simplify: ${fracStr(n1, d1)} ÷ ${fracStr(n2, d2)} = $ans.',
        ],
        'Flip the second fraction, then multiply.',
      ),
    );
  }
  const bItems = [(3, 1, 3), (5, 2, 3), (7, 3, 4), (4, 3, 2)];
  for (var i = 0; i < bItems.length; i++) {
    final (whole, n, d) = bItems[i];
    final ans = fracStr(whole * d, n);
    final av = whole * d / n;
    out.add(
      _txt(
        'x7df${i + 5}',
        Strand.number,
        t,
        'A rope $whole metres long is cut into pieces of ${fracStr(n, d)} metre. How many pieces are there?',
        av,
        ans,
        [fracStr(whole * n, d), fracStr(whole, n), fracStr(whole * d, n + d)],
        [
          'Divide the length by the piece size: $whole ÷ ${fracStr(n, d)}.',
          'Flip and multiply: $whole × ${fracStr(d, n)} = ${whole * d}/$n.',
          'There are $ans pieces.',
        ],
        'Divide the total length by the size of each piece.',
      ),
    );
  }
  const cItems = [(1, 2, 1, 4), (2, 5, 1, 5), (3, 4, 3, 8)];
  for (var i = 0; i < cItems.length; i++) {
    final (n1, d1, n2, d2) = cItems[i];
    final ans = mixedStr(n1 * d2, d1 * n2);
    final av = n1 * d2 / (d1 * n2);
    out.add(
      _txt(
        'x7df${i + 9}',
        Strand.number,
        t,
        'What is ${fracStr(n1, d1)} ÷ ${fracStr(n2, d2)}? Write the answer as a mixed number if it is more than 1.',
        av,
        ans,
        [
          fracStr(n1 * n2, d1 * d2),
          fracStr(n1 * d2 + 1, d1 * n2),
          fracStr(d2, n2),
        ],
        [
          'Flip the second fraction and multiply: ${fracStr(n1, d1)} × ${fracStr(d2, n2)}.',
          'That gives ${n1 * d2}/${d1 * n2}.',
          'As a mixed number or fraction, the answer is $ans.',
        ],
        'Flip, multiply, then tidy the result.',
      ),
    );
  }
  const dItems = [(1, 3, 6), (2, 5, 10)];
  for (var i = 0; i < dItems.length; i++) {
    final (n, d, res) = dItems[i];
    final ans = fracStr(res * n, d);
    final av = res * n / d;
    out.add(
      _txt(
        'x7df${i + 12}',
        Strand.number,
        t,
        'A number divided by ${fracStr(n, d)} gives $res. What is the number?',
        av,
        ans,
        [fracStr(res * n + n, d), '$res', fracStr(res * n, d * 2)],
        [
          'Multiply the result by the divisor: $res × ${fracStr(n, d)}.',
          '$res × ${fracStr(n, d)} = ${res * n}/$d.',
          'The number is $ans.',
        ],
        'Division questions can be undone with multiplication.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7divIntegers() {
  const t = 'Dividing integers';
  final out = <MathExercise>[];
  const aItems = [(-24, 6), (36, -4), (-45, -9), (28, -7)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b) = aItems[i];
    final v = a ~/ b;
    out.add(
      _num(
        'x7di${i + 1}',
        Strand.number,
        t,
        'What is ${fmtNum(a.toDouble())} ÷ ${fmtNum(b.toDouble())}?',
        v.toDouble(),
        [
          'Divide the sizes: ${a.abs()} ÷ ${b.abs()} = ${v.abs()}.',
          '${(a < 0) != (b < 0) ? 'The signs are different, so the answer is negative' : 'The signs are the same, so the answer is positive'}.',
          '${fmtNum(a.toDouble())} ÷ ${fmtNum(b.toDouble())} = ${fmtNum(v.toDouble())}.',
        ],
        'Divide first, then decide the sign.',
      ),
    );
  }
  const bItems = [(-5, 35), (4, -28), (-6, -42), (8, 56)];
  for (var i = 0; i < bItems.length; i++) {
    final (divisor, product) = bItems[i];
    final v = product ~/ divisor;
    out.add(
      _num(
        'x7di${i + 5}',
        Strand.number,
        t,
        'What number divided by ${fmtNum(divisor.toDouble())} gives ${fmtNum((product ~/ divisor).toDouble())}? Start from the fact that ${fmtNum(divisor.toDouble())} × ${fmtNum(v.toDouble())} = ${fmtNum(product.toDouble())}.',
        product.toDouble(),
        [
          'The number is the dividend in ${fmtNum(divisor.toDouble())} × ${fmtNum(v.toDouble())} = ${fmtNum(product.toDouble())}.',
          'Check: ${fmtNum(product.toDouble())} ÷ ${fmtNum(divisor.toDouble())} = ${fmtNum(v.toDouble())}.',
          'The number is ${fmtNum(product.toDouble())}.',
        ],
        'The number you want is the dividend of the division.',
      ),
    );
  }
  const cItems = [(-18, 3, -6), (20, -5, 4), (-30, -6, -5)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, wrong) = cItems[i];
    final v = a ~/ b;
    out.add(
      _num(
        'x7di${i + 9}',
        Strand.number,
        t,
        'Sam says ${fmtNum(a.toDouble())} ÷ ${fmtNum(b.toDouble())} = ${fmtNum(wrong.toDouble())}. What is the correct value?',
        v.toDouble(),
        [
          'Divide the sizes: ${a.abs()} ÷ ${b.abs()} = ${v.abs()}.',
          '${(a < 0) != (b < 0) ? 'Different signs give a negative answer' : 'Same signs give a positive answer'}.',
          'The correct value is ${fmtNum(v.toDouble())}.',
        ],
        'Check the sign rule for division.',
      ),
    );
  }
  const dItems = [(-40, 8), (-54, 9), (-63, 7)];
  for (var i = 0; i < dItems.length; i++) {
    final (total, groups) = dItems[i];
    final share = total ~/ groups;
    out.add(
      _num(
        'x7di${i + 12}',
        Strand.number,
        t,
        'A debt of ${_m(total.abs().toDouble())} is shared equally by ${groups.abs()} friends, shown as ${fmtNum(total.toDouble())} dollars in total. How many dollars does each friend owe, written as a negative number?',
        share.toDouble(),
        [
          'Share the total: ${fmtNum(total.toDouble())} ÷ ${groups.abs()}.',
          '${total.abs()} ÷ ${groups.abs()} = ${share.abs()}, and a debt is negative.',
          'Each friend owes ${fmtNum(share.toDouble())} dollars.',
        ],
        'A debt is written as a negative amount.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7exponents() {
  const t = 'Exponents and square roots';
  final out = <MathExercise>[];
  const aItems = [7, 11, 13, 15];
  for (var i = 0; i < aItems.length; i++) {
    final b = aItems[i];
    final v = b * b;
    out.add(
      _num(
        'x7ep${i + 1}',
        Strand.number,
        t,
        'What is the value of $b²?',
        v.toDouble(),
        ['$b² means $b × $b.', '$b × $b = $v.', 'The value of $b² is $v.'],
        'A square means multiply the number by itself.',
      ),
    );
  }
  const bItems = [4, 6, 3, 2];
  for (var i = 0; i < bItems.length; i++) {
    final b = bItems[i];
    final v = b * b * b;
    out.add(
      _num(
        'x7ep${i + 5}',
        Strand.number,
        t,
        'What is the value of $b³?',
        v.toDouble(),
        [
          '$b³ means $b × $b × $b.',
          '$b × $b = ${b * b}, and ${b * b} × $b = $v.',
          'The value of $b³ is $v.',
        ],
        'A cube means multiply the number by itself three times.',
      ),
    );
  }
  const cItems = [49, 81, 196, 169];
  for (var i = 0; i < cItems.length; i++) {
    final s = cItems[i];
    var r = 1;
    while (r * r < s) {
      r++;
    }
    out.add(
      _num(
        'x7ep${i + 9}',
        Strand.number,
        t,
        'What is the square root of $s?',
        r.toDouble(),
        [
          'Look for a number that times itself gives $s.',
          '$r × $r = $s.',
          'The square root of $s is $r.',
        ],
        'Ask which number times itself makes the given number.',
      ),
    );
  }
  const dItems = [(8, 70), (9, 85)];
  for (var i = 0; i < dItems.length; i++) {
    final (b, wrong) = dItems[i];
    final v = b * b;
    out.add(
      _num(
        'x7ep${i + 13}',
        Strand.number,
        t,
        'Sam says $b² = $wrong. What is the correct value of $b²?',
        v.toDouble(),
        [
          '$b² means $b × $b, not $b × 2.',
          '$b × $b = $v.',
          'The correct value of $b² is $v.',
        ],
        'Squaring is not the same as doubling.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7factors() {
  const t = 'Factors and multiples';
  final out = <MathExercise>[];
  const aItems = [(18, 24), (20, 30), (16, 28), (27, 36)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b) = aItems[i];
    final v = gcd(a, b);
    out.add(
      _num(
        'x7fa${i + 1}',
        Strand.number,
        t,
        'Find the greatest common factor of $a and $b.',
        v.toDouble(),
        [
          'List factors of $a and of $b and look for the biggest shared one.',
          'Both lists include $v, and no bigger number is in both.',
          'The greatest common factor of $a and $b is $v.',
        ],
        'Look for the biggest number that divides both.',
      ),
    );
  }
  const bItems = [(6, 8), (5, 7), (9, 12), (4, 10)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b) = bItems[i];
    final v = a * b ~/ gcd(a, b);
    out.add(
      _num(
        'x7fa${i + 5}',
        Strand.number,
        t,
        'Find the least common multiple of $a and $b.',
        v.toDouble(),
        [
          'List multiples of $a: ${[for (var k = 1; k <= 6; k++) a * k].join(', ')}.',
          'The first one that is also a multiple of $b is $v.',
          'The least common multiple of $a and $b is $v.',
        ],
        'List multiples until one shows up in both lists.',
      ),
    );
  }
  const cItems = [(36, 4), (48, 6), (28, 7)];
  for (var i = 0; i < cItems.length; i++) {
    final (n, given) = cItems[i];
    final v = n ~/ given;
    out.add(
      _num(
        'x7fa${i + 9}',
        Strand.number,
        t,
        '$given is a factor of $n. What is the matching factor that pairs with $given to make $n?',
        v.toDouble(),
        [
          'Divide: $n ÷ $given.',
          '$n ÷ $given = $v, and $given × $v = $n.',
          'The matching factor is $v.',
        ],
        'Factors come in pairs that multiply to the number.',
      ),
    );
  }
  const dItems = [(14, 21, 8), (12, 18, 9), (15, 25, 6)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, wrong) = dItems[i];
    final v = gcd(a, b);
    out.add(
      _num(
        'x7fa${i + 12}',
        Strand.number,
        t,
        'Sam says the greatest common factor of $a and $b is $wrong. What is the correct greatest common factor?',
        v.toDouble(),
        [
          'Check $wrong: it does not divide both $a and $b evenly.',
          'The biggest number that divides both $a and $b is $v.',
          'The correct greatest common factor is $v.',
        ],
        'Test each candidate by dividing both numbers.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7fracUnlike() {
  const t = 'Fractions with unlike denominators';
  final out = <MathExercise>[];
  const aItems = [(3, 4, 1, 8), (2, 5, 3, 10), (5, 8, 1, 4), (7, 10, 1, 5)];
  for (var i = 0; i < aItems.length; i++) {
    final (n1, d1, n2, d2) = aItems[i];
    final lcm = d1 * d2 ~/ gcd(d1, d2);
    final ans = fracStr(n1 * (lcm ~/ d1) + n2 * (lcm ~/ d2), lcm);
    final av = n1 / d1 + n2 / d2;
    out.add(
      _txt(
        'x7fu${i + 1}',
        Strand.number,
        t,
        'What is ${fracStr(n1, d1)} + ${fracStr(n2, d2)}?',
        av,
        ans,
        [
          fracStr(n1 + n2, d1 + d2),
          fracStr(n1 * n2, d1 * d2),
          fracStr(n1 * (lcm ~/ d1) + n2 * (lcm ~/ d2) + 1, lcm),
        ],
        [
          'Find a common bottom: $lcm works for both $d1 and $d2.',
          '${fracStr(n1, d1)} = ${fracStr(n1 * (lcm ~/ d1), lcm)} and ${fracStr(n2, d2)} = ${fracStr(n2 * (lcm ~/ d2), lcm)}.',
          'Add the tops: the sum is $ans.',
        ],
        'Find a common bottom first.',
      ),
    );
  }
  const bItems = [(5, 6, 2, 3), (7, 8, 1, 2), (4, 5, 3, 10)];
  for (var i = 0; i < bItems.length; i++) {
    final (n1, d1, n2, d2) = bItems[i];
    final lcm = d1 * d2 ~/ gcd(d1, d2);
    final ans = fracStr(n1 * (lcm ~/ d1) - n2 * (lcm ~/ d2), lcm);
    final av = n1 / d1 - n2 / d2;
    out.add(
      _txt(
        'x7fu${i + 5}',
        Strand.number,
        t,
        'A ribbon is ${fracStr(n1, d1)} metre long. A piece of ${fracStr(n2, d2)} metre is cut off. How much ribbon is left, in metres?',
        av,
        ans,
        [
          fracStr(n1 + n2, d1 + d2),
          fracStr(n1 * (lcm ~/ d1) - n2 * (lcm ~/ d2) + 1, lcm),
          fracStr(n1, d1),
        ],
        [
          'Find a common bottom: $lcm works for both $d1 and $d2.',
          '${fracStr(n1, d1)} = ${fracStr(n1 * (lcm ~/ d1), lcm)} and ${fracStr(n2, d2)} = ${fracStr(n2 * (lcm ~/ d2), lcm)}.',
          'Take away the tops: the ribbon left is $ans metre.',
        ],
        'Use a common bottom, then subtract.',
      ),
    );
  }
  const cItems = [
    (1, 3, 1, 4, 5, 12),
    (1, 2, 1, 3, 7, 12),
    (2, 3, 1, 5, 11, 15),
  ];
  for (var i = 0; i < cItems.length; i++) {
    final (n1, d1, n2, d2, wn, wd) = cItems[i];
    final lcm = d1 * d2 ~/ gcd(d1, d2);
    final ans = fracStr(n1 * (lcm ~/ d1) + n2 * (lcm ~/ d2), lcm);
    final av = n1 / d1 + n2 / d2;
    final wrong = fracStr(wn, wd);
    out.add(
      _txt(
        'x7fu${i + 8}',
        Strand.number,
        t,
        'Sam says ${fracStr(n1, d1)} + ${fracStr(n2, d2)} = $wrong. What is the correct sum?',
        av,
        ans,
        [wrong, fracStr(n1 + n2, d1 + d2), fracStr(n1, d1)],
        [
          'Find a common bottom: $lcm works for both $d1 and $d2.',
          '${fracStr(n1, d1)} = ${fracStr(n1 * (lcm ~/ d1), lcm)} and ${fracStr(n2, d2)} = ${fracStr(n2 * (lcm ~/ d2), lcm)}.',
          'Add the tops: the correct sum is $ans.',
        ],
        'Both fractions must be rewritten with the same bottom.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7fracDecPct() {
  const t = 'Fractions, decimals, and percents';
  final out = <MathExercise>[];
  const aItems = [(1, 8), (3, 5), (7, 10), (5, 4)];
  for (var i = 0; i < aItems.length; i++) {
    final (n, d) = aItems[i];
    final v = n / d;
    final ans = '${fmtNum(v * 100)}%';
    out.add(
      _txt(
        'x7fd${i + 1}',
        Strand.number,
        t,
        'Write ${fracStr(n, d)} as a percent.',
        v * 100,
        ans,
        ['${fmtNum(v * 100 + 5)}%', '${fmtNum(v * 10)}%', '${fmtNum(v)}%'],
        [
          'Turn the fraction into a decimal: $n ÷ $d = ${fmtNum(v)}.',
          'Multiply by 100 to get a percent.',
          '${fracStr(n, d)} as a percent is $ans.',
        ],
        'Fraction to decimal, then decimal to percent.',
      ),
    );
  }
  const bItems = [(0.35, 35), (0.08, 8), (0.125, 12.5), (0.6, 60)];
  for (var i = 0; i < bItems.length; i++) {
    final (dec, pct) = bItems[i];
    final ans = fracStr((dec * 1000).round(), 1000);
    out.add(
      _txt(
        'x7fd${i + 5}',
        Strand.number,
        t,
        'Write ${_decText(dec)} as a fraction in lowest terms, knowing it is the same as ${fmtNum(pct.toDouble())}%.',
        dec,
        ans,
        [
          '${(dec * 100).round() + 10}/100',
          '${(dec * 1000).round()}/100',
          fracStr((dec * 100).round() + 5, 100),
        ],
        [
          'Write the decimal over 1000: ${(dec * 1000).round()}/1000.',
          'Divide the top and bottom by their greatest common factor.',
          'In lowest terms the fraction is $ans.',
        ],
        'Write the decimal as a fraction, then simplify.',
      ),
    );
  }
  const cItems = [(15, 3, 20), (32, 8, 25), (64, 16, 25)];
  for (var i = 0; i < cItems.length; i++) {
    final (pct, n, d) = cItems[i];
    final v = pct / 100;
    out.add(
      _num(
        'x7fd${i + 9}',
        Strand.number,
        t,
        'Write $pct% as a decimal, using the fact that $pct% equals ${fracStr(n, d)}.',
        v,
        [
          '${fracStr(n, d)} as a decimal is $n ÷ $d = ${fmtNum(v)}.',
          'That decimal is the decimal form of $pct%.',
          '$pct% as a decimal is ${fmtNum(v)}.',
        ],
        'Divide the top of the fraction by the bottom.',
      ),
    );
  }
  const dItems = [(2, 5, 30), (1, 4, 20), (3, 10, 25)];
  for (var i = 0; i < dItems.length; i++) {
    final (n, d, wrong) = dItems[i];
    final v = n / d;
    final ans = '${fmtNum(v * 100)}%';
    out.add(
      _txt(
        'x7fd${i + 12}',
        Strand.number,
        t,
        'Sam writes ${fracStr(n, d)} as $wrong%. What is the correct percent?',
        v * 100,
        ans,
        ['$wrong%', '${fmtNum(v * 100 + 10)}%', '${fmtNum(v * 10)}%'],
        [
          'Turn the fraction into a decimal: $n ÷ $d = ${fmtNum(v)}.',
          'Multiply by 100 to get a percent.',
          'The correct percent is $ans.',
        ],
        'Check the decimal place when moving to a percent.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7mult4() {
  const t = 'Multiplying 4 digit numbers';
  final out = <MathExercise>[];
  const aItems = [(1234, 56), (2345, 67), (3123, 78), (4213, 89)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b) = aItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7m4${i + 1}',
        Strand.number,
        t,
        'What is $a × $b?',
        v.toDouble(),
        multStepsBig(a, b),
        'Multiply by the ones, then by the tens, and add the parts.',
        deltas: const [10, -10, 100, -100, 1000],
      ),
    );
  }
  const bItems = [(1023, 234), (2134, 145), (3045, 256), (4321, 167)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b) = bItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7m4${i + 5}',
        Strand.number,
        t,
        'Work out $a × $b.',
        v.toDouble(),
        multStepsBig(a, b),
        'Use partial products for each digit of the second number.',
        deltas: const [10, -10, 100, -100, 1000],
      ),
    );
  }
  const cItems = [(1250, 48, 125), (2340, 35, 234)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, boxes) = cItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7m4${i + 9}',
        Strand.number,
        t,
        'A warehouse packs $a items into each of $b trucks. How many items are packed in total? The number of trucks is $b and each truck holds $a items.',
        v.toDouble(),
        multStepsBig(a, b),
        'Multiply the load of one truck by the number of trucks.',
        deltas: const [10, -10, 100, -100, 1000],
      ),
    );
  }
  const dItems = [(2468, 37), (3579, 46)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b) = dItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7m4${i + 11}',
        Strand.number,
        t,
        'A 4 digit number times $b equals $v. What is the 4 digit number?',
        a.toDouble(),
        [
          'Divide the product by $b: $v ÷ $b.',
          '$v ÷ $b = $a.',
          'The 4 digit number is $a.',
        ],
        'Undo the multiplication with division.',
        deltas: const [10, -10, 100, -100, 1000],
      ),
    );
  }
  return out;
}

List<MathExercise> _x7decimals() {
  const t = 'Multiplying and dividing decimals';
  final out = <MathExercise>[];
  const aItems = [(3.5, 6), (4.2, 5), (2.75, 4), (6.5, 3)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b) = aItems[i];
    final v = a * b;
    out.add(
      _num('x7dc${i + 1}', Strand.number, t, 'What is ${fmtNum(a)} × $b?', v, [
        'Multiply ignoring the decimal point first, then count the decimal places in the question.',
        '${fmtNum(a)} × $b = ${fmtNum(v)}.',
        'The product is ${fmtNum(v)}.',
      ], 'Multiply, then place the decimal point.'),
    );
  }
  const bItems = [(7.5, 3), (9.6, 4), (12.5, 5), (8.4, 6)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b) = bItems[i];
    final v = a / b;
    out.add(
      _num('x7dc${i + 5}', Strand.number, t, 'What is ${fmtNum(a)} ÷ $b?', v, [
        'Divide as you would with whole numbers, keeping the decimal point in line.',
        '${fmtNum(a)} ÷ $b = ${fmtNum(v)}.',
        'The quotient is ${fmtNum(v)}.',
      ], 'Keep the decimal point in the answer above the one in the question.'),
    );
  }
  const cItems = [(2.4, 1.5), (3.2, 2.5), (4.5, 1.2)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b) = cItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7dc${i + 9}',
        Strand.number,
        t,
        'A ribbon costs ${_m(a)} per metre. What do ${fmtNum(b)} metres cost, in dollars?',
        v,
        [
          'Multiply the price by the length: ${fmtNum(a)} × ${fmtNum(b)}.',
          'Count the decimal places as you multiply.',
          'The cost is ${_m(v)}, which is ${fmtNum(v)} dollars.',
        ],
        'Price per metre times the number of metres.',
      ),
    );
  }
  const dItems = [(5.5, 2, 12), (6.3, 3, 20), (9.9, 3, 30)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, wrong) = dItems[i];
    final v = a / b;
    out.add(
      _num(
        'x7dc${i + 12}',
        Strand.number,
        t,
        'Sam says ${fmtNum(a)} ÷ $b = ${fmtNum(wrong.toDouble())}. What is the correct value?',
        v,
        [
          'Check by multiplying: the answer times $b should give ${fmtNum(a)}.',
          '${fmtNum(a)} ÷ $b = ${fmtNum(v)}.',
          'The correct value is ${fmtNum(v)}.',
        ],
        'Divide carefully and check with multiplication.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7multFractions() {
  const t = 'Multiplying fractions';
  final out = <MathExercise>[];
  const aItems = [(3, 5, 2, 7), (4, 9, 3, 8), (5, 6, 2, 5), (2, 7, 7, 8)];
  for (var i = 0; i < aItems.length; i++) {
    final (n1, d1, n2, d2) = aItems[i];
    final ans = fracStr(n1 * n2, d1 * d2);
    final av = n1 * n2 / (d1 * d2);
    out.add(
      _txt(
        'x7mf${i + 1}',
        Strand.number,
        t,
        'What is ${fracStr(n1, d1)} × ${fracStr(n2, d2)}?',
        av,
        ans,
        [
          fracStr(n1 + n2, d1 + d2),
          fracStr(n1 * n2 + 1, d1 * d2),
          fracStr(n1 * d2, d1 * n2),
        ],
        [
          'Multiply the tops: $n1 × $n2 = ${n1 * n2}. Multiply the bottoms: $d1 × $d2 = ${d1 * d2}.',
          'That gives ${n1 * n2}/${d1 * d2}.',
          'Simplify: the product is $ans.',
        ],
        'Multiply tops with tops and bottoms with bottoms.',
      ),
    );
  }
  const bItems = [(2, 3, 6), (3, 4, 8), (5, 7, 14)];
  for (var i = 0; i < bItems.length; i++) {
    final (n, d, whole) = bItems[i];
    final ans = fracStr(n * whole, d);
    final av = n * whole / d;
    out.add(
      _txt(
        'x7mf${i + 5}',
        Strand.number,
        t,
        'A recipe needs ${fracStr(n, d)} cup of rice per batch. How many cups are needed for $whole batches?',
        av,
        ans,
        [
          fracStr(n + whole, d),
          fracStr(n * whole, d * whole),
          fracStr(whole, d),
        ],
        [
          'Multiply the fraction by the number of batches: ${fracStr(n, d)} × $whole.',
          'That is ${n * whole}/$d.',
          'Simplify: you need $ans cups.',
        ],
        'Multiply the top by the whole number.',
      ),
    );
  }
  const cItems = [(1, 2, 3, 5), (2, 3, 3, 7), (4, 5, 5, 9)];
  for (var i = 0; i < cItems.length; i++) {
    final (n1, d1, n2, d2) = cItems[i];
    final ans = mixedStr(n1 * n2, d1 * d2);
    final av = n1 * n2 / (d1 * d2);
    out.add(
      _txt(
        'x7mf${i + 8}',
        Strand.number,
        t,
        'What is ${fracStr(n1, d1)} of ${fracStr(n2, d2)} of a pizza, written as a fraction of the whole pizza?',
        av,
        ans,
        [
          fracStr(n1 + n2, d1 + d2),
          fracStr(n1 * n2 + 2, d1 * d2),
          fracStr(d1, d2),
        ],
        [
          'Of means multiply: ${fracStr(n1, d1)} × ${fracStr(n2, d2)}.',
          'Multiply the tops and the bottoms: ${n1 * n2}/${d1 * d2}.',
          'As a fraction of the whole pizza, the answer is $ans.',
        ],
        'A fraction of a fraction means multiply.',
      ),
    );
  }
  const dItems = [(2, 3, 3, 4), (4, 5, 1, 2)];
  for (var i = 0; i < dItems.length; i++) {
    final (n1, d1, n2, d2) = dItems[i];
    final ans = fracStr(n1 * n2, d1 * d2);
    final av = n1 * n2 / (d1 * d2);
    out.add(
      _txt(
        'x7mf${i + 11}',
        Strand.number,
        t,
        'A garden bed is ${fracStr(n1, d1)} of a metre long and ${fracStr(n2, d2)} of a metre wide. What is its area in square metres, as a fraction?',
        av,
        ans,
        [
          fracStr(n1 + n2, d1 + d2),
          fracStr(n1 * n2 + 1, d1 * d2),
          fracStr(n1 * d2, d1 * n2),
        ],
        [
          'Area is length times width: ${fracStr(n1, d1)} × ${fracStr(n2, d2)}.',
          'Multiply the tops and the bottoms: ${n1 * n2}/${d1 * d2}.',
          'Simplify: the area is $ans square metres.',
        ],
        'Area of a rectangle is length times width.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7multIntegers() {
  const t = 'Multiplying integers';
  final out = <MathExercise>[];
  const aItems = [(-4, 7), (6, -8), (-9, -3), (-5, -6)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b) = aItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7mi${i + 1}',
        Strand.number,
        t,
        'What is ${fmtNum(a.toDouble())} × ${fmtNum(b.toDouble())}?',
        v.toDouble(),
        [
          'Multiply the sizes: ${a.abs()} × ${b.abs()} = ${v.abs()}.',
          '${(a < 0) != (b < 0) ? 'The signs are different, so the answer is negative' : 'The signs are the same, so the answer is positive'}.',
          '${fmtNum(a.toDouble())} × ${fmtNum(b.toDouble())} = ${fmtNum(v.toDouble())}.',
        ],
        'Multiply first, then decide the sign.',
      ),
    );
  }
  const bItems = [(-3, 5, 4), (7, -2, 3), (-4, -4, 2), (5, 6, -2)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b, c) = bItems[i];
    final v = a * b * c;
    out.add(
      _num(
        'x7mi${i + 5}',
        Strand.number,
        t,
        'What is ${fmtNum(a.toDouble())} × ${fmtNum(b.toDouble())} × ${fmtNum(c.toDouble())}?',
        v.toDouble(),
        [
          'Multiply the first two: ${fmtNum(a.toDouble())} × ${fmtNum(b.toDouble())} = ${fmtNum((a * b).toDouble())}.',
          'Multiply by the last one: ${fmtNum((a * b).toDouble())} × ${fmtNum(c.toDouble())}.',
          'The product is ${fmtNum(v.toDouble())}.',
        ],
        'Work left to right, watching the signs.',
      ),
    );
  }
  const cItems = [(-6, 4, 20), (8, -3, -20), (-7, -5, 30)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, wrong) = cItems[i];
    final v = a * b;
    out.add(
      _num(
        'x7mi${i + 9}',
        Strand.number,
        t,
        'Sam says ${fmtNum(a.toDouble())} × ${fmtNum(b.toDouble())} = ${fmtNum(wrong.toDouble())}. What is the correct product?',
        v.toDouble(),
        [
          'Multiply the sizes: ${a.abs()} × ${b.abs()} = ${v.abs()}.',
          '${(a < 0) != (b < 0) ? 'Different signs give a negative product' : 'Same signs give a positive product'}.',
          'The correct product is ${fmtNum(v.toDouble())}.',
        ],
        'Check the sign rule for multiplication.',
      ),
    );
  }
  const dItems = [(-4, 6), (-5, 7), (-8, 2)];
  for (var i = 0; i < dItems.length; i++) {
    final (change, days) = dItems[i];
    final v = change * days;
    out.add(
      _num(
        'x7mi${i + 12}',
        Strand.number,
        t,
        'A tank loses ${change.abs()} litres a day, written as ${fmtNum(change.toDouble())} litres a day. What is the total change after $days days, in litres?',
        v.toDouble(),
        [
          'Multiply the daily change by the days: ${fmtNum(change.toDouble())} × $days.',
          '${change.abs()} × $days = ${v.abs()}, and the change is a loss.',
          'The total change is ${fmtNum(v.toDouble())} litres.',
        ],
        'A loss each day gives a negative total change.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7numbersBetween() {
  const t = 'Numbers between two amounts';
  final out = <MathExercise>[];
  const aItems = [
    ('0.15', '0.25', '0.2', 0.2, '0.1', '0.3', '0.35'),
    ('1/5', '2/5', '0.3', 0.3, '0.1', '0.5', '0.45'),
    ('0.55', '0.65', '3/5', 0.6, '0.5', '0.7', '0.52'),
    ('2/3', '3/4', '0.7', 0.7, '0.6', '0.8', '0.65'),
  ];
  for (var i = 0; i < aItems.length; i++) {
    final (lo, hi, ans, av, d1, d2, d3) = aItems[i];
    out.add(
      _txt(
        'x7nb${i + 1}',
        Strand.number,
        t,
        'Which number is between $lo and $hi?',
        av,
        ans,
        [d1, d2, d3],
        [
          'Turn the ends into decimals if needed and look for a value in between.',
          '$ans sits between $lo and $hi, while the other choices fall outside.',
          'A number between $lo and $hi is $ans.',
        ],
        'Compare each choice with both ends.',
      ),
    );
  }
  const bItems = [
    ('0.4', '0.5', '0.45', 0.45, '0.35', '0.55', '0.42 is not an option here'),
    ('1/3', '2/3', '0.5', 0.5, '0.25', '0.75', '0.3'),
    ('0.05', '0.15', '0.1', 0.1, '0.02', '0.2', '0.04'),
    ('5/6', '1', '0.9', 0.9, '0.8', '1.1', '0.75'),
  ];
  for (var i = 0; i < bItems.length; i++) {
    final (lo, hi, ans, av, d1, d2, _) = bItems[i];
    // The last distractor must NOT be between lo and hi:
    final safeD3 = av == 0.45
        ? '0.52'
        : av == 0.5
        ? '0.7'
        : av == 0.1
        ? '0.18'
        : '1.05';
    out.add(
      _txt(
        'x7nb${i + 5}',
        Strand.number,
        t,
        'Which number lies between $lo and $hi on a number line?',
        av,
        ans,
        [d1, d2, safeD3],
        [
          'Place each choice on a number line between the two ends.',
          '$ans falls strictly between $lo and $hi.',
          'A number between $lo and $hi is $ans.',
        ],
        'Check each choice against the lower end first.',
      ),
    );
  }
  const cItems = [
    (
      '${minus}0.5',
      '0',
      '${minus}0.25',
      -0.25,
      '${minus}0.6',
      '0.1',
      '${minus}0.75',
    ),
    (
      '${minus}1',
      '${minus}0.5',
      '${minus}0.75',
      -0.75,
      '${minus}1.2',
      '${minus}0.4',
      '${minus}0.25',
    ),
    ('${minus}0.2', '0.2', '0', 0.0, '${minus}0.3', '0.3', '0.25'),
  ];
  for (var i = 0; i < cItems.length; i++) {
    final (lo, hi, ans, av, d1, d2, d3) = cItems[i];
    out.add(
      _txt(
        'x7nb${i + 9}',
        Strand.number,
        t,
        'Which number is between $lo and $hi?',
        av,
        ans,
        [d1, d2, d3],
        [
          'With negatives, numbers closer to zero are greater.',
          '$ans is greater than $lo and less than $hi.',
          'A number between $lo and $hi is $ans.',
        ],
        'Picture the numbers on a number line.',
      ),
    );
  }
  const dItems = [
    ('0.2', '0.3', '1/4', 0.25, '0.15', '0.35', '0.18'),
    ('0.7', '0.9', '4/5', 0.8, '0.65', '0.95', '0.6'),
    ('1/2', '3/4', '0.6', 0.6, '0.45', '0.8', '0.4'),
  ];
  for (var i = 0; i < dItems.length; i++) {
    final (lo, hi, ans, av, d1, d2, d3) = dItems[i];
    out.add(
      _txt(
        'x7nb${i + 12}',
        Strand.number,
        t,
        'Which number comes between $lo and $hi when they are put in order?',
        av,
        ans,
        [d1, d2, d3],
        [
          'Order the ends: $lo first, then $hi.',
          '$ans is bigger than $lo and smaller than $hi.',
          'A number between $lo and $hi is $ans.',
        ],
        'Compare each choice with the smaller end, then the bigger end.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7orderOps() {
  const t = 'Order of operations';
  final out = <MathExercise>[];
  const aItems = [(2, 3, 4), (5, 2, 6), (3, 4, 3), (6, 3, 2)];
  for (var i = 0; i < aItems.length; i++) {
    final (a, b, c) = aItems[i];
    final v = (a + b) * c;
    out.add(
      _num(
        'x7oo${i + 1}',
        Strand.number,
        t,
        'What is ($a + $b) × $c?',
        v.toDouble(),
        [
          'Brackets first: $a + $b = ${a + b}.',
          'Then multiply: ${a + b} × $c.',
          '($a + $b) × $c = $v.',
        ],
        'Always do the brackets first.',
      ),
    );
  }
  const bItems = [(20, 4, 3), (18, 3, 2), (24, 6, 5), (30, 5, 4)];
  for (var i = 0; i < bItems.length; i++) {
    final (a, b, c) = bItems[i];
    final v = a ~/ b + c;
    out.add(
      _num(
        'x7oo${i + 5}',
        Strand.number,
        t,
        'What is $a ÷ $b + $c?',
        v.toDouble(),
        [
          'Division comes before addition: $a ÷ $b = ${a ~/ b}.',
          'Then add: ${a ~/ b} + $c.',
          '$a ÷ $b + $c = $v.',
        ],
        'Division and multiplication come before adding and subtracting.',
      ),
    );
  }
  const cItems = [(4, 3, 5, 2), (2, 6, 3, 4), (5, 2, 4, 3)];
  for (var i = 0; i < cItems.length; i++) {
    final (a, b, c, d) = cItems[i];
    final v = a + b * c - d;
    out.add(
      _num(
        'x7oo${i + 9}',
        Strand.number,
        t,
        'What is $a + $b × $c $minus $d?',
        v.toDouble(),
        [
          'Multiply first: $b × $c = ${b * c}.',
          'Then work left to right: $a + ${b * c} $minus $d.',
          '$a + $b × $c $minus $d = $v.',
        ],
        'Multiply before you add or subtract.',
      ),
    );
  }
  const dItems = [(3, 4, 2, 14), (5, 3, 3, 24), (2, 7, 4, 36)];
  for (var i = 0; i < dItems.length; i++) {
    final (a, b, c, wrong) = dItems[i];
    final v = a + b * c;
    out.add(
      _num(
        'x7oo${i + 12}',
        Strand.number,
        t,
        'Sam worked out $a + $b × $c from left to right and got $wrong. What is the correct value?',
        v.toDouble(),
        [
          'Multiplication comes first: $b × $c = ${b * c}.',
          'Then add: $a + ${b * c}.',
          'The correct value is $v.',
        ],
        'Left to right only applies within the same level.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7pctChange() {
  const t = 'Percent increase and decrease';
  final out = <MathExercise>[];
  const aItems = [(40, 50), (120, 25), (64, 75), (90, 20)];
  for (var i = 0; i < aItems.length; i++) {
    final (base, pct) = aItems[i];
    final v = base * (100 + pct) / 100;
    out.add(
      _num(
        'x7pc${i + 1}',
        Strand.number,
        t,
        'A jacket costs ${_m(base.toDouble())}. Its price goes up by $pct%. What is the new price, in dollars?',
        v,
        [
          'The increase is $pct% of $base: ${_m(base * pct / 100)}.',
          'Add it to the old price: $base + ${fmtNum(base * pct / 100)}.',
          'The new price is ${_m(v)}, which is ${fmtNum(v)} dollars.',
        ],
        'Find the increase, then add it on.',
      ),
    );
  }
  const bItems = [(150, 20), (80, 35), (240, 15), (60, 45)];
  for (var i = 0; i < bItems.length; i++) {
    final (base, pct) = bItems[i];
    final v = base * (100 - pct) / 100;
    out.add(
      _num(
        'x7pc${i + 5}',
        Strand.number,
        t,
        'A bike costs ${_m(base.toDouble())}. It is on sale for $pct% off. What is the sale price, in dollars?',
        v,
        [
          'The discount is $pct% of $base: ${_m(base * pct / 100)}.',
          'Take it away from the old price: $base $minus ${fmtNum(base * pct / 100)}.',
          'The sale price is ${_m(v)}, which is ${fmtNum(v)} dollars.',
        ],
        'Find the discount, then take it away.',
      ),
    );
  }
  const cItems = [(50, 75), (80, 100), (200, 230)];
  for (var i = 0; i < cItems.length; i++) {
    final (base, now) = cItems[i];
    final v = (now - base) * 100 / base;
    out.add(
      _num(
        'x7pc${i + 9}',
        Strand.number,
        t,
        'A plant grows from $base cm to $now cm. By what percent did it grow?',
        v,
        [
          'The growth is $now $minus $base = ${now - base} cm.',
          'Divide by the starting height: ${now - base} ÷ $base = ${fmtNum((now - base) / base)}.',
          'As a percent, the growth is ${fmtNum(v)}%.',
        ],
        'Divide the change by the starting amount.',
        deltas: const [5, -5, 10, -10, 25],
      ),
    );
  }
  const dItems = [(100, 30, 135), (60, 50, 95), (250, 10, 280)];
  for (var i = 0; i < dItems.length; i++) {
    final (base, pct, wrong) = dItems[i];
    final v = base * (100 + pct) / 100;
    out.add(
      _num(
        'x7pc${i + 12}',
        Strand.number,
        t,
        'Sam says increasing $base by $pct% gives ${fmtNum(wrong.toDouble())}. What is the correct result?',
        v,
        [
          'The increase is $pct% of $base: ${fmtNum(base * pct / 100)}.',
          'Add it on: $base + ${fmtNum(base * pct / 100)}.',
          'The correct result is ${fmtNum(v)}.',
        ],
        'The increase is a percent of the starting amount.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7rounding() {
  const t = 'Rounding decimals';
  final out = <MathExercise>[];
  const aItems = [(6.48, 6.5), (3.274, 3.3), (8.56, 8.6), (12.349, 12.3)];
  for (var i = 0; i < aItems.length; i++) {
    final (x, ans) = aItems[i];
    out.add(
      _num(
        'x7rd${i + 1}',
        Strand.number,
        t,
        'Round ${fmtNum(x)} to the nearest tenth.',
        ans,
        [
          'Look at the hundredths digit of ${fmtNum(x)}.',
          'It decides whether the tenths digit goes up or stays.',
          '${fmtNum(x)} rounded to the nearest tenth is ${fmtNum(ans)}.',
        ],
        'Look at the digit right after the tenths place.',
        deltas: const [0.1, -0.1, 1, -1, 0.5],
      ),
    );
  }
  const bItems = [(4.386, 4.39), (7.542, 7.54), (9.678, 9.68), (2.915, 2.92)];
  for (var i = 0; i < bItems.length; i++) {
    final (x, ans) = bItems[i];
    out.add(
      _num(
        'x7rd${i + 5}',
        Strand.number,
        t,
        'Round ${fmtNum(x)} to the nearest hundredth.',
        ans,
        [
          'Look at the thousandths digit of ${fmtNum(x)}.',
          'It decides whether the hundredths digit goes up or stays.',
          '${fmtNum(x)} rounded to the nearest hundredth is ${fmtNum(ans)}.',
        ],
        'Look at the digit right after the hundredths place.',
        deltas: const [0.01, -0.01, 0.1, -0.1, 1],
      ),
    );
  }
  const cItems = [(15.62, 16), (27.38, 27), (43.91, 44)];
  for (var i = 0; i < cItems.length; i++) {
    final (x, ans) = cItems[i];
    out.add(
      _num(
        'x7rd${i + 9}',
        Strand.number,
        t,
        'A ribbon is ${fmtNum(x)} cm long. What is its length rounded to the nearest whole centimetre?',
        ans.toDouble(),
        [
          'Look at the tenths digit of ${fmtNum(x)}.',
          'It decides whether to round up or down to a whole number.',
          'The length rounded to the nearest whole centimetre is $ans.',
        ],
        'Tenths of 5 or more round up.',
      ),
    );
  }
  const dItems = [(5.47, 1, 5.4), (8.263, 2, 8.2), (3.86, 1, 3.8)];
  for (var i = 0; i < dItems.length; i++) {
    final (x, place, wrong) = dItems[i];
    final ans = place == 1 ? (x * 10).round() / 10 : (x * 100).round() / 100;
    final placeName = place == 1 ? 'tenth' : 'hundredth';
    out.add(
      _num(
        'x7rd${i + 12}',
        Strand.number,
        t,
        'Sam rounds ${fmtNum(x)} to the nearest $placeName and gets ${fmtNum(wrong)}. What is the correct rounding?',
        ans,
        [
          'Look at the digit after the ${placeName}s place in ${fmtNum(x)}.',
          'Use it to decide whether the last kept digit goes up or stays.',
          '${fmtNum(x)} rounded to the nearest $placeName is ${fmtNum(ans)}.',
        ],
        'Five or more in the next place rounds up.',
        deltas: place == 1
            ? const [0.1, -0.1, 1, -1, 0.5]
            : const [0.01, -0.01, 0.1, -0.1, 1],
      ),
    );
  }
  return out;
}

List<MathExercise> _x7wholeNumbers() {
  const t = 'Whole numbers to 1 billion';
  final out = <MathExercise>[];
  const aItems = [
    ('3', '3,450,000,000', 3000000000),
    ('6', '6,120,000,000', 6000000000),
    ('8', '8,003,000,000', 8000000000),
    ('4', '4,560,000,000', 4000000000),
  ];
  for (var i = 0; i < aItems.length; i++) {
    final (digit, numText, v) = aItems[i];
    final ans = fmtInt(v);
    out.add(
      _txt(
        'x7wn${i + 1}',
        Strand.number,
        t,
        'What is the value of the digit $digit in $numText?',
        v.toDouble(),
        ans,
        [fmtInt(v ~/ 10), fmtInt(v * 10), fmtInt(v ~/ 100)],
        [
          'The digit $digit sits in the billions place of $numText.',
          'One billion is 1,000,000,000, and $digit billions is $digit × 1,000,000,000.',
          'The value of the digit $digit is $ans.',
        ],
        'Name the place the digit sits in.',
      ),
    );
  }
  const bItems = [
    ('7', '2,700,000,000', 700000000),
    ('9', '1,900,000,000', 900000000),
    ('5', '3,050,000,000', 50000000),
    ('2', '6,200,000,000', 200000000),
  ];
  for (var i = 0; i < bItems.length; i++) {
    final (digit, numText, v) = bItems[i];
    final ans = fmtInt(v);
    out.add(
      _txt(
        'x7wn${i + 5}',
        Strand.number,
        t,
        'In the number $numText, what is the value of the digit $digit?',
        v.toDouble(),
        ans,
        [fmtInt(v * 10), fmtInt(v ~/ 10), fmtInt(v * 100)],
        [
          'Find the place of the digit $digit inside $numText.',
          'Multiply the digit by the value of its place.',
          'The value of the digit $digit is $ans.',
        ],
        'Count the places from the right.',
      ),
    );
  }
  const cItems = [
    ('45,000,000', 45000000),
    ('320,000,000', 320000000),
    ('7,000,000,000', 7000000000),
  ];
  for (var i = 0; i < cItems.length; i++) {
    final (numText, v) = cItems[i];
    final digits = v.toString().length;
    out.add(
      _num(
        'x7wn${i + 9}',
        Strand.number,
        t,
        'How many digits are in the number $numText?',
        digits.toDouble(),
        [
          'Count the digits in groups of three from the right: $numText.',
          'The groups add up to $digits digits in total.',
          'The number $numText has $digits digits.',
        ],
        'Count in groups of three places.',
      ),
    );
  }
  const dItems = [
    (5000000000, 'five billion'),
    (2500000000, 'two billion five hundred million'),
    (900000000, 'nine hundred million'),
  ];
  for (var i = 0; i < dItems.length; i++) {
    final (v, words) = dItems[i];
    final ans = fmtInt(v);
    out.add(
      _txt(
        'x7wn${i + 12}',
        Strand.number,
        t,
        'What number do the words $words name?',
        v.toDouble(),
        ans,
        [fmtInt(v ~/ 10), fmtInt(v * 10), fmtInt(v ~/ 100)],
        [
          'Read the words in groups: billions first, then millions.',
          'Build the number group by group.',
          'The words $words name the number $ans.',
        ],
        'Match each word group to its place value group.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7circleArea() {
  const t = 'Area of a circle';
  final out = <MathExercise>[];
  const aItems = [4, 6, 7, 12];
  for (var i = 0; i < aItems.length; i++) {
    final r = aItems[i];
    final v = 3.14 * r * r;
    out.add(
      _num(
        'x7ca${i + 1}',
        Strand.spatial,
        t,
        'A circle has a diameter of ${2 * r} cm. Use pi = 3.14. What is its area in square centimetres?',
        v,
        [
          'The radius is half the diameter: ${2 * r} ÷ 2 = $r cm.',
          'Area = pi × radius² = 3.14 × $r² = 3.14 × ${r * r}.',
          'The area is ${fmtNum(v)} square centimetres.',
        ],
        'Find the radius before you use the area formula.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const bItems = [3, 5, 8, 10];
  for (var i = 0; i < bItems.length; i++) {
    final r = bItems[i];
    final v = 3.14 * r * r;
    out.add(
      _num(
        'x7ca${i + 5}',
        Strand.spatial,
        t,
        'A round rug has a radius of $r m. Use pi = 3.14. What is the area of the rug in square metres?',
        v,
        [
          'Area = pi × radius².',
          '3.14 × $r² = 3.14 × ${r * r} = ${fmtNum(v)}.',
          'The area of the rug is ${fmtNum(v)} square metres.',
        ],
        'Square the radius, then multiply by pi.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const cItems = [(5, 153.86), (2, 10.5), (9, 260.0)];
  for (var i = 0; i < cItems.length; i++) {
    final (r, wrong) = cItems[i];
    final v = 3.14 * r * r;
    out.add(
      _num(
        'x7ca${i + 9}',
        Strand.spatial,
        t,
        'Sam says the area of a circle with radius $r cm is ${fmtNum(wrong)} square centimetres, using pi = 3.14. What is the correct area?',
        v,
        [
          'Area = pi × radius² = 3.14 × $r².',
          '3.14 × ${r * r} = ${fmtNum(v)}.',
          'The correct area is ${fmtNum(v)} square centimetres.',
        ],
        'Radius squared means radius times radius.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const dItems = [(28.26, 3), (78.5, 5), (200.96, 8)];
  for (var i = 0; i < dItems.length; i++) {
    final (area, r) = dItems[i];
    out.add(
      _num(
        'x7ca${i + 12}',
        Strand.spatial,
        t,
        'A circle has an area of ${fmtNum(area)} square centimetres, using pi = 3.14. What is its radius in centimetres?',
        r.toDouble(),
        [
          'Area ÷ pi gives radius²: ${fmtNum(area)} ÷ 3.14 = ${r * r}.',
          'The square root of ${r * r} is $r.',
          'The radius is $r centimetres.',
        ],
        'Work backwards from the area formula.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7circumference() {
  const t = 'Circumference of a circle';
  final out = <MathExercise>[];
  const aItems = [4, 6, 9, 12];
  for (var i = 0; i < aItems.length; i++) {
    final r = aItems[i];
    final v = 2 * 3.14 * r;
    out.add(
      _num(
        'x7ci${i + 1}',
        Strand.spatial,
        t,
        'What is the circumference of a circle with radius $r cm? Use 3.14 for pi.',
        v,
        [
          'Circumference = 2 × pi × radius.',
          '2 × 3.14 × $r = ${fmtNum(v)}.',
          'The circumference is ${fmtNum(v)} cm.',
        ],
        'Double the radius, then multiply by pi.',
        deltas: const [1, -1, 0.5, -0.5, 10],
      ),
    );
  }
  const bItems = [7, 14, 20, 3];
  for (var i = 0; i < bItems.length; i++) {
    final d = bItems[i];
    final v = 3.14 * d;
    out.add(
      _num(
        'x7ci${i + 5}',
        Strand.spatial,
        t,
        'A wheel has a diameter of $d cm. How far does it roll in one full turn, in centimetres? Use 3.14 for pi.',
        v,
        [
          'One full turn rolls out the circumference: pi × diameter.',
          '3.14 × $d = ${fmtNum(v)}.',
          'The wheel rolls ${fmtNum(v)} cm in one full turn.',
        ],
        'One turn covers exactly the circumference.',
        deltas: const [1, -1, 0.5, -0.5, 10],
      ),
    );
  }
  const cItems = [(5, 30), (8, 55), (11, 70)];
  for (var i = 0; i < cItems.length; i++) {
    final (r, wrong) = cItems[i];
    final v = 2 * 3.14 * r;
    out.add(
      _num(
        'x7ci${i + 9}',
        Strand.spatial,
        t,
        'Sam says the circumference of a circle with radius $r cm is ${fmtNum(wrong.toDouble())} cm, using 3.14 for pi. What is the correct circumference?',
        v,
        [
          'Circumference = 2 × pi × radius = 2 × 3.14 × $r.',
          '2 × 3.14 × $r = ${fmtNum(v)}.',
          'The correct circumference is ${fmtNum(v)} cm.',
        ],
        'Do not forget the factor of 2 with a radius.',
        deltas: const [1, -1, 0.5, -0.5, 10],
      ),
    );
  }
  const dItems = [(31.4, 5), (62.8, 10), (18.84, 3)];
  for (var i = 0; i < dItems.length; i++) {
    final (circ, r) = dItems[i];
    out.add(
      _num(
        'x7ci${i + 12}',
        Strand.spatial,
        t,
        'A circle has a circumference of ${fmtNum(circ)} cm, using 3.14 for pi. What is its radius in centimetres?',
        r.toDouble(),
        [
          'Circumference = 2 × pi × radius, so radius = circumference ÷ (2 × 3.14).',
          '${fmtNum(circ)} ÷ 6.28 = $r.',
          'The radius is $r centimetres.',
        ],
        'Work backwards from the circumference formula.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7scale() {
  const t = 'Scale and dilations';
  final out = <MathExercise>[];
  const aItems = [(8, 4), (12, 3), (5, 6), (9, 5)];
  for (var i = 0; i < aItems.length; i++) {
    final (w, f) = aItems[i];
    final v = w * f;
    final ans = '$v cm';
    out.add(
      _txt(
        'x7sc${i + 1}',
        Strand.spatial,
        t,
        'A drawing $w cm tall is enlarged by a scale factor of $f. How tall is the enlargement?',
        v.toDouble(),
        ans,
        ['${v ~/ f} cm', '${v + f} cm', '${v * 2} cm'],
        [
          'Multiply the drawing size by the scale factor: $w × $f.',
          '$w × $f = $v.',
          'The enlargement is $ans tall.',
        ],
        'Enlarging means multiplying by the scale factor.',
      ),
    );
  }
  const bItems = [(1, 8, 6), (1, 10, 7), (2, 5, 8), (1, 4, 12)];
  for (var i = 0; i < bItems.length; i++) {
    final (cm, km, len) = bItems[i];
    final v = len * km ~/ cm;
    final ans = '$v km';
    out.add(
      _txt(
        'x7sc${i + 5}',
        Strand.spatial,
        t,
        'A map uses a scale of $cm cm to $km km. A lake is $len cm long on the map. How long is the lake in real life?',
        v.toDouble(),
        ans,
        ['${v + km} km', '${v - km} km', '${len + km} km'],
        [
          'Each $cm cm on the map stands for $km km.',
          'The lake is $len cm on the map: $len × $km ÷ $cm = $v.',
          'The lake is $ans long in real life.',
        ],
        'Multiply the map length by the real length for each unit.',
      ),
    );
  }
  const cItems = [(16, 4), (24, 6), (30, 5)];
  for (var i = 0; i < cItems.length; i++) {
    final (big, small) = cItems[i];
    final v = big ~/ small;
    out.add(
      _num(
        'x7sc${i + 9}',
        Strand.spatial,
        t,
        'A photo is enlarged from $small cm wide to $big cm wide. What is the scale factor of the enlargement?',
        v.toDouble(),
        [
          'Divide the new size by the old size: $big ÷ $small.',
          '$big ÷ $small = $v.',
          'The scale factor is $v.',
        ],
        'Scale factor is new size divided by old size.',
      ),
    );
  }
  const dItems = [(10, 3, 25), (14, 2, 30), (6, 4, 20)];
  for (var i = 0; i < dItems.length; i++) {
    final (w, f, wrong) = dItems[i];
    final v = w * f;
    final ans = '$v cm';
    out.add(
      _txt(
        'x7sc${i + 12}',
        Strand.spatial,
        t,
        'Sam says enlarging a $w cm photo by a scale factor of $f gives a width of $wrong cm. What is the correct width?',
        v.toDouble(),
        ans,
        ['$wrong cm', '${v + f + 3} cm', '${v - w} cm'],
        [
          'Multiply the width by the scale factor: $w × $f.',
          '$w × $f = $v.',
          'The correct width is $ans.',
        ],
        'Enlarging multiplies every length by the same factor.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7cylinderSA() {
  const t = 'Surface area of a cylinder';
  final out = <MathExercise>[];
  const aItems = [(3, 6), (4, 5), (2, 9), (6, 3)];
  for (var i = 0; i < aItems.length; i++) {
    final (r, h) = aItems[i];
    final v = 2 * 3.14 * r * (r + h);
    out.add(
      _num(
        'x7cs${i + 1}',
        Strand.spatial,
        t,
        'A cylinder has a radius of $r cm and a height of $h cm. What is its surface area? Use 3.14 for pi.',
        v,
        [
          'Surface area = 2 × pi × radius × (radius + height).',
          '2 × 3.14 × $r × ${r + h} = ${fmtNum(v)}.',
          'The surface area is ${fmtNum(v)} square centimetres.',
        ],
        'Add the two round ends and the curved side.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const bItems = [(5, 6), (3, 9), (4, 7), (2, 12)];
  for (var i = 0; i < bItems.length; i++) {
    final (r, h) = bItems[i];
    final v = 2 * 3.14 * r * h;
    out.add(
      _num(
        'x7cs${i + 5}',
        Strand.spatial,
        t,
        'A can has a radius of $r cm and a height of $h cm. What is the area of its curved side only, in square centimetres? Use 3.14 for pi.',
        v,
        [
          'The curved side unrolls into a rectangle: 2 × pi × radius × height.',
          '2 × 3.14 × $r × $h = ${fmtNum(v)}.',
          'The curved side area is ${fmtNum(v)} square centimetres.',
        ],
        'The curved side is a rectangle wrapped around.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const cItems = [(3, 5, 200), (4, 4, 300), (5, 5, 450)];
  for (var i = 0; i < cItems.length; i++) {
    final (r, h, wrong) = cItems[i];
    final v = 2 * 3.14 * r * (r + h);
    out.add(
      _num(
        'x7cs${i + 9}',
        Strand.spatial,
        t,
        'Sam says the surface area of a cylinder with radius $r cm and height $h cm is ${fmtNum(wrong.toDouble())} square centimetres, using 3.14 for pi. What is the correct surface area?',
        v,
        [
          'Surface area = 2 × pi × radius × (radius + height).',
          '2 × 3.14 × $r × ${r + h} = ${fmtNum(v)}.',
          'The correct surface area is ${fmtNum(v)} square centimetres.',
        ],
        'Remember both round ends plus the curved side.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const dItems = [(2, 5), (3, 4), (5, 2)];
  for (var i = 0; i < dItems.length; i++) {
    final (r, h) = dItems[i];
    final v = 2 * 3.14 * r * r;
    out.add(
      _num(
        'x7cs${i + 12}',
        Strand.spatial,
        t,
        'A cylinder has a radius of $r cm and a height of $h cm. What is the total area of its two round ends, in square centimetres? Use 3.14 for pi.',
        v,
        [
          'One round end has area pi × radius² = 3.14 × $r² = ${fmtNum(3.14 * r * r)}.',
          'Two ends: 2 × ${fmtNum(3.14 * r * r)}.',
          'The two round ends total ${fmtNum(v)} square centimetres.',
        ],
        'Each end is a circle, and there are two of them.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  return out;
}

String _pt(int x, int y) =>
    '(${fmtNum(x.toDouble())}, ${fmtNum(y.toDouble())})';

List<MathExercise> _x7transformations() {
  const t = 'Transformations on a coordinate grid';
  final out = <MathExercise>[];
  const aItems = [(4, 2, 3, 1), (1, 5, 2, 4), (6, 3, 5, 2), (2, 2, 4, 6)];
  for (var i = 0; i < aItems.length; i++) {
    final (x, y, dx, dy) = aItems[i];
    final nx = x + dx;
    final ny = y + dy;
    final ans = _pt(nx, ny);
    out.add(
      _txt(
        'x7tr${i + 1}',
        Strand.spatial,
        t,
        'A point at ${_pt(x, y)} is slid $dx squares to the right and $dy squares up. Where does it land?',
        0,
        ans,
        [_pt(x + dx, y), _pt(x, y + dy), _pt(x - dx, y + dy)],
        [
          'Sliding right adds to x: $x + $dx = $nx. Sliding up adds to y: $y + $dy = $ny.',
          'Put the new x and new y together.',
          'The point lands at $ans.',
        ],
        'Right and up both add.',
      ),
    );
  }
  const bItems = [(3, 4), (5, 2), (2, 6), (7, 1)];
  for (var i = 0; i < bItems.length; i++) {
    final (x, y) = bItems[i];
    final ans = _pt(-x, y);
    out.add(
      _txt(
        'x7tr${i + 5}',
        Strand.spatial,
        t,
        'A point at ${_pt(x, y)} is flipped over the y axis. Where does it land?',
        0,
        ans,
        [_pt(x, -y), _pt(-x, -y), _pt(y, x)],
        [
          'A flip over the y axis changes the sign of x only.',
          '$x becomes ${fmtNum((-x).toDouble())} and y stays $y.',
          'The point lands at $ans.',
        ],
        'A flip over the y axis changes the sign of x.',
      ),
    );
  }
  const cItems = [(4, 3), (2, 5), (6, 2)];
  for (var i = 0; i < cItems.length; i++) {
    final (x, y) = cItems[i];
    final ans = _pt(x, -y);
    out.add(
      _txt(
        'x7tr${i + 9}',
        Strand.spatial,
        t,
        'A point at ${_pt(x, y)} is flipped over the x axis. Where does it land?',
        0,
        ans,
        [_pt(-x, y), _pt(-x, -y), _pt(y, x)],
        [
          'A flip over the x axis changes the sign of y only.',
          '$y becomes ${fmtNum((-y).toDouble())} and x stays $x.',
          'The point lands at $ans.',
        ],
        'A flip over the x axis changes the sign of y.',
      ),
    );
  }
  const dItems = [(3, 2, 1, 4), (5, 1, 2, 3), (2, 4, 3, 2)];
  for (var i = 0; i < dItems.length; i++) {
    final (x, y, dx, dy) = dItems[i];
    final nx = x - dx;
    final ny = y - dy;
    final ans = _pt(nx, ny);
    out.add(
      _txt(
        'x7tr${i + 12}',
        Strand.spatial,
        t,
        'Sam slides the point ${_pt(x, y)} by $dx squares to the left and $dy squares down and says it lands at ${_pt(x + dx, y + dy)}. Where does it really land?',
        0,
        ans,
        [_pt(x + dx, y + dy), _pt(x - dx, y), _pt(x, y - dy)],
        [
          'Left takes away from x: $x $minus $dx = ${fmtNum(nx.toDouble())}. Down takes away from y: $y $minus $dy = ${fmtNum(ny.toDouble())}.',
          'Put the new x and new y together.',
          'The point really lands at $ans.',
        ],
        'Left and down both subtract.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7volumeCapacity() {
  const t = 'Volume and capacity';
  final out = <MathExercise>[];
  const aItems = [4.25, 1.25, 6.75, 0.4];
  for (var i = 0; i < aItems.length; i++) {
    final l = aItems[i];
    final v = l * 1000;
    final ans = '${fmtNum(v)} mL';
    out.add(
      _txt(
        'x7vc${i + 1}',
        Strand.spatial,
        t,
        'How many millilitres are in ${fmtNum(l)} litres?',
        v,
        ans,
        [
          '${fmtNum(v / 10)} mL',
          '${fmtNum(v * 10)} mL',
          '${fmtNum(v / 100)} mL',
        ],
        [
          'One litre is 1000 millilitres.',
          '${fmtNum(l)} × 1000 = ${fmtNum(v)}.',
          'There are $ans in ${fmtNum(l)} litres.',
        ],
        'Multiply litres by 1000 to get millilitres.',
      ),
    );
  }
  const bItems = [3500, 800, 1250, 60];
  for (var i = 0; i < bItems.length; i++) {
    final ml = bItems[i];
    final v = ml / 1000;
    final ans = '${fmtNum(v)} L';
    out.add(
      _txt(
        'x7vc${i + 5}',
        Strand.spatial,
        t,
        'How many litres are in $ml millilitres?',
        v,
        ans,
        ['${fmtNum(v * 10)} L', '${fmtNum(v / 10)} L', '${fmtNum(v + 2)} L'],
        [
          'Divide millilitres by 1000 to get litres.',
          '$ml ÷ 1000 = ${fmtNum(v)}.',
          '$ml millilitres is $ans.',
        ],
        'Divide by 1000 to go from millilitres to litres.',
      ),
    );
  }
  const cItems = [(2, 750), (3, 250), (5, 400)];
  for (var i = 0; i < cItems.length; i++) {
    final (l, cup) = cItems[i];
    final totalMl = l * 1000 + cup;
    final ans = '${fmtNum(totalMl.toDouble())} mL';
    out.add(
      _txt(
        'x7vc${i + 9}',
        Strand.spatial,
        t,
        'A jug holds $l litres and a cup holds $cup millilitres. How many millilitres do they hold in total?',
        totalMl.toDouble(),
        ans,
        [
          '${fmtNum((totalMl - 500).toDouble())} mL',
          '${fmtNum((l + cup).toDouble())} mL',
          '${fmtNum((totalMl + 250).toDouble())} mL',
        ],
        [
          'Turn the litres into millilitres: $l × 1000 = ${l * 1000}.',
          'Add the cup: ${l * 1000} + $cup = $totalMl.',
          'They hold $ans in total.',
        ],
        'Get both amounts into millilitres before adding.',
      ),
    );
  }
  const dItems = [(3.5, 3000.0), (0.9, 9000.0), (12.0, 1200.0)];
  for (var i = 0; i < dItems.length; i++) {
    final (l, wrong) = dItems[i];
    final v = l * 1000;
    final ans = '${fmtNum(v)} mL';
    out.add(
      _txt(
        'x7vc${i + 12}',
        Strand.spatial,
        t,
        'Sam says ${fmtNum(l)} litres is ${fmtNum(wrong.toDouble())} millilitres. How many millilitres is it really?',
        v,
        ans,
        [
          '${fmtNum(wrong.toDouble())} mL',
          '${fmtNum(v / 100)} mL',
          '${fmtNum(v + 500)} mL',
        ],
        [
          'One litre is 1000 millilitres, so multiply by 1000.',
          '${fmtNum(l)} × 1000 = ${fmtNum(v)}.',
          'It is really $ans.',
        ],
        'Litres to millilitres means multiplying by 1000.',
      ),
    );
  }
  return out;
}

List<MathExercise> _x7cylinderVolume() {
  const t = 'Volume of a cylinder';
  final out = <MathExercise>[];
  const aItems = [(4, 5), (6, 3), (3, 8), (7, 3)];
  for (var i = 0; i < aItems.length; i++) {
    final (r, h) = aItems[i];
    final v = 3.14 * r * r * h;
    out.add(
      _num(
        'x7cv${i + 1}',
        Strand.spatial,
        t,
        'A cylinder has a radius of $r cm and a height of $h cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        v,
        [
          'Volume = pi × radius² × height.',
          '3.14 × $r² × $h = 3.14 × ${r * r} × $h = ${fmtNum(v)}.',
          'The volume is ${fmtNum(v)} cubic centimetres.',
        ],
        'Find the area of the round base, then multiply by the height.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const bItems = [(10, 4), (12, 5), (8, 6), (20, 2)];
  for (var i = 0; i < bItems.length; i++) {
    final (d, h) = bItems[i];
    final r = d ~/ 2;
    final v = 3.14 * r * r * h;
    out.add(
      _num(
        'x7cv${i + 5}',
        Strand.spatial,
        t,
        'A tank is a cylinder with a diameter of $d cm and a height of $h cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        v,
        [
          'The radius is half the diameter: $d ÷ 2 = $r cm.',
          'Volume = pi × radius² × height = 3.14 × $r² × $h = ${fmtNum(v)}.',
          'The volume is ${fmtNum(v)} cubic centimetres.',
        ],
        'Halve the diameter to get the radius first.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const cItems = [(3, 7, 200), (5, 3, 250), (4, 6, 320)];
  for (var i = 0; i < cItems.length; i++) {
    final (r, h, wrong) = cItems[i];
    final v = 3.14 * r * r * h;
    out.add(
      _num(
        'x7cv${i + 9}',
        Strand.spatial,
        t,
        'Sam says a cylinder with radius $r cm and height $h cm has a volume of ${fmtNum(wrong.toDouble())} cubic centimetres, using pi = 3.14. What is the correct volume?',
        v,
        [
          'Volume = pi × radius² × height.',
          '3.14 × $r² × $h = ${fmtNum(v)}.',
          'The correct volume is ${fmtNum(v)} cubic centimetres.',
        ],
        'Square the radius before multiplying.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  const dItems = [(5, 2), (6, 4), (4, 3)];
  for (var i = 0; i < dItems.length; i++) {
    final (r, h) = dItems[i];
    final v = 3.14 * r * r * h * 2;
    out.add(
      _num(
        'x7cv${i + 12}',
        Strand.spatial,
        t,
        'Two identical cylinders each have a radius of $r cm and a height of $h cm. Use pi = 3.14. What is their total volume in cubic centimetres?',
        v,
        [
          'One cylinder: 3.14 × $r² × $h = ${fmtNum(v / 2)}.',
          'Double it for two cylinders: ${fmtNum(v / 2)} × 2.',
          'The total volume is ${fmtNum(v)} cubic centimetres.',
        ],
        'Find one volume, then double it.',
        deltas: const [1, -1, 10, -10, 100],
      ),
    );
  }
  return out;
}
