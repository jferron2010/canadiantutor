// Grade 8 drills and word problems, Ontario Mathematics 2020.
// Number: integers, fractions, percent, rates and ratios,
// exponents, square roots, scientific notation. Algebra: multi
// step equations, inequalities, linear relations, coding. Data:
// mean median mode, probability, scatter plots, circle graphs.
// Spatial Sense: Pythagorean theorem, circles, cylinders and
// prisms, transformations, angle theorems. Financial Literacy:
// simple interest, budgets, unit pricing with tax.
// All answers are computed from the operands in code.
// All user facing text avoids dashes.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade8Drills => [
      ..._intMultDiv(),
      ..._fracOps(),
      ..._percentChange(),
      ..._ratesRatios(),
      ..._exponentsRoots(),
      ..._scientific(),
      ..._multiStepEquations(),
      ..._inequalities8(),
      ..._slopeTwoPoints(),
      ..._equationFromTable(),
      ..._coding8(),
      ..._meanMedianMode(),
      ..._probEvents8(),
      ..._scatter8(),
      ..._circleGraphs(),
      ..._pythag8(),
      ..._circleArea(),
      ..._cylPrism(),
      ..._transformCongruence(),
      ..._angleTheorems(),
      ..._simpleInterest8(),
      ..._unitTax(),
    ];

List<MathExercise> get grade8WordProblems => _wordProblems8();

const Set<String> grade8McTopics = {
  '8|Fraction operations review',
  '8|Probability of independent and dependent events',
  '8|Transformations and congruence',
};

/// Format any number with a proper minus sign and at most two
/// decimal places, for safe use inside sentences.
String _n(num v) => fmtNum(v.toDouble());

/// Integer power, computed by repeated multiplication.
int _ipow(int base, int exp) {
  var result = 1;
  for (var i = 0; i < exp; i++) {
    result *= base;
  }
  return result;
}

/// Exact square root of a perfect square, or 0 when the number
/// is not a perfect square.
int _isqrt(int v) {
  final r = sqrt(v).round();
  return r * r == v ? r : 0;
}

List<MathExercise> _intMultDiv() {
  const pairs = [
    (-6, 4),
    (5, -3),
    (-7, -2),
    (-9, 3),
    (8, -4),
    (-5, -6),
    (12, -2),
    (-4, 7),
    (3, -8),
    (-11, -3),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < pairs.length; i++) {
    final a = pairs[i].$1;
    final b = pairs[i].$2;
    final product = a * b;
    final sameSign = (a < 0) == (b < 0);
    // For the division product / a, the signs match exactly when
    // the answer b is positive.
    final divSameSign = b > 0;
    out.add(drill(
      id: 'g8imd${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Multiplying and dividing integers',
      question: 'What is ${_n(a)} × ${_n(b)}?',
      answerValue: product.toDouble(),
      options: numOptions(
          product.toDouble(), [1, -1, 2, -2, 10], 'g8imd${i + 1}'),
      steps: [
        'Multiply the numbers without their signs: ${a.abs()} × ${b.abs()} = ${product.abs()}.',
        sameSign
            ? 'The signs are the same, so the answer is positive.'
            : 'The signs are different, so the answer is negative.',
        '${_n(a)} × ${_n(b)} = ${_n(product)}.',
      ],
      hint: 'Same signs give a positive answer. Different signs give a negative answer.',
    ));
    out.add(drill(
      id: 'g8imd${pairs.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Multiplying and dividing integers',
      question: 'What is ${_n(product)} ÷ ${_n(a)}?',
      answerValue: b.toDouble(),
      options:
          numOptions(b.toDouble(), [1, -1, 2, -2, 10], 'g8imd${pairs.length + i + 1}'),
      steps: [
        'Divide the numbers without their signs: ${product.abs()} ÷ ${a.abs()} = ${b.abs()}.',
        divSameSign
            ? 'The signs are the same, so the answer is positive.'
            : 'The signs are different, so the answer is negative.',
        '${_n(product)} ÷ ${_n(a)} = ${_n(b)}.',
      ],
      hint: 'Division uses the same sign rule as multiplication.',
    ));
  }
  return out;
}

List<MathExercise> _fracOps() {
  // (top1, bottom1, op, top2, bottom2)
  const items = [
    (1, 2, '+', 1, 3),
    (3, 4, '-', 1, 6),
    (2, 3, 'x', 3, 5),
    (5, 6, '/', 2, 3),
    (7, 8, '-', 1, 4),
    (2, 5, '+', 3, 10),
    (4, 7, 'x', 7, 8),
    (3, 5, '/', 3, 10),
    (5, 4, '+', 1, 2),
    (9, 10, '-', 2, 5),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final n1 = items[i].$1, d1 = items[i].$2, op = items[i].$3;
    final n2 = items[i].$4, d2 = items[i].$5;
    final id = 'g8fro${i + 1}';
    final f1 = fracStr(n1, d1);
    final f2 = fracStr(n2, d2);
    late final int rn, rd;
    late final List<String> steps;
    if (op == '+') {
      final common = d1 * d2;
      rn = n1 * d2 + n2 * d1;
      rd = common;
      steps = [
        'Use a common bottom of $common: $f1 = ${n1 * d2}/$common and $f2 = ${n2 * d1}/$common.',
        'Add the tops: ${n1 * d2} + ${n2 * d1} = $rn, giving $rn/$rd.',
        'Simplify if needed: the answer is ${mixedStr(rn, rd)}.',
      ];
    } else if (op == '-') {
      final common = d1 * d2;
      rn = n1 * d2 - n2 * d1;
      rd = common;
      steps = [
        'Use a common bottom of $common: $f1 = ${n1 * d2}/$common and $f2 = ${n2 * d1}/$common.',
        'Subtract the tops: ${n1 * d2} $minus ${n2 * d1} = $rn, giving $rn/$rd.',
        'Simplify if needed: the answer is ${mixedStr(rn, rd)}.',
      ];
    } else if (op == 'x') {
      rn = n1 * n2;
      rd = d1 * d2;
      steps = [
        'Multiply the tops: $n1 × $n2 = $rn.',
        'Multiply the bottoms: $d1 × $d2 = $rd.',
        'Simplify: the answer is ${mixedStr(rn, rd)}.',
      ];
    } else {
      rn = n1 * d2;
      rd = d1 * n2;
      steps = [
        'Flip the second fraction and multiply: $f1 × ${fracStr(d2, n2)}.',
        'Multiply the tops: $n1 × $d2 = $rn. Multiply the bottoms: $d1 × $n2 = $rd.',
        'Simplify: the answer is ${mixedStr(rn, rd)}.',
      ];
    }
    final answer = mixedStr(rn, rd);
    final distractors = <String>[
      fracStr(rn + rd, rd),
      fracStr(rn, rd + rn),
      mixedStr(rn + 1, rd + 1),
    ];
    out.add(drill(
      id: id,
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Fraction operations review',
      question:
          'What is $f1 ${op == 'x' ? '×' : op == '/' ? '÷' : op == '+' ? '+' : minus} $f2?',
      answerValue: rn / rd,
      answerText: answer,
      options: strOptions(answer, distractors, id),
      steps: steps,
      hint: op == 'x' || op == '/'
          ? 'For multiplying and dividing, work with the tops and bottoms directly.'
          : 'Adding and subtracting need a common bottom first.',
    ));
  }
  return out;
}

List<MathExercise> _percentChange() {
  // (old, new) pairs with clean percent changes.
  const changes = [
    (80, 100),
    (50, 40),
    (200, 230),
    (120, 90),
    (250, 200),
    (90, 99),
    (75, 60),
    (30, 45),
    (400, 380),
    (160, 200),
  ];
  // (percent, amount) pairs for percent of a number.
  const parts = [
    (15, 240),
    (35, 80),
    (12, 150),
    (60, 45),
    (8, 250),
    (45, 120),
    (90, 70),
    (22, 300),
    (5, 640),
    (75, 96),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < changes.length; i++) {
    final oldV = changes[i].$1;
    final newV = changes[i].$2;
    final diff = newV - oldV;
    final pct = diff / oldV * 100;
    out.add(drill(
      id: 'g8pct${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Percent and percent change',
      question:
          'A price changes from \$$oldV to \$$newV. What is the percent change?',
      answerValue: pct,
      answerText: '${_n(pct)}%',
      options: numOptions(pct, [5, -5, 10, -10, 1], 'g8pct${i + 1}')
          .map((o) => '$o%')
          .toList(),
      steps: [
        'Find the change: $newV $minus $oldV = ${_n(diff)}.',
        'Divide the change by the starting amount: ${_n(diff)} ÷ $oldV = ${_n(diff / oldV)}.',
        'Multiply by 100: the percent change is ${_n(pct)}%.',
      ],
      hint: 'Percent change is always compared to the starting amount.',
    ));
  }
  for (var i = 0; i < parts.length; i++) {
    final pct = parts[i].$1;
    final amount = parts[i].$2;
    final result = pct * amount / 100;
    out.add(drill(
      id: 'g8pct${changes.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Percent and percent change',
      question: 'What is $pct% of $amount?',
      answerValue: result,
      options: numOptions(
          result, [1, -1, 5, -5, 10], 'g8pct${changes.length + i + 1}'),
      steps: [
        'Write the percent as a decimal: $pct% = ${_n(pct / 100)}.',
        'Multiply: ${_n(pct / 100)} × $amount = ${_n(result)}.',
        '$pct% of $amount is ${_n(result)}.',
      ],
      hint: 'Change the percent to a decimal, then multiply.',
    ));
  }
  return out;
}

List<MathExercise> _ratesRatios() {
  // (total cost, quantity) for unit prices in dollars.
  const unitPrices = [
    (24, 6),
    (15, 5),
    (42, 7),
    (27, 9),
    (56, 8),
    (33, 3),
  ];
  // (distance km, time h) for speeds.
  const speeds = [
    (240, 3),
    (150, 2),
    (320, 4),
    (95, 1),
    (210, 3),
    (450, 5),
  ];
  // Proportions a/b = x/c with clean answers: (a, b, c).
  const props = [
    (3, 4, 20),
    (2, 5, 35),
    (5, 6, 24),
    (7, 10, 50),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < unitPrices.length; i++) {
    final total = unitPrices[i].$1;
    final qty = unitPrices[i].$2;
    final unit = total / qty;
    out.add(drill(
      id: 'g8rat${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Rates ratios and proportions',
      question:
          '$qty notebooks cost \$$total. What is the cost of one notebook, in dollars?',
      answerValue: unit.toDouble(),
      answerText: '\$${_n(unit)}',
      options: numOptions(unit.toDouble(), [1, -1, 2, -2, 5], 'g8rat${i + 1}')
          .map((o) => '\$$o')
          .toList(),
      steps: [
        'Divide the total cost by the number of notebooks: $total ÷ $qty = ${_n(unit)}.',
        'One notebook costs \$${_n(unit)}.',
      ],
      hint: 'A unit rate has 1 in the second amount. Divide to get there.',
    ));
  }
  for (var i = 0; i < speeds.length; i++) {
    final dist = speeds[i].$1;
    final time = speeds[i].$2;
    final speed = dist / time;
    out.add(drill(
      id: 'g8rat${unitPrices.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Rates ratios and proportions',
      question:
          'A bus travels $dist km in $time hours at a steady speed. What is its speed in km/h?',
      answerValue: speed.toDouble(),
      options: numOptions(speed.toDouble(), [5, -5, 10, -10, 1],
          'g8rat${unitPrices.length + i + 1}'),
      steps: [
        'Speed is distance divided by time: $dist ÷ $time = ${_n(speed)}.',
        'The speed is ${_n(speed)} km/h.',
      ],
      hint: 'Divide the distance by the time.',
    ));
  }
  for (var i = 0; i < props.length; i++) {
    final a = props[i].$1;
    final b = props[i].$2;
    final c = props[i].$3;
    final x = a * c / b;
    out.add(drill(
      id: 'g8rat${unitPrices.length + speeds.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Rates ratios and proportions',
      question:
          'Solve the proportion: $a/$b = x/$c. What is x?',
      answerValue: x,
      options: numOptions(x, [1, -1, 2, -2, 5],
          'g8rat${unitPrices.length + speeds.length + i + 1}'),
      steps: [
        'Cross multiply: $b × x = $a × $c = ${a * c}.',
        'Divide both sides by $b: x = ${a * c} ÷ $b = ${_n(x)}.',
        'x = ${_n(x)}.',
      ],
      hint: 'Cross multiply, then divide.',
    ));
  }
  return out;
}

List<MathExercise> _exponentsRoots() {
  final out = <MathExercise>[];
  const squares = [7, 9, 11, 12, 15];
  for (var i = 0; i < squares.length; i++) {
    final b = squares[i];
    out.add(drill(
      id: 'g8exp${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Exponents and square roots',
      question: 'What is $b squared?',
      answerValue: (b * b).toDouble(),
      options: numOptions(
          (b * b).toDouble(), [1, -1, 10, -10, 2], 'g8exp${i + 1}'),
      steps: [
        'Squared means multiply the number by itself.',
        '$b × $b = ${b * b}.',
      ],
      hint: 'Squared means times itself once.',
    ));
  }
  const cubes = [3, 4, 5, 6];
  for (var i = 0; i < cubes.length; i++) {
    final b = cubes[i];
    out.add(drill(
      id: 'g8exp${squares.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Exponents and square roots',
      question: 'What is $b cubed?',
      answerValue: (b * b * b).toDouble(),
      options: numOptions((b * b * b).toDouble(), [1, -1, 10, -10, 5],
          'g8exp${squares.length + i + 1}'),
      steps: [
        'Cubed means multiply the number by itself three times.',
        '$b × $b = ${b * b}, and ${b * b} × $b = ${b * b * b}.',
      ],
      hint: 'Cubed means three copies multiplied together.',
    ));
  }
  const roots = [49, 81, 144, 196, 225, 256, 361, 400];
  for (var i = 0; i < roots.length; i++) {
    final v = roots[i];
    final r = _isqrt(v);
    out.add(drill(
      id: 'g8exp${squares.length + cubes.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Exponents and square roots',
      question: 'What is the square root of $v?',
      answerValue: r.toDouble(),
      options: numOptions(r.toDouble(), [1, -1, 2, -2, 10],
          'g8exp${squares.length + cubes.length + i + 1}'),
      steps: [
        'Find the number that multiplies by itself to give $v.',
        '$r × $r = $v, so the square root of $v is $r.',
      ],
      hint: 'Ask which number times itself gives this number.',
    ));
  }
  return out;
}

List<MathExercise> _scientific() {
  // (coefficient, power of ten) written in scientific notation.
  const items = [
    (4.5, 3),
    (2.3, 4),
    (7.0, 2),
    (3.6, 5),
    (9.1, 3),
    (5.25, 2),
    (1.8, 6),
    (6.4, 4),
  ];
  // (standard number, coefficient, power) for the reverse direction.
  const reverse = [
    (56000, 5.6, 4),
    (7200, 7.2, 3),
    (930000, 9.3, 5),
    (40500, 4.05, 4),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final coeff = items[i].$1;
    final power = items[i].$2;
    final standard = coeff * _ipow(10, power);
    out.add(drill(
      id: 'g8sci${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Scientific notation',
      question:
          'What is ${_n(coeff)} × 10^$power written as a standard number?',
      answerValue: standard,
      options:
          numOptions(standard, [100, -100, 1000, -1000, 10], 'g8sci${i + 1}'),
      steps: [
        '10^$power is ${_n(_ipow(10, power))}, a 1 followed by $power zeros.',
        'Multiply: ${_n(coeff)} × ${_n(_ipow(10, power))} = ${_n(standard)}.',
        'The standard number is ${_n(standard)}.',
      ],
      hint: 'The power tells how many places the decimal point moves.',
    ));
  }
  for (var i = 0; i < reverse.length; i++) {
    final standard = reverse[i].$1;
    final coeff = reverse[i].$2;
    final power = reverse[i].$3;
    out.add(drill(
      id: 'g8sci${items.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.number,
      topic: 'Scientific notation',
      question:
          'When $standard is written in scientific notation, what is the coefficient?',
      answerValue: coeff,
      options: numOptions(
          coeff, [1, -1, 10, -10, 0.5], 'g8sci${items.length + i + 1}'),
      steps: [
        'Move the decimal point in $standard until the number is between 1 and 10.',
        'It moves $power places, giving ${_n(coeff)}.',
        'The coefficient is ${_n(coeff)}.',
      ],
      hint: 'The coefficient is the part between 1 and 10.',
    ));
  }
  return out;
}

List<MathExercise> _multiStepEquations() {
  // (a, x, b) for a x + b = c, with c computed.
  const items = [
    (3, 5, 4),
    (4, -2, 7),
    (2, 9, -5),
    (5, 3, -8),
    (6, -4, 2),
    (7, 6, -3),
    (3, -7, -6),
    (8, 2, 9),
    (9, -1, -4),
    (4, 8, -11),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final a = items[i].$1;
    final x = items[i].$2;
    final b = items[i].$3;
    final c = a * x + b;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final undoText = b >= 0
        ? 'Subtract $b from both sides'
        : 'Add ${b.abs()} to both sides';
    out.add(drill(
      id: 'g8eq${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Solving multi step equations',
      question: 'Solve for x: ${a}x $bText = ${_n(c)}.',
      answerValue: x.toDouble(),
      options: numOptions(x.toDouble(), [1, -1, 2, -2, 3], 'g8eq${i + 1}'),
      steps: [
        '$undoText: ${a}x = ${_n(c - b)}.',
        'Divide both sides by $a: x = ${_n(c - b)} ÷ $a.',
        'x = ${_n(x)}.',
      ],
      hint: 'Undo the adding or subtracting first, then undo the multiplying.',
    ));
  }
  return out;
}

List<MathExercise> _inequalities8() {
  // (a, b, op, boundary) for a x + b (op) c, c computed from the
  // boundary value.
  const items = [
    (2, 3, '<', 6),
    (3, -4, '>', 4),
    (5, 2, '<', 3),
    (4, -3, '>', 5),
    (1, 5, '<', 12),
    (6, -2, '>', 2),
    (2, 7, '<', 4),
    (3, 1, '>', 6),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final a = items[i].$1;
    final b = items[i].$2;
    final op = items[i].$3;
    final boundary = items[i].$4;
    final c = a * boundary + b;
    final sample = op == '<' ? boundary - 1 : boundary + 1;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final checkValue = a * sample + b;
    out.add(drill(
      id: 'g8inq${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Solving simple inequalities',
      question:
          'Which number makes ${a == 1 ? '' : a}x $bText $op ${_n(c)} true?',
      answerValue: sample.toDouble(),
      options:
          numOptions(sample.toDouble(), [1, -1, 2, -2, 3], 'g8inq${i + 1}'),
      steps: [
        'Solve it like an equation: x $op $boundary is the boundary form.',
        'Test x = ${_n(sample)}: $a × ${_n(sample)} $bText = ${_n(checkValue)}, and ${_n(checkValue)} is ${op == '<' ? 'less than' : 'greater than'} ${_n(c)}.',
        'A number that makes it true is ${_n(sample)}.',
      ],
      hint: 'Find the boundary first, then pick a number on the correct side.',
    ));
  }
  // Boundary questions with one exact whole number answer.
  const bounds = [
    (1, 4, '<', 13),
    (2, 3, '<', 21),
    (1, -2, '>', 7),
    (3, -1, '>', 20),
  ];
  for (var i = 0; i < bounds.length; i++) {
    final a = bounds[i].$1;
    final b = bounds[i].$2;
    final op = bounds[i].$3;
    final c = bounds[i].$4;
    final boundary = (c - b) ~/ a;
    final answer = op == '<' ? boundary - 1 : boundary + 1;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final wording = op == '<' ? 'greatest' : 'smallest';
    out.add(drill(
      id: 'g8inq${items.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Solving simple inequalities',
      question:
          'What is the $wording whole number that makes ${a == 1 ? '' : a}x $bText $op ${_n(c)} true?',
      answerValue: answer.toDouble(),
      options: numOptions(
          answer.toDouble(), [1, -1, 2, -2, 3], 'g8inq${items.length + i + 1}'),
      steps: [
        'Solve the matching equation: ${a == 1 ? '' : a}x $bText = ${_n(c)} gives x = $boundary.',
        'x = $boundary itself does not work, because the statement is strict.',
        'The $wording whole number that works is ${_n(answer)}.',
      ],
      hint: 'The boundary number itself never works for a strict inequality.',
    ));
  }
  return out;
}

/// A subtraction written out, with brackets around a negative
/// second number: 5 minus 3, or 5 minus (negative 3) in symbols.
String _subOf(num a, num b) => b < 0
    ? '${_n(a)} $minus (${_n(b)})'
    : '${_n(a)} $minus ${_n(b)}';

List<MathExercise> _slopeTwoPoints() {
  // (x1, y1, x2, y2) with clean slopes.
  const items = [
    (2, 3, 6, 11),
    (1, 5, 4, 14),
    (0, 2, 5, 12),
    (3, 10, 7, 2),
    (2, -1, 6, 7),
    (-2, 4, 2, -4),
    (1, 1, 3, 6),
    (0, 0, 4, 6),
    (5, 8, 5 - 4, 8 - 12),
    (-3, -2, 1, 6),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final x1 = items[i].$1, y1 = items[i].$2;
    final x2 = items[i].$3, y2 = items[i].$4;
    final dy = y2 - y1;
    final dx = x2 - x1;
    final slope = dy / dx;
    out.add(drill(
      id: 'g8slp${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Slope from two points',
      question:
          'What is the slope of the line through (${_n(x1)}, ${_n(y1)}) and (${_n(x2)}, ${_n(y2)})?',
      answerValue: slope,
      options: numOptions(slope, [1, -1, 0.5, -0.5, 2], 'g8slp${i + 1}'),
      steps: [
        'Change in y: ${_subOf(y2, y1)} = ${_n(dy)}.',
        'Change in x: ${_subOf(x2, x1)} = ${_n(dx)}.',
        'Slope is change in y over change in x: ${_n(dy)} ÷ ${_n(dx)} = ${_n(slope)}.',
      ],
      hint: 'Slope is rise over run: change in y divided by change in x.',
    ));
  }
  return out;
}

List<MathExercise> _equationFromTable() {
  // (m, b, x to ask) for y = m x + b, table shows x = 0, 1, 2, 3.
  const items = [
    (3, 5, 10),
    (2, 7, 9),
    (4, 1, 8),
    (5, 3, 7),
    (3, 12, 11),
    (6, 2, 6),
    (2, 20, 12),
    (4, 9, 10),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final m = items[i].$1;
    final b = items[i].$2;
    final ask = items[i].$3;
    final ys = [for (var x = 0; x <= 3; x++) m * x + b];
    final answer = m * ask + b;
    out.add(drill(
      id: 'g8tab${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Equation from a table',
      question:
          'A table shows x: 0, 1, 2, 3 and y: ${ys.join(', ')}. The pattern is linear. What is y when x = $ask?',
      answerValue: answer.toDouble(),
      options:
          numOptions(answer.toDouble(), [1, -1, 3, -3, 10], 'g8tab${i + 1}'),
      steps: [
        'Each time x grows by 1, y grows by ${ys[1] - ys[0]}, so the equation starts y = ${m}x.',
        'When x = 0, y = $b, so the full equation is y = ${m}x + $b.',
        'Put x = $ask in: y = $m × $ask + $b = $answer.',
      ],
      hint: 'Look at how much y grows each step, and the value at x = 0.',
    ));
  }
  return out;
}

List<MathExercise> _coding8() {
  final out = <MathExercise>[];
  // Add a fixed amount each loop: (start, add, loops).
  const addLoops = [
    (3, 4, 6),
    (5, 3, 8),
    (10, 5, 7),
    (2, 6, 9),
  ];
  for (var i = 0; i < addLoops.length; i++) {
    final start = addLoops[i].$1;
    final add = addLoops[i].$2;
    final loops = addLoops[i].$3;
    final answer = start + add * loops;
    out.add(drill(
      id: 'g8cod${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Coding and patterns',
      question:
          'A program starts a counter at $start. Each loop adds $add. What is the counter after $loops loops?',
      answerValue: answer.toDouble(),
      options:
          numOptions(answer.toDouble(), [1, -1, 4, -4, 10], 'g8cod${i + 1}'),
      steps: [
        'The loops add $add × $loops = ${add * loops} in total.',
        'Add that to the start: $start + ${add * loops} = $answer.',
        'The counter is $answer.',
      ],
      hint: 'Multiply the amount per loop by the number of loops.',
    ));
  }
  // Multiply by a fixed amount each loop: (start, factor, loops).
  const multLoops = [
    (2, 2, 5),
    (3, 3, 3),
    (5, 2, 4),
    (1, 4, 3),
  ];
  for (var i = 0; i < multLoops.length; i++) {
    final start = multLoops[i].$1;
    final factor = multLoops[i].$2;
    final loops = multLoops[i].$3;
    final answer = start * _ipow(factor, loops);
    out.add(drill(
      id: 'g8cod${addLoops.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Coding and patterns',
      question:
          'A program starts a value at $start. Each loop multiplies it by $factor. What is the value after $loops loops?',
      answerValue: answer.toDouble(),
      options: numOptions(answer.toDouble(), [2, -2, 10, -10, 20],
          'g8cod${addLoops.length + i + 1}'),
      steps: [
        'After $loops loops the value has been multiplied by $factor a total of $loops times: that factor is ${_ipow(factor, loops)}.',
        '$start × ${_ipow(factor, loops)} = $answer.',
        'The value is $answer.',
      ],
      hint: 'Multiplying in a loop builds a power.',
    ));
  }
  // Term of an arithmetic pattern: (first term, difference, term number).
  const terms = [
    (7, 5, 10),
    (4, 3, 12),
    (20, 6, 8),
    (9, 4, 15),
  ];
  for (var i = 0; i < terms.length; i++) {
    final first = terms[i].$1;
    final diff = terms[i].$2;
    final termNo = terms[i].$3;
    final answer = first + diff * (termNo - 1);
    out.add(drill(
      id: 'g8cod${addLoops.length + multLoops.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.algebra,
      topic: 'Coding and patterns',
      question:
          'A number pattern starts at $first and adds $diff each term. What is the ${ordinal(termNo)} term?',
      answerValue: answer.toDouble(),
      options: numOptions(answer.toDouble(), [1, -1, 5, -5, 10],
          'g8cod${addLoops.length + multLoops.length + i + 1}'),
      steps: [
        'From the 1st term to the ${ordinal(termNo)} term there are ${termNo - 1} jumps of $diff: ${termNo - 1} × $diff = ${diff * (termNo - 1)}.',
        'Add that to the first term: $first + ${diff * (termNo - 1)} = $answer.',
        'The ${ordinal(termNo)} term is $answer.',
      ],
      hint: 'Count the jumps between the first term and the term you want.',
    ));
  }
  return out;
}

List<MathExercise> _meanMedianMode() {
  const sets = [
    [4, 8, 6, 10, 12],
    [5, 5, 9, 11, 15],
    [12, 14, 16, 18, 20, 12],
    [3, 7, 7, 9, 14],
    [20, 25, 30, 35, 40, 30],
    [6, 9, 12, 15, 18, 24],
    [8, 8, 10, 12, 12, 12, 15],
    [15, 18, 21, 24, 27],
    [2, 4, 6, 8, 10, 12, 14],
    [9, 13, 13, 17, 23],
  ];
  const asks = [
    'mean',
    'median',
    'mode',
    'range',
    'mean',
    'median',
    'mode',
    'mean',
    'range',
    'median',
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < sets.length; i++) {
    final data = sets[i];
    final sorted = [...data]..sort();
    final sum = data.fold<int>(0, (s, v) => s + v);
    final ask = asks[i];
    late final double answer;
    late final List<String> steps;
    if (ask == 'mean') {
      answer = sum / data.length;
      steps = [
        'Add the values: ${data.join(' + ')} = $sum.',
        'Divide by how many values there are: $sum ÷ ${data.length} = ${_n(answer)}.',
        'The mean is ${_n(answer)}.',
      ];
    } else if (ask == 'median') {
      answer = sorted.length.isOdd
          ? sorted[sorted.length ~/ 2].toDouble()
          : (sorted[sorted.length ~/ 2 - 1] + sorted[sorted.length ~/ 2]) / 2;
      steps = [
        'Put the values in order: ${sorted.join(', ')}.',
        sorted.length.isOdd
            ? 'The middle value is ${_n(answer)}.'
            : 'The middle two values are ${sorted[sorted.length ~/ 2 - 1]} and ${sorted[sorted.length ~/ 2]}, and their mean is ${_n(answer)}.',
        'The median is ${_n(answer)}.',
      ];
    } else if (ask == 'mode') {
      final counts = <int, int>{};
      for (final v in data) {
        counts[v] = (counts[v] ?? 0) + 1;
      }
      var mode = data.first;
      var best = 0;
      counts.forEach((v, c) {
        if (c > best) {
          best = c;
          mode = v;
        }
      });
      answer = mode.toDouble();
      steps = [
        'Count how often each value appears.',
        'The value $mode appears $best times, more than any other.',
        'The mode is ${_n(answer)}.',
      ];
    } else {
      answer = (sorted.last - sorted.first).toDouble();
      steps = [
        'The greatest value is ${sorted.last} and the least is ${sorted.first}.',
        'Subtract: ${sorted.last} $minus ${sorted.first} = ${_n(answer)}.',
        'The range is ${_n(answer)}.',
      ];
    }
    out.add(drill(
      id: 'g8mmm${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.data,
      topic: 'Mean median and mode',
      question: 'Data set: ${data.join(', ')}. What is the $ask?',
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'g8mmm${i + 1}'),
      steps: steps,
      hint: ask == 'mean'
          ? 'Add all the values, then divide by how many there are.'
          : ask == 'median'
              ? 'Order the values first, then find the middle.'
              : ask == 'mode'
                  ? 'The mode is the value that appears most often.'
                  : 'Range is greatest minus least.',
    ));
  }
  return out;
}

List<MathExercise> _probEvents8() {
  final out = <MathExercise>[];
  // Independent events with replacement: (red, total) marble draws.
  const bags = [
    (3, 8),
    (2, 5),
    (4, 10),
    (5, 12),
    (1, 4),
  ];
  for (var i = 0; i < bags.length; i++) {
    final red = bags[i].$1;
    final total = bags[i].$2;
    final rn = red * red;
    final rd = total * total;
    final answer = fracStr(rn, rd);
    final id = 'g8prb${i + 1}';
    out.add(drill(
      id: id,
      grade: GradeLevel.eight,
      strand: Strand.data,
      topic: 'Probability of independent and dependent events',
      question:
          'A bag has $total marbles and $red are red. You draw a marble, put it back, then draw again. What is the probability both draws are red?',
      answerValue: rn / rd,
      answerText: answer,
      options: strOptions(
        answer,
        [fracStr(red, total), fracStr(rn + 1, rd), fracStr(red * 2, total)],
        id,
      ),
      steps: [
        'One draw: the probability of red is ${fracStr(red, total)}.',
        'The draws are independent, so multiply: ${fracStr(red, total)} × ${fracStr(red, total)} = ${fracStr(rn, rd)}.',
        'The probability is $answer.',
      ],
      hint: 'Putting the marble back makes the draws independent. Multiply.',
    ));
  }
  // Dependent events without replacement: (red, blue, total).
  const bags2 = [
    (4, 3, 10),
    (5, 2, 9),
    (3, 3, 8),
    (6, 4, 12),
    (2, 5, 10),
  ];
  for (var i = 0; i < bags2.length; i++) {
    final red = bags2[i].$1;
    final blue = bags2[i].$2;
    final total = bags2[i].$3;
    final rn = red * blue;
    final rd = total * (total - 1);
    final answer = fracStr(rn, rd);
    final id = 'g8prb${bags.length + i + 1}';
    out.add(drill(
      id: id,
      grade: GradeLevel.eight,
      strand: Strand.data,
      topic: 'Probability of independent and dependent events',
      question:
          'A bag has $total marbles: $red red and $blue blue, and the rest are green. You draw a marble and keep it, then draw again. What is the probability the first is red and the second is blue?',
      answerValue: rn / rd,
      answerText: answer,
      options: strOptions(
        answer,
        [
          fracStr(red * blue, total * total),
          fracStr(rn + 1, rd),
          fracStr(red, total)
        ],
        id,
      ),
      steps: [
        'First draw: the probability of red is ${fracStr(red, total)}.',
        'One marble is gone, so ${total - 1} remain. The probability of blue now is ${fracStr(blue, total - 1)}.',
        'Multiply: ${fracStr(red, total)} × ${fracStr(blue, total - 1)} = $answer.',
      ],
      hint: 'Keeping the marble changes the total for the second draw.',
    ));
  }
  // Two dice and two coins, computed from unit fractions.
  final idA = 'g8prb${bags.length + bags2.length + 1}';
  out.add(drill(
    id: idA,
    grade: GradeLevel.eight,
    strand: Strand.data,
    topic: 'Probability of independent and dependent events',
    question:
        'You roll a standard die twice. What is the probability of rolling a 6 both times?',
    answerValue: 1 / 36,
    answerText: fracStr(1, 36),
    options: strOptions(fracStr(1, 36), ['1/6', '1/12', '2/6'], idA),
    steps: [
      'One roll: the probability of a 6 is ${fracStr(1, 6)}.',
      'The rolls are independent, so multiply: ${fracStr(1, 6)} × ${fracStr(1, 6)} = ${fracStr(1, 36)}.',
      'The probability is ${fracStr(1, 36)}.',
    ],
    hint: 'The two rolls do not affect each other. Multiply.',
  ));
  final idB = 'g8prb${bags.length + bags2.length + 2}';
  out.add(drill(
    id: idB,
    grade: GradeLevel.eight,
    strand: Strand.data,
    topic: 'Probability of independent and dependent events',
    question:
        'You flip a fair coin three times. What is the probability of heads all three times?',
    answerValue: 1 / 8,
    answerText: fracStr(1, 8),
    options: strOptions(fracStr(1, 8), ['1/2', '3/8', '1/4'], idB),
    steps: [
      'One flip: the probability of heads is ${fracStr(1, 2)}.',
      'Multiply for three flips: ${fracStr(1, 2)} × ${fracStr(1, 2)} × ${fracStr(1, 2)} = ${fracStr(1, 8)}.',
      'The probability is ${fracStr(1, 8)}.',
    ],
    hint: 'Multiply the probability for one flip by itself three times.',
  ));
  return out;
}

List<MathExercise> _scatter8() {
  // Study time in hours and test score out of 100.
  const data = [
    (1, 55),
    (2, 60),
    (3, 68),
    (4, 71),
    (5, 80),
    (6, 84),
    (2, 59),
    (5, 77),
  ];
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'g8sct$counter',
      grade: GradeLevel.eight,
      strand: Strand.data,
      topic: 'Reading scatter plots',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 5, -5, 10], 'g8sct$counter'),
      steps: steps,
      hint: hint,
    );
  }

  final dataText =
      data.map((p) => '(${p.$1}, ${p.$2})').join(', ');
  final over3 = data.where((p) => p.$1 > 3).length;
  out.add(make(
    'A scatter plot shows study time in hours and test score for 8 students: $dataText. How many students studied more than 3 hours?',
    over3.toDouble(),
    [
      'Look at the first number in each pair, the study time.',
      'The times over 3 hours belong to ${data.where((p) => p.$1 > 3).map((p) => 'the student with ${p.$2}').join(', ')}.',
      'That is $over3 students.',
    ],
    'The first number in each pair is the study time.',
  ));
  final fiveHour = data.firstWhere((p) => p.$1 == 5 && p.$2 == 80);
  out.add(make(
    'Using the same scatter plot data: $dataText. One student studied 5 hours and scored the higher of the two 5 hour scores. What was that score?',
    fiveHour.$2.toDouble(),
    [
      'Find the pairs that start with 5: (5, 80) and (5, 77).',
      'The higher score is ${fiveHour.$2}.',
      'The score was ${fiveHour.$2}.',
    ],
    'Find all pairs with 5 as the first number.',
  ));
  final scores = data.map((p) => p.$2).toList()..sort();
  out.add(make(
    'Using the same scatter plot data: $dataText. What is the difference between the highest and lowest test scores?',
    (scores.last - scores.first).toDouble(),
    [
      'The highest score is ${scores.last} and the lowest is ${scores.first}.',
      'Subtract: ${scores.last} $minus ${scores.first} = ${scores.last - scores.first}.',
      'The difference is ${scores.last - scores.first}.',
    ],
    'Find the biggest and smallest second numbers.',
  ));
  final atMost2 = data.where((p) => p.$1 <= 2).length;
  out.add(make(
    'Using the same scatter plot data: $dataText. How many students studied 2 hours or less?',
    atMost2.toDouble(),
    [
      'Count the pairs whose first number is 1 or 2.',
      'Those pairs are ${data.where((p) => p.$1 <= 2).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
      'That is $atMost2 students.',
    ],
    'Count pairs with a first number of 1 or 2.',
  ));
  final scored80 = data.where((p) => p.$2 >= 80).length;
  out.add(make(
    'Using the same scatter plot data: $dataText. How many students scored 80 or more?',
    scored80.toDouble(),
    [
      'Count the pairs whose second number is 80 or more.',
      'Those pairs are ${data.where((p) => p.$2 >= 80).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
      'That is $scored80 students.',
    ],
    'The second number in each pair is the score.',
  ));
  final totalHours = data.fold<int>(0, (s, p) => s + p.$1);
  out.add(make(
    'Using the same scatter plot data: $dataText. What is the total study time of all 8 students, in hours?',
    totalHours.toDouble(),
    [
      'Add the first numbers: ${data.map((p) => '${p.$1}').join(' + ')} = $totalHours.',
      'The total study time is $totalHours hours.',
    ],
    'Add up all the first numbers.',
  ));
  final meanScore = data.fold<int>(0, (s, p) => s + p.$2) / data.length;
  out.add(make(
    'Using the same scatter plot data: $dataText. What is the mean test score?',
    meanScore,
    [
      'Add the scores: ${data.map((p) => '${p.$2}').join(' + ')} = ${data.fold<int>(0, (s, p) => s + p.$2)}.',
      'Divide by 8 students: ${data.fold<int>(0, (s, p) => s + p.$2)} ÷ 8 = ${_n(meanScore)}.',
      'The mean score is ${_n(meanScore)}.',
    ],
    'Add the second numbers, then divide by 8.',
  ));
  final threeHour = data.firstWhere((p) => p.$1 == 3);
  out.add(make(
    'Using the same scatter plot data: $dataText. What score did the student who studied 3 hours get?',
    threeHour.$2.toDouble(),
    [
      'Find the pair that starts with 3: (${threeHour.$1}, ${threeHour.$2}).',
      'The score is ${threeHour.$2}.',
    ],
    'Match the first number 3 to its pair.',
  ));
  return out;
}

List<MathExercise> _circleGraphs() {
  // (total, percent) for how many in a sector.
  const sectors = [
    (200, 35),
    (400, 15),
    (150, 40),
    (240, 25),
    (500, 12),
    (120, 45),
  ];
  // Percents converted to sector angles.
  const anglePcts = [25, 10, 40, 30, 45, 20];
  final out = <MathExercise>[];
  for (var i = 0; i < sectors.length; i++) {
    final total = sectors[i].$1;
    final pct = sectors[i].$2;
    final answer = total * pct / 100;
    out.add(drill(
      id: 'g8cir${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.data,
      topic: 'Circle graphs',
      question:
          'A circle graph shows the favourite sports of $total students. Soccer takes $pct% of the graph. How many students chose soccer?',
      answerValue: answer,
      options: numOptions(answer, [5, -5, 10, -10, 1], 'g8cir${i + 1}'),
      steps: [
        'Find $pct% of $total: ${_n(pct / 100)} × $total = ${_n(answer)}.',
        '${_n(answer)} students chose soccer.',
      ],
      hint: 'Multiply the total by the percent as a decimal.',
    ));
  }
  for (var i = 0; i < anglePcts.length; i++) {
    final pct = anglePcts[i];
    final angle = pct * 360 / 100;
    out.add(drill(
      id: 'g8cir${sectors.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.data,
      topic: 'Circle graphs',
      question:
          'A sector of a circle graph takes $pct% of the circle. What is the angle of the sector, in degrees?',
      answerValue: angle,
      options: numOptions(
          angle, [5, -5, 10, -10, 15], 'g8cir${sectors.length + i + 1}'),
      steps: [
        'A full circle is 360 degrees.',
        'Find $pct% of 360: ${_n(pct / 100)} × 360 = ${_n(angle)}.',
        'The angle is ${_n(angle)} degrees.',
      ],
      hint: 'Take the percent of 360 degrees.',
    ));
  }
  return out;
}

List<MathExercise> _pythag8() {
  // (a, b, c) Pythagorean triples.
  const triples = [
    (3, 4, 5),
    (6, 8, 10),
    (5, 12, 13),
    (9, 12, 15),
    (8, 15, 17),
    (7, 24, 25),
    (12, 16, 20),
    (20, 21, 29),
    (10, 24, 26),
    (15, 20, 25),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < triples.length; i++) {
    final a = triples[i].$1;
    final b = triples[i].$2;
    final c = triples[i].$3;
    final id = 'g8pyt${i + 1}';
    if (i.isEven) {
      out.add(drill(
        id: id,
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A right triangle has legs $a cm and $b cm. What is the length of the hypotenuse, in cm?',
        answerValue: c.toDouble(),
        options: numOptions(c.toDouble(), [1, -1, 2, -2, 5], id),
        steps: [
          'Square the legs: $a squared is ${a * a} and $b squared is ${b * b}.',
          'Add them: ${a * a} + ${b * b} = ${c * c}.',
          'Take the square root: the hypotenuse is $c cm.',
        ],
        hint: 'Square both legs, add, then take the square root.',
      ));
    } else {
      out.add(drill(
        id: id,
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A right triangle has a hypotenuse of $c cm and one leg of $a cm. What is the length of the other leg, in cm?',
        answerValue: b.toDouble(),
        options: numOptions(b.toDouble(), [1, -1, 2, -2, 5], id),
        steps: [
          'Square the hypotenuse and the known leg: $c squared is ${c * c} and $a squared is ${a * a}.',
          'Subtract: ${c * c} $minus ${a * a} = ${b * b}.',
          'Take the square root: the other leg is $b cm.',
        ],
        hint: 'For a missing leg, subtract the squares instead of adding.',
      ));
    }
  }
  return out;
}

List<MathExercise> _circleArea() {
  const radii = [3, 5, 7, 10, 2, 6, 4, 9];
  const diameters = [14, 20, 8, 12];
  final out = <MathExercise>[];
  for (var i = 0; i < radii.length; i++) {
    final r = radii[i];
    final area = 3.14 * r * r;
    out.add(drill(
      id: 'g8car${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.spatial,
      topic: 'Area of circles',
      question:
          'A circle has radius $r cm. Using 3.14 for pi, what is its area, in square cm?',
      answerValue: area,
      options: numOptions(area, [5, -5, 10, -10, 1], 'g8car${i + 1}'),
      steps: [
        'Area is pi times the radius squared.',
        'The radius squared is $r × $r = ${r * r}.',
        'Multiply by 3.14: 3.14 × ${r * r} = ${_n(area)}.',
        'The area is ${_n(area)} square cm.',
      ],
      hint: 'Square the radius first, then multiply by 3.14.',
    ));
  }
  for (var i = 0; i < diameters.length; i++) {
    final d = diameters[i];
    final r = d ~/ 2;
    final area = 3.14 * r * r;
    out.add(drill(
      id: 'g8car${radii.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.spatial,
      topic: 'Area of circles',
      question:
          'A circle has diameter $d cm. Using 3.14 for pi, what is its area, in square cm?',
      answerValue: area,
      options:
          numOptions(area, [5, -5, 10, -10, 1], 'g8car${radii.length + i + 1}'),
      steps: [
        'The radius is half the diameter: $d ÷ 2 = $r cm.',
        'The radius squared is $r × $r = ${r * r}.',
        'Multiply by 3.14: 3.14 × ${r * r} = ${_n(area)}.',
        'The area is ${_n(area)} square cm.',
      ],
      hint: 'Halve the diameter to get the radius first.',
    ));
  }
  return out;
}

List<MathExercise> _cylPrism() {
  final out = <MathExercise>[];
  // Cylinder volumes: (radius, height).
  const cylV = [
    (3, 5),
    (2, 10),
    (5, 4),
    (4, 6),
    (10, 3),
  ];
  for (var i = 0; i < cylV.length; i++) {
    final r = cylV[i].$1;
    final h = cylV[i].$2;
    final volume = 3.14 * r * r * h;
    out.add(drill(
      id: 'g8cyl${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.spatial,
      topic: 'Surface area and volume of cylinders and prisms',
      question:
          'A cylinder has radius $r cm and height $h cm. Using 3.14 for pi, what is its volume, in cubic cm?',
      answerValue: volume,
      options: numOptions(volume, [10, -10, 20, -20, 5], 'g8cyl${i + 1}'),
      steps: [
        'Volume of a cylinder is pi times radius squared times height.',
        'Radius squared is ${r * r}, so 3.14 × ${r * r} × $h = ${_n(volume)}.',
        'The volume is ${_n(volume)} cubic cm.',
      ],
      hint: 'Find the area of the circular base, then multiply by the height.',
    ));
  }
  // Cylinder surface areas: (radius, height).
  const cylS = [
    (3, 5),
    (2, 6),
    (5, 4),
    (4, 7),
  ];
  for (var i = 0; i < cylS.length; i++) {
    final r = cylS[i].$1;
    final h = cylS[i].$2;
    final side = 2 * 3.14 * r * h;
    final caps = 2 * 3.14 * r * r;
    final total = side + caps;
    out.add(drill(
      id: 'g8cyl${cylV.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.spatial,
      topic: 'Surface area and volume of cylinders and prisms',
      question:
          'A closed cylinder has radius $r cm and height $h cm. Using 3.14 for pi, what is its surface area, in square cm?',
      answerValue: total,
      options: numOptions(
          total, [10, -10, 20, -20, 5], 'g8cyl${cylV.length + i + 1}'),
      steps: [
        'The curved side unrolls to a rectangle: 2 × 3.14 × $r × $h = ${_n(side)}.',
        'The two circular caps: 2 × 3.14 × ${r * r} = ${_n(caps)}.',
        'Add them: ${_n(side)} + ${_n(caps)} = ${_n(total)}.',
        'The surface area is ${_n(total)} square cm.',
      ],
      hint: 'Add the curved side and the two circular caps.',
    ));
  }
  // Prism volumes and surface areas: (length, width, height).
  const prisms = [
    (4, 3, 5),
    (6, 2, 7),
    (5, 5, 4),
    (8, 3, 6),
  ];
  for (var i = 0; i < prisms.length; i++) {
    final l = prisms[i].$1;
    final w = prisms[i].$2;
    final h = prisms[i].$3;
    final id = 'g8cyl${cylV.length + cylS.length + i + 1}';
    if (i.isEven) {
      final volume = l * w * h;
      out.add(drill(
        id: id,
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A rectangular prism is $l cm long, $w cm wide, and $h cm high. What is its volume, in cubic cm?',
        answerValue: volume.toDouble(),
        options: numOptions(volume.toDouble(), [5, -5, 10, -10, 2], id),
        steps: [
          'Volume of a rectangular prism is length times width times height.',
          '$l × $w × $h = $volume.',
          'The volume is $volume cubic cm.',
        ],
        hint: 'Multiply the three edge lengths.',
      ));
    } else {
      final sa = 2 * (l * w + l * h + w * h);
      out.add(drill(
        id: id,
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A rectangular prism is $l cm long, $w cm wide, and $h cm high. What is its surface area, in square cm?',
        answerValue: sa.toDouble(),
        options: numOptions(sa.toDouble(), [5, -5, 10, -10, 2], id),
        steps: [
          'The three face sizes are $l × $w = ${l * w}, $l × $h = ${l * h}, and $w × $h = ${w * h}.',
          'Each face appears twice: 2 × (${l * w} + ${l * h} + ${w * h}) = $sa.',
          'The surface area is $sa square cm.',
        ],
        hint: 'Find the three different faces, add them, then double.',
      ));
    }
  }
  return out;
}

List<MathExercise> _transformCongruence() {
  // (question, answer, distractors, work step, hint)
  final items = [
    (
      'A point at (2, 5) is translated 3 units right and 2 units down. What are the new coordinates?',
      '(5, 3)',
      ['(5, 7)', '(−1, 3)', '(0, 8)'],
      'Moving right adds to the first coordinate: 2 + 3 = 5. Moving down subtracts from the second: 5 $minus 2 = 3.',
      'Right and left change the first coordinate. Up and down change the second.',
    ),
    (
      'A point at (4, 1) is reflected in the x axis. What are the new coordinates?',
      '(4, −1)',
      ['(−4, 1)', '(1, 4)', '(−4, −1)'],
      'Reflecting in the x axis keeps the first coordinate and flips the sign of the second: 1 becomes ${_n(-1)}.',
      'A reflection in the x axis flips the sign of the y value.',
    ),
    (
      'Which transformation changes the size of a shape?',
      'Dilation',
      ['Translation', 'Reflection', 'Rotation'],
      'Translations, reflections, and rotations keep the same size. A dilation stretches or shrinks the shape.',
      'Think about which one does not keep the shape congruent.',
    ),
    (
      'Two triangles have the same side lengths and the same angles. What is true about them?',
      'They are congruent',
      ['They are similar only', 'They are mirror images only', 'They are the same area only'],
      'Same side lengths and same angles means the triangles match exactly in size and shape.',
      'Congruent means same size and same shape.',
    ),
    (
      'A point at (−3, 6) is translated 5 units left and 4 units up. What are the new coordinates?',
      '(−8, 10)',
      ['(2, 10)', '(−8, 2)', '(8, 10)'],
      'Moving left subtracts from the first coordinate: ${_n(-3)} $minus 5 = ${_n(-8)}. Moving up adds to the second: 6 + 4 = 10.',
      'Left means subtract from the first coordinate.',
    ),
    (
      'A point at (7, −2) is reflected in the y axis. What are the new coordinates?',
      '(−7, −2)',
      ['(7, 2)', '(−2, 7)', '(7, −2)'],
      'Reflecting in the y axis flips the sign of the first coordinate: 7 becomes ${_n(-7)}. The second coordinate stays ${_n(-2)}.',
      'A reflection in the y axis flips the sign of the x value.',
    ),
    (
      'A shape is rotated 90 degrees clockwise about the origin. The point (1, 3) moves to which point?',
      '(3, −1)',
      ['(−3, 1)', '(−1, −3)', '(3, 1)'],
      'For a 90 degree clockwise rotation about the origin, (x, y) becomes (y, $minus x). So (1, 3) becomes (3, ${_n(-1)}).',
      'Swap the coordinates, then flip the sign of the new second one.',
    ),
    (
      'Which pair of shapes must be congruent?',
      'Two squares with side length 6 cm',
      [
        'Two rectangles with area 36 square cm',
        'Two triangles with the same perimeter',
        'Two triangles with one equal angle'
      ],
      'Two squares with the same side length match exactly. Rectangles with the same area can have different side lengths.',
      'Congruent shapes must match in every measurement.',
    ),
    (
      'A translation moves every point of a shape 6 units right. What happens to the shape?',
      'It keeps the same size and shape',
      ['It doubles in size', 'It flips over', 'It turns 90 degrees'],
      'A translation slides a shape without turning, flipping, or resizing it.',
      'Translation is a slide.',
    ),
    (
      'A point at (0, 4) is translated 2 units right and 6 units down. What are the new coordinates?',
      '(2, −2)',
      ['(−2, −2)', '(2, 10)', '(6, 2)'],
      'Right adds 2 to the first coordinate: 0 + 2 = 2. Down subtracts 6 from the second: 4 $minus 6 = ${_n(-2)}.',
      'Work one coordinate at a time.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g8trn${i + 1}',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Transformations and congruence',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g8trn${i + 1}'),
        steps: [
          items[i].$4,
          'The answer is ${items[i].$2}.',
        ],
        hint: items[i].$5,
      ),
  ];
}

List<MathExercise> _angleTheorems() {
  // Given angle measures with a rotating relationship.
  const angles = [65, 120, 48, 135, 72, 100, 55, 150, 83, 117];
  const kinds = [
    'corresponding',
    'alternate',
    'supplementary',
    'vertical',
    'corresponding',
    'supplementary',
    'alternate',
    'supplementary',
    'vertical',
    'alternate',
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < angles.length; i++) {
    final a = angles[i];
    final kind = kinds[i];
    late final int answer;
    late final String question;
    late final List<String> steps;
    if (kind == 'corresponding') {
      answer = a;
      question =
          'Two parallel lines are cut by a transversal. One angle is $a degrees. What is the size of the corresponding angle, in degrees?';
      steps = [
        'Corresponding angles on parallel lines are equal.',
        'The corresponding angle is $a degrees.',
      ];
    } else if (kind == 'alternate') {
      answer = a;
      question =
          'Two parallel lines are cut by a transversal. One interior angle is $a degrees. What is the size of the alternate interior angle, in degrees?';
      steps = [
        'Alternate interior angles on parallel lines are equal.',
        'The alternate interior angle is $a degrees.',
      ];
    } else if (kind == 'vertical') {
      answer = a;
      question =
          'Two straight lines cross. One angle formed is $a degrees. What is the size of the vertically opposite angle, in degrees?';
      steps = [
        'Vertically opposite angles are equal.',
        'The vertically opposite angle is $a degrees.',
      ];
    } else {
      answer = 180 - a;
      question =
          'Two parallel lines are cut by a transversal. One interior angle is $a degrees. What is the size of the co interior angle on the same side, in degrees?';
      steps = [
        'Co interior angles on parallel lines add to 180 degrees.',
        '180 $minus $a = $answer.',
        'The co interior angle is $answer degrees.',
      ];
    }
    out.add(drill(
      id: 'g8ang${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.spatial,
      topic: 'Angle theorems with parallel lines',
      question: question,
      answerValue: answer.toDouble(),
      options: numOptions(answer.toDouble(), [5, -5, 10, -10, 15], 'g8ang${i + 1}'),
      steps: steps,
      hint: 'Equal angles stay the same. Angles on a straight line or in a co interior pair add to 180.',
    ));
  }
  return out;
}

List<MathExercise> _simpleInterest8() {
  // (principal, rate percent, years)
  const items = [
    (1000, 5, 2),
    (500, 4, 3),
    (2000, 3, 2),
    (750, 4, 2),
    (1200, 5, 3),
    (300, 6, 2),
    (5000, 2, 4),
    (800, 3, 5),
    (1500, 4, 1),
    (2500, 6, 2),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final p = items[i].$1;
    final r = items[i].$2;
    final t = items[i].$3;
    final interest = p * r * t / 100;
    final id = 'g8int${i + 1}';
    if (i.isEven) {
      out.add(drill(
        id: id,
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'You invest \$$p at $r% simple interest per year for $t years. How much interest do you earn, in dollars?',
        answerValue: interest,
        answerText: '\$${_n(interest)}',
        options: numOptions(interest, [10, -10, 20, -20, 5], id)
            .map((o) => '\$$o')
            .toList(),
        steps: [
          'Simple interest is principal times rate times time: I = P × r × t.',
          'I = $p × ${_n(r / 100)} × $t = ${_n(interest)}.',
          'The interest earned is \$${_n(interest)}.',
        ],
        hint: 'Use I = P × r × t, with the rate as a decimal.',
      ));
    } else {
      final total = p + interest;
      out.add(drill(
        id: id,
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'You borrow \$$p at $r% simple interest per year for $t years. How much do you pay back in total, in dollars?',
        answerValue: total,
        answerText: '\$${_n(total)}',
        options: numOptions(total, [10, -10, 20, -20, 5], id)
            .map((o) => '\$$o')
            .toList(),
        steps: [
          'Interest: I = $p × ${_n(r / 100)} × $t = ${_n(interest)}.',
          'Add the interest to the amount borrowed: $p + ${_n(interest)} = ${_n(total)}.',
          'The total paid back is \$${_n(total)}.',
        ],
        hint: 'Work out the interest first, then add it to the principal.',
      ));
    }
  }
  return out;
}

List<MathExercise> _unitTax() {
  final out = <MathExercise>[];
  // (price, count) for better buy unit prices in dollars.
  const packs = [
    (18, 6),
    (14, 4),
    (27, 9),
    (22, 5),
    (35, 7),
    (16, 8),
  ];
  for (var i = 0; i < packs.length; i++) {
    final price = packs[i].$1;
    final count = packs[i].$2;
    final unit = price / count;
    out.add(drill(
      id: 'g8utx${i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.financial,
      topic: 'Unit pricing and tax',
      question:
          'A pack of $count juice boxes costs \$$price. What is the unit price for one juice box, in dollars?',
      answerValue: unit,
      answerText: '\$${_n(unit)}',
      options: numOptions(unit, [0.5, -0.5, 1, -1, 2], 'g8utx${i + 1}')
          .map((o) => '\$$o')
          .toList(),
      steps: [
        'Divide the pack price by the number of boxes: $price ÷ $count = ${_n(unit)}.',
        'The unit price is \$${_n(unit)}.',
      ],
      hint: 'Unit price is total price divided by count.',
    ));
  }
  // Prices with 13 percent HST added.
  const taxed = [50, 80, 120, 200, 35, 64, 90, 150];
  for (var i = 0; i < taxed.length; i++) {
    final price = taxed[i];
    final tax = price * 13 / 100;
    final total = price + tax;
    out.add(drill(
      id: 'g8utx${packs.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.financial,
      topic: 'Unit pricing and tax',
      question:
          'A game costs \$$price before tax. HST in Ontario is 13%. What is the total cost, in dollars?',
      answerValue: total,
      answerText: '\$${_n(total)}',
      options: numOptions(total, [1, -1, 5, -5, 10], 'g8utx${packs.length + i + 1}')
          .map((o) => '\$$o')
          .toList(),
      steps: [
        'Tax: 13% of \$$price is ${_n(tax)}, since 0.13 × $price = ${_n(tax)}.',
        'Add the tax: $price + ${_n(tax)} = ${_n(total)}.',
        'The total cost is \$${_n(total)}.',
      ],
      hint: 'Find 13% of the price, then add it on.',
    ));
  }
  // Budget leftovers: (weekly budget, list of spends).
  const budgets = [
    (120, [35, 42, 18]),
    (200, [64, 55, 31]),
    (90, [22, 30, 13]),
    (150, [48, 36, 29]),
  ];
  for (var i = 0; i < budgets.length; i++) {
    final budget = budgets[i].$1;
    final spends = budgets[i].$2;
    final spent = spends.fold<int>(0, (s, v) => s + v);
    final left = budget - spent;
    out.add(drill(
      id: 'g8utx${packs.length + taxed.length + i + 1}',
      grade: GradeLevel.eight,
      strand: Strand.financial,
      topic: 'Unit pricing and tax',
      question:
          'Sam has a weekly budget of \$$budget. He spends \$${spends[0]}, \$${spends[1]}, and \$${spends[2]}. How much of the budget is left, in dollars?',
      answerValue: left.toDouble(),
      answerText: '\$${_n(left)}',
      options: numOptions(left.toDouble(), [5, -5, 10, -10, 1],
              'g8utx${packs.length + taxed.length + i + 1}')
          .map((o) => '\$$o')
          .toList(),
      steps: [
        'Total spent: ${spends.join(' + ')} = $spent.',
        'Subtract from the budget: $budget $minus $spent = $left.',
        'Sam has \$${_n(left)} left.',
      ],
      hint: 'Add the spends first, then subtract from the budget.',
    ));
  }
  return out;
}

List<MathExercise> _wordProblems8() {
  final out = <MathExercise>[];

  // Temperature change with integers.
  final startTemp = -8;
  final rise = 13;
  final endTemp = startTemp + rise;
  out.add(wordProblem(
    id: 'g8w1',
    grade: GradeLevel.eight,
    strand: Strand.number,
    topic: 'Multiplying and dividing integers',
    question:
        'At 6 am the temperature was ${_n(startTemp)} degrees. By noon it had risen 13 degrees. What was the temperature at noon, in degrees?',
    answerValue: endTemp.toDouble(),
    steps: [
      'Start at ${_n(startTemp)} and add the rise of 13.',
      '${_n(startTemp)} + 13 = $endTemp.',
      'The temperature at noon was $endTemp degrees.',
    ],
    hint: 'A rise means add.',
  ));

  // Percent change at a sale.
  final oldPrice = 120;
  final salePrice = 84;
  final drop = oldPrice - salePrice;
  final pctDrop = drop / oldPrice * 100;
  out.add(wordProblem(
    id: 'g8w2',
    grade: GradeLevel.eight,
    strand: Strand.number,
    topic: 'Percent and percent change',
    question:
        'A bike was priced at \$120. It is now on sale for \$84. What is the percent decrease?',
    answerValue: pctDrop,
    answerText: '${_n(pctDrop)}%',
    steps: [
      'The price dropped by 120 $minus 84 = $drop dollars.',
      'Divide by the starting price: $drop ÷ $oldPrice = ${_n(drop / oldPrice)}.',
      'Multiply by 100: the percent decrease is ${_n(pctDrop)}%.',
    ],
    hint: 'Compare the drop to the original price.',
  ));

  // Pythagorean ladder.
  final wall = 12;
  final foot = 5;
  final ladder = _isqrt(wall * wall + foot * foot);
  out.add(wordProblem(
    id: 'g8w3',
    grade: GradeLevel.eight,
    strand: Strand.spatial,
    topic: 'Pythagorean theorem',
    question:
        'A ladder leans against a wall. Its foot is 5 m from the wall and it reaches 12 m up the wall. How long is the ladder, in m?',
    answerValue: ladder.toDouble(),
    steps: [
      'The ladder is the hypotenuse: square the two legs, $wall squared is ${wall * wall} and $foot squared is ${foot * foot}.',
      'Add: ${wall * wall} + ${foot * foot} = ${ladder * ladder}.',
      'Take the square root: the ladder is $ladder m long.',
    ],
    hint: 'The ladder, the wall, and the ground form a right triangle.',
  ));

  // Circle garden.
  final gardenR = 6;
  final gardenArea = 3.14 * gardenR * gardenR;
  out.add(wordProblem(
    id: 'g8w4',
    grade: GradeLevel.eight,
    strand: Strand.spatial,
    topic: 'Area of circles',
    question:
        'A circular garden has radius 6 m. Using 3.14 for pi, what is the area of the garden, in square m?',
    answerValue: gardenArea,
    steps: [
      'Square the radius: 6 × 6 = ${gardenR * gardenR}.',
      'Multiply by 3.14: 3.14 × ${gardenR * gardenR} = ${_n(gardenArea)}.',
      'The area is ${_n(gardenArea)} square m.',
    ],
    hint: 'Area of a circle is pi times radius squared.',
  ));

  // Cylinder water tank.
  final tankR = 2;
  final tankH = 7;
  final tankV = 3.14 * tankR * tankR * tankH;
  out.add(wordProblem(
    id: 'g8w5',
    grade: GradeLevel.eight,
    strand: Strand.spatial,
    topic: 'Surface area and volume of cylinders and prisms',
    question:
        'A cylindrical water tank has radius 2 m and height 7 m. Using 3.14 for pi, what is its volume, in cubic m?',
    answerValue: tankV,
    steps: [
      'Base area: 3.14 × ${tankR * tankR} = ${_n(3.14 * tankR * tankR)}.',
      'Multiply by the height: ${_n(3.14 * tankR * tankR)} × $tankH = ${_n(tankV)}.',
      'The volume is ${_n(tankV)} cubic m.',
    ],
    hint: 'Volume is base area times height.',
  ));

  // Simple interest savings.
  final saveP = 800;
  final saveR = 5;
  final saveT = 3;
  final saveI = saveP * saveR * saveT / 100;
  out.add(wordProblem(
    id: 'g8w6',
    grade: GradeLevel.eight,
    strand: Strand.financial,
    topic: 'Simple interest',
    question:
        'Priya saves \$800 in an account paying 5% simple interest per year. How much interest will she earn in 3 years, in dollars?',
    answerValue: saveI.toDouble(),
    answerText: '\$${_n(saveI)}',
    steps: [
      'Use I = P × r × t with the rate as a decimal.',
      'I = 800 × 0.05 × 3 = ${_n(saveI)}.',
      'She earns \$${_n(saveI)} in interest.',
    ],
    hint: 'Multiply principal, rate, and time.',
  ));

  // Unit pricing comparison.
  final smallPrice = 6;
  final smallCount = 4;
  final bigPrice = 12;
  final bigCount = 10;
  final smallUnit = smallPrice / smallCount;
  final bigUnit = bigPrice / bigCount;
  out.add(wordProblem(
    id: 'g8w7',
    grade: GradeLevel.eight,
    strand: Strand.financial,
    topic: 'Unit pricing and tax',
    question:
        'A 4 pack of batteries costs \$6 and a 10 pack costs \$12. How much cheaper per battery is the 10 pack, in dollars?',
    answerValue: smallUnit - bigUnit,
    answerText: '\$${_n(smallUnit - bigUnit)}',
    steps: [
      'Unit price of the 4 pack: 6 ÷ 4 = ${_n(smallUnit)} dollars.',
      'Unit price of the 10 pack: 12 ÷ 10 = ${_n(bigUnit)} dollars.',
      'Subtract: ${_n(smallUnit)} $minus ${_n(bigUnit)} = ${_n(smallUnit - bigUnit)}.',
      'The 10 pack is \$${_n(smallUnit - bigUnit)} cheaper per battery.',
    ],
    hint: 'Find both unit prices, then compare.',
  ));

  // Linear relation taxi fare.
  final baseFare = 4;
  final perKm = 2;
  final tripKm = 13;
  final fare = baseFare + perKm * tripKm;
  out.add(wordProblem(
    id: 'g8w8',
    grade: GradeLevel.eight,
    strand: Strand.algebra,
    topic: 'Equation from a table',
    question:
        'A taxi charges a \$4 pickup fee plus \$2 per kilometre. How much does a 13 km trip cost, in dollars?',
    answerValue: fare.toDouble(),
    answerText: '\$${_n(fare)}',
    steps: [
      'The distance part costs 2 × 13 = \$${perKm * tripKm}.',
      'Add the pickup fee: ${perKm * tripKm} + $baseFare = $fare.',
      'The trip costs \$${_n(fare)}.',
    ],
    hint: 'The cost is a starting amount plus a rate times distance.',
  ));

  // Mean of test scores.
  final scores = [72, 85, 90, 68, 85];
  final scoreSum = scores.fold<int>(0, (s, v) => s + v);
  final scoreMean = scoreSum / scores.length;
  out.add(wordProblem(
    id: 'g8w9',
    grade: GradeLevel.eight,
    strand: Strand.data,
    topic: 'Mean median and mode',
    question:
        'Jordan scored 72, 85, 90, 68, and 85 on five tests. What is the mean score?',
    answerValue: scoreMean,
    steps: [
      'Add the scores: ${scores.join(' + ')} = $scoreSum.',
      'Divide by 5 tests: $scoreSum ÷ 5 = ${_n(scoreMean)}.',
      'The mean score is ${_n(scoreMean)}.',
    ],
    hint: 'Add all five scores, then divide by 5.',
  ));

  // Solving an equation in a story.
  final shirtPrice = 18;
  final totalSpent = 114;
  final shortsPrice = totalSpent - 4 * shirtPrice;
  out.add(wordProblem(
    id: 'g8w10',
    grade: GradeLevel.eight,
    strand: Strand.algebra,
    topic: 'Solving multi step equations',
    question:
        'Alex bought 4 shirts at \$18 each and one pair of shorts. The total was \$114. How much did the shorts cost, in dollars?',
    answerValue: shortsPrice.toDouble(),
    answerText: '\$${_n(shortsPrice)}',
    steps: [
      'The shirts cost 4 × 18 = \$${4 * shirtPrice}.',
      'Subtract from the total: 114 $minus ${4 * shirtPrice} = $shortsPrice.',
      'The shorts cost \$${_n(shortsPrice)}.',
    ],
    hint: 'Work out the shirts first, then take them from the total.',
  ));

  // Scientific notation distance.
  final coeff = 1.5;
  final power = 8;
  final distance = coeff * _ipow(10, power);
  out.add(wordProblem(
    id: 'g8w11',
    grade: GradeLevel.eight,
    strand: Strand.number,
    topic: 'Scientific notation',
    question:
        'The distance from Earth to the Sun is about 1.5 × 10^8 km. Write this as a standard number of km.',
    answerValue: distance,
    steps: [
      '10^8 is ${_n(_ipow(10, power))}.',
      'Multiply: 1.5 × ${_n(_ipow(10, power))} = ${_n(distance)}.',
      'The distance is ${_n(distance)} km.',
    ],
    hint: 'Multiply the coefficient by the power of ten.',
  ));

  // Tax on a purchase.
  final jacketPrice = 90;
  final jacketTax = jacketPrice * 13 / 100;
  final jacketTotal = jacketPrice + jacketTax;
  out.add(wordProblem(
    id: 'g8w12',
    grade: GradeLevel.eight,
    strand: Strand.financial,
    topic: 'Unit pricing and tax',
    question:
        'A jacket costs \$90 before tax. With 13% HST, what is the total cost, in dollars?',
    answerValue: jacketTotal,
    answerText: '\$${_n(jacketTotal)}',
    steps: [
      'Tax: 0.13 × 90 = ${_n(jacketTax)}.',
      'Add it on: 90 + ${_n(jacketTax)} = ${_n(jacketTotal)}.',
      'The total cost is \$${_n(jacketTotal)}.',
    ],
    hint: 'Find the tax, then add it to the price.',
  ));

  return out;
}
