// Grade 9 drills and word problems, Ontario MTH1W de streamed
// course, with an exam readiness flavour and EQAO style practice.
// Number: exponent laws, rational numbers, percent and proportional
// reasoning. Algebra: linear equations and inequalities, rearranging
// formulas, linear relations, systems, expanding and factoring.
// Data: sampling and bias, single variable data, scatter plots.
// Geometry and Measurement: Pythagorean theorem, volume and surface
// area, angle properties, properties of shapes. Financial Literacy:
// simple and compound interest, percent change and budgeting.
// All answers are computed from the operands in code.
// All user facing text avoids dashes.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade9Drills => [
      ..._exponentLaws(),
      ..._rational9(),
      ..._percentProp9(),
      ..._solveEq9(),
      ..._ineq9(),
      ..._rearrange9(),
      ..._linearRel9(),
      ..._parallelPerp9(),
      ..._systems9(),
      ..._expandFactor9(),
      ..._samplingBias(),
      ..._dataMeasures9(),
      ..._scatter9(),
      ..._pythag3d(),
      ..._volSurf9(),
      ..._angleProps9(),
      ..._triQuadProps(),
      ..._interest9(),
      ..._pctChangeBudget(),
      ..._eqaoMixed(),
      ..._examLinear(),
      ..._examNumber(),
    ];

List<MathExercise> get grade9WordProblems => _wordProblems9();

const Set<String> grade9McTopics = {
  '9|Expanding and factoring expressions',
  '9|Sampling and bias',
  '9|Properties of triangles and quadrilaterals',
};

/// Format any number with a proper minus sign and at most two
/// decimal places, for safe use inside sentences.
String _n(num v) => fmtNum(v.toDouble());

/// Format a decimal with up to four decimal places, for the
/// rare intermediate values that need more than two, such as
/// a percent written as a decimal: 12.5 percent is 0.125.
String _dec(num v) {
  final rounded = (v * 10000).round() / 10000;
  var text = rounded.toStringAsFixed(4);
  while (text.endsWith('0')) {
    text = text.substring(0, text.length - 1);
  }
  if (text.endsWith('.')) {
    text = text.substring(0, text.length - 1);
  }
  return text.replaceAll('-', minus);
}

/// A subtraction written out, with brackets around a negative
/// second number: 5 minus 3, or 5 minus (negative 3) in symbols.
String _subOf(num a, num b) => b < 0
    ? '${_n(a)} $minus (${_n(b)})'
    : '${_n(a)} $minus ${_n(b)}';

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

/// One term like 3x, x, or a negative term, with proper signs.
String _term(int coef, String v) {
  if (coef == 1) return v;
  if (coef == -1) return '$minus$v';
  return '${_n(coef)}$v';
}

/// A two term expression like 3x + 2y or 3x minus 2y.
String _twoVar(int a, String v1, int b, String v2) {
  final first = _term(a, v1);
  if (b == 0) return first;
  if (b > 0) return '$first + ${_term(b, v2)}';
  return '$first $minus ${_term(b.abs(), v2)}';
}

List<MathExercise> _exponentLaws() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'g9exp$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Exponent laws',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 10, -10, 100], 'g9exp$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Product of powers: (base, m, n).
  const products = [(2, 3, 4), (3, 2, 3), (5, 2, 1), (10, 2, 3)];
  for (final (base, m, n) in products) {
    final answer = _ipow(base, m + n);
    out.add(make(
      'What is the value of $base^$m × $base^$n?',
      answer.toDouble(),
      [
        'When multiplying powers with the same base, add the exponents: $m + $n = ${m + n}.',
        '$base^${m + n} = $answer.',
        'The value is $answer.',
      ],
      'Same base, multiplying: add the exponents.',
    ));
  }
  // Quotient of powers: (base, m, n) with m bigger than n.
  const quotients = [(2, 7, 4), (5, 4, 2), (3, 5, 2)];
  for (final (base, m, n) in quotients) {
    final answer = _ipow(base, m - n);
    out.add(make(
      'What is the value of $base^$m ÷ $base^$n?',
      answer.toDouble(),
      [
        'When dividing powers with the same base, subtract the exponents: $m $minus $n = ${m - n}.',
        '$base^${m - n} = $answer.',
        'The value is $answer.',
      ],
      'Same base, dividing: subtract the exponents.',
    ));
  }
  // Power of a power: (base, m, n).
  const powers = [(2, 2, 3), (3, 2, 2), (5, 1, 3)];
  for (final (base, m, n) in powers) {
    final answer = _ipow(base, m * n);
    out.add(make(
      'What is the value of ($base^$m)^$n?',
      answer.toDouble(),
      [
        'For a power of a power, multiply the exponents: $m × $n = ${m * n}.',
        '$base^${m * n} = $answer.',
        'The value is $answer.',
      ],
      'A power raised to a power: multiply the exponents.',
    ));
  }
  // Negative exponents: (base, k) for base to the power of minus k.
  const negatives = [(2, 2), (5, 2), (10, 2), (5, 1)];
  for (final (base, k) in negatives) {
    final answer = 1 / _ipow(base, k);
    out.add(make(
      'What is the value of $base^($minus$k)?',
      answer,
      [
        'A negative exponent means take the reciprocal: $base^($minus$k) = 1/$base^$k.',
        '$base^$k = ${_ipow(base, k)}, so the value is 1 ÷ ${_ipow(base, k)} = ${_n(answer)}.',
        'The value is ${_n(answer)}.',
      ],
      'A negative exponent flips the number into a fraction.',
    ));
  }
  // Zero exponents.
  const zeros = [7, 123];
  for (final base in zeros) {
    out.add(make(
      'What is the value of $base^0?',
      1,
      [
        'Any nonzero number raised to the power of 0 equals 1.',
        'The value is 1.',
      ],
      'The zero power is always 1 for a nonzero base.',
    ));
  }
  return out;
}

List<MathExercise> _rational9() {
  // (text for a, a, op, text for b, b, conversion note or empty)
  const items = [
    ('3/4', 0.75, '+', '1/2', 0.5, 'Write the fractions as decimals: 3/4 = 0.75 and 1/2 = 0.5.'),
    ('1.2', 1.2, '-', '2.7', 2.7, ''),
    ('-3.5', -3.5, '+', '1.25', 1.25, ''),
    ('0.6', 0.6, 'x', '40', 40.0, ''),
    ('2.4', 2.4, 'x', '3', 3.0, ''),
    ('7.5', 7.5, '/', '2.5', 2.5, ''),
    ('0.45', 0.45, '+', '0.35', 0.35, ''),
    ('0.8', 0.8, '-', '1.35', 1.35, ''),
    ('1.5', 1.5, 'x', '0.4', 0.4, ''),
    ('9.6', 9.6, '/', '3', 3.0, ''),
    ('7/20', 0.35, '+', '13/20', 0.65, 'Write the fractions as decimals: 7/20 = 0.35 and 13/20 = 0.65.'),
    ('2.75', 2.75, '-', '0.5', 0.5, ''),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final aText = items[i].$1.replaceAll('-', minus);
    final a = items[i].$2;
    final op = items[i].$3;
    final bText = items[i].$4;
    final b = items[i].$5;
    final note = items[i].$6;
    final double result;
    if (op == '+') {
      result = a + b;
    } else if (op == '-') {
      result = a - b;
    } else if (op == 'x') {
      result = a * b;
    } else {
      result = a / b;
    }
    final opSymbol = op == 'x' ? '×' : op == '/' ? '÷' : op == '+' ? '+' : minus;
    out.add(drill(
      id: 'g9rat${i + 1}',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Rational numbers',
      question: 'What is $aText $opSymbol $bText?',
      answerValue: result,
      options:
          numOptions(result, [0.5, -0.5, 1, -1, 2], 'g9rat${i + 1}'),
      steps: [
        if (note.isNotEmpty) note,
        'Work it out: ${_n(a)} $opSymbol ${_n(b)} = ${_n(result)}.',
        'The answer is ${_n(result)}.',
      ],
      hint: 'Write every number in the same form, then use the sign rules.',
    ));
  }
  return out;
}

List<MathExercise> _percentProp9() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, String answerText,
      List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'g9pct$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Percent and proportional reasoning',
      question: question,
      answerValue: answer,
      answerText: answerText,
      options: numOptions(answer, [1, -1, 5, -5, 10], 'g9pct$counter')
          .map((o) => answerText.endsWith('%') ? '$o%' : o)
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  // Percent of a number: (percent, amount).
  const parts = [(12.5, 96.0), (2.5, 400.0), (150.0, 60.0), (37.5, 80.0)];
  for (final (pct, amount) in parts) {
    final result = pct * amount / 100;
    out.add(make(
      'What is ${_n(pct)}% of ${_n(amount)}?',
      result,
      _n(result),
      [
        'Write the percent as a decimal: ${_n(pct)}% = ${_dec(pct / 100)}.',
        'Multiply: ${_dec(pct / 100)} × ${_n(amount)} = ${_n(result)}.',
        'The answer is ${_n(result)}.',
      ],
      'Percent means out of 100. Change it to a decimal first.',
    ));
  }
  // What percent: (part, whole).
  const whatPct = [(30, 80), (45, 60), (12, 48), (27, 36)];
  for (final (part, whole) in whatPct) {
    final pct = part / whole * 100;
    out.add(make(
      'What percent of $whole is $part?',
      pct,
      '${_n(pct)}%',
      [
        'Divide the part by the whole: $part ÷ $whole = ${_dec(part / whole)}.',
        'Multiply by 100: ${_dec(part / whole)} × 100 = ${_n(pct)}.',
        'The answer is ${_n(pct)}%.',
      ],
      'Divide part by whole, then multiply by 100.',
    ));
  }
  // Percent change: (old, new).
  const changes = [(64, 80), (96, 72), (45, 54), (250, 275)];
  for (final (oldV, newV) in changes) {
    final diff = newV - oldV;
    final pct = diff / oldV * 100;
    out.add(make(
      'A value changes from $oldV to $newV. What is the percent change?',
      pct,
      '${_n(pct)}%',
      [
        'Change: $newV $minus $oldV = ${_n(diff)}.',
        'Divide by the starting value: ${_n(diff)} ÷ $oldV = ${_n(diff / oldV)}.',
        'Multiply by 100: the percent change is ${_n(pct)}%.',
      ],
      'Always compare the change to the starting value.',
    ));
  }
  // Scale and proportion: (map cm, km per cm).
  const scales = [(7.5, 5.0), (3.2, 10.0), (12.0, 2.5), (6.4, 20.0)];
  for (final (cm, perCm) in scales) {
    final km = cm * perCm;
    out.add(make(
      'On a map, 1 cm represents ${_n(perCm)} km. A road measures ${_n(cm)} cm on the map. How long is the road in real life, in km?',
      km,
      _n(km),
      [
        'Multiply the map length by the scale: ${_n(cm)} × ${_n(perCm)} = ${_n(km)}.',
        'The road is ${_n(km)} km long.',
      ],
      'Map length times the scale gives the real length.',
    ));
  }
  return out;
}

List<MathExercise> _solveEq9() {
  final out = <MathExercise>[];
  var counter = 0;
  // Two sided equations: (a, c, x, b) for a x + b = c x + d, d computed.
  const twoSided = [
    (5, 2, 4, 3),
    (7, 3, -2, 5),
    (4, 1, 6, -7),
    (6, 4, 3, 2),
    (3, 1, -5, 8),
  ];
  for (final (a, c, x, b) in twoSided) {
    final d = a * x + b - c * x;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final dText = d >= 0 ? '+ $d' : '$minus ${d.abs()}';
    final afterC = (a - c) * x + b;
    counter++;
    out.add(drill(
      id: 'g9eq$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Solving linear equations',
      question: 'Solve for x: ${_term(a, 'x')} $bText = ${_term(c, 'x')} $dText.',
      answerValue: x.toDouble(),
      options: numOptions(x.toDouble(), [1, -1, 2, -2, 3], 'g9eq$counter'),
      steps: [
        'Move the x terms together: subtract ${_term(c, 'x')} from both sides to get ${_term(a - c, 'x')} $bText = ${_n(d)}.',
        'Undo the constant: ${_term(a - c, 'x')} = ${_n(afterC - b)}.',
        'Divide by ${a - c}: x = ${_n(x)}.',
      ],
      hint: 'Collect the x terms on one side first.',
    ));
  }
  // Bracket equations: (a, x, b) for a(x + b) = c, c computed.
  const brackets = [
    (3, 4, 2),
    (4, -1, 5),
    (2, 7, -3),
    (5, 2, 4),
    (6, -3, 1),
  ];
  for (final (a, x, b) in brackets) {
    final c = a * (x + b);
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    counter++;
    out.add(drill(
      id: 'g9eq$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Solving linear equations',
      question: 'Solve for x: $a(x $bText) = ${_n(c)}.',
      answerValue: x.toDouble(),
      options: numOptions(x.toDouble(), [1, -1, 2, -2, 3], 'g9eq$counter'),
      steps: [
        'Expand the bracket: ${_term(a, 'x')} ${a * b >= 0 ? '+' : minus} ${_n((a * b).abs())} = ${_n(c)}.',
        'Undo the constant: ${_term(a, 'x')} = ${_n(c - a * b)}.',
        'Divide by $a: x = ${_n(x)}.',
      ],
      hint: 'Expand the bracket first, then solve the two step equation.',
    ));
  }
  return out;
}

List<MathExercise> _ineq9() {
  final out = <MathExercise>[];
  var counter = 0;
  // Which number makes it true: (a, b, op, boundary), c computed.
  const which = [
    (3, 5, '<', 4),
    (4, -6, '>', 5),
    (2, 9, '<', 3),
    (5, -3, '>', 2),
    (1, 7, '<', 9),
  ];
  for (final (a, b, op, boundary) in which) {
    final c = a * boundary + b;
    final sample = op == '<' ? boundary - 1 : boundary + 1;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final checkValue = a * sample + b;
    counter++;
    out.add(drill(
      id: 'g9inq$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Solving linear inequalities',
      question:
          'Which number makes ${_term(a, 'x')} $bText $op ${_n(c)} true?',
      answerValue: sample.toDouble(),
      options:
          numOptions(sample.toDouble(), [1, -1, 2, -2, 3], 'g9inq$counter'),
      steps: [
        'Solve the matching equation to find the boundary: x = $boundary.',
        'Test x = ${_n(sample)}: ${_n(checkValue)} is ${op == '<' ? 'less than' : 'greater than'} ${_n(c)}, so it works.',
        'A number that makes it true is ${_n(sample)}.',
      ],
      hint: 'Find the boundary, then test a number on the correct side.',
    ));
  }
  // Exact boundary questions: (a, b, op, c) with c giving a whole
  // number boundary.
  const bounds = [
    (2, 5, '<', 19),
    (4, -2, '>', 26),
    (3, 4, '<', 25),
    (5, -8, '>', 32),
    (1, 12, '<', 20),
  ];
  for (final (a, b, op, c) in bounds) {
    final boundary = (c - b) ~/ a;
    final answer = op == '<' ? boundary - 1 : boundary + 1;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final wording = op == '<' ? 'greatest' : 'smallest';
    counter++;
    out.add(drill(
      id: 'g9inq$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Solving linear inequalities',
      question:
          'What is the $wording whole number that makes ${_term(a, 'x')} $bText $op ${_n(c)} true?',
      answerValue: answer.toDouble(),
      options:
          numOptions(answer.toDouble(), [1, -1, 2, -2, 3], 'g9inq$counter'),
      steps: [
        'Solve the matching equation: the boundary is x = $boundary.',
        'The boundary itself does not work because the inequality is strict.',
        'The $wording whole number that works is ${_n(answer)}.',
      ],
      hint: 'The answer sits one step inside the boundary.',
    ));
  }
  return out;
}

List<MathExercise> _rearrange9() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(Strand strand, String question, double answer,
      List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'g9rea$counter',
      grade: GradeLevel.nine,
      strand: strand,
      topic: 'Rearranging formulas',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'g9rea$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Area of a rectangle, solve for width: (area, length).
  const areas = [(48, 6), (96, 8), (75, 5), (54, 9)];
  for (final (area, l) in areas) {
    final w = area ~/ l;
    out.add(make(
      Strand.algebra,
      'The area of a rectangle is A = l × w. If A = $area and l = $l, what is w?',
      w.toDouble(),
      [
        'Rearrange: w = A ÷ l.',
        'w = $area ÷ $l = $w.',
        'w = $w.',
      ],
      'Get the unknown alone by dividing.',
    ));
  }
  // Perimeter, solve for length: (perimeter, width).
  const perims = [(30, 6), (44, 8), (26, 5), (58, 11)];
  for (final (p, w) in perims) {
    final l = (p - 2 * w) ~/ 2;
    out.add(make(
      Strand.algebra,
      'The perimeter of a rectangle is P = 2l + 2w. If P = $p and w = $w, what is l?',
      l.toDouble(),
      [
        'Take away the two widths: $p $minus ${2 * w} = ${p - 2 * w}.',
        'Divide by 2: l = ${p - 2 * w} ÷ 2 = $l.',
        'l = $l.',
      ],
      'Undo the formula one step at a time.',
    ));
  }
  // Distance, solve for time: (distance, rate).
  const trips = [(240, 60), (150, 30), (315, 45), (196, 28)];
  for (final (d, r) in trips) {
    final t = d ~/ r;
    out.add(make(
      Strand.algebra,
      'Distance is d = r × t. If d = $d km and r = $r km/h, what is t, in hours?',
      t.toDouble(),
      [
        'Rearrange: t = d ÷ r.',
        't = $d ÷ $r = $t.',
        't = $t hours.',
      ],
      'Time is distance divided by rate.',
    ));
  }
  // Temperature, solve for Celsius: (Fahrenheit).
  const temps = [212, 77, 50, 104];
  for (final f in temps) {
    final c = (f - 32) * 5 ~/ 9;
    out.add(make(
      Strand.algebra,
      'The formula F = 9/5 × C + 32 converts Celsius to Fahrenheit. If F = $f, what is C?',
      c.toDouble(),
      [
        'Subtract 32: $f $minus 32 = ${f - 32}.',
        'Multiply by 5 and divide by 9: ${f - 32} × 5 ÷ 9 = $c.',
        'C = $c.',
      ],
      'Undo the formula in reverse order.',
    ));
  }
  // Volume of a prism, solve for height: (volume, length, width).
  const vols = [(120, 5, 4), (240, 8, 3), (90, 6, 5), (168, 7, 4)];
  for (final (v, l, w) in vols) {
    final h = v ~/ (l * w);
    out.add(make(
      Strand.algebra,
      'The volume of a rectangular prism is V = l × w × h. If V = $v, l = $l, and w = $w, what is h?',
      h.toDouble(),
      [
        'The base area is $l × $w = ${l * w}.',
        'h = V ÷ base area = $v ÷ ${l * w} = $h.',
        'h = $h.',
      ],
      'Divide the volume by the base area.',
    ));
  }
  return out;
}

/// A linear expression like 3x + 5 or 3x minus 5, for use in
/// equations of lines and expanded expressions.
String _lineEq(int m, int b) {
  final first = _term(m, 'x');
  if (b == 0) return first;
  if (b > 0) return '$first + $b';
  return '$first $minus ${b.abs()}';
}

List<MathExercise> _linearRel9() {
  // (m, b, x1): the line y = m x + b, shown through two points.
  const items = [
    (2, 3, 1),
    (3, -4, 2),
    (-2, 5, 1),
    (4, 1, 2),
    (-3, -2, 1),
    (1, 7, 3),
    (5, -6, 2),
    (-1, 4, 2),
    (2, -8, 3),
    (3, 9, 1),
    (-4, 3, 2),
    (6, -5, 1),
  ];
  const asks = ['slope', 'intercept', 'yAt', 'xAt'];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final m = items[i].$1;
    final b = items[i].$2;
    final x1 = items[i].$3;
    final x2 = x1 + 2;
    final y1 = m * x1 + b;
    final y2 = m * x2 + b;
    final ask = asks[i % 4];
    final pointsText = '($x1, ${_n(y1)}) and ($x2, ${_n(y2)})';
    late final String question;
    late final double answer;
    late final List<String> steps;
    if (ask == 'slope') {
      question =
          'A line passes through $pointsText. What is its slope?';
      answer = m.toDouble();
      steps = [
        'Change in y: ${_subOf(y2, y1)} = ${_n(y2 - y1)}.',
        'Change in x: ${_subOf(x2, x1)} = ${_n(x2 - x1)}.',
        'Slope: ${_n(y2 - y1)} ÷ ${x2 - x1} = ${_n(m)}.',
      ];
    } else if (ask == 'intercept') {
      question =
          'A line passes through $pointsText. What is its y intercept?';
      answer = b.toDouble();
      steps = [
        'The slope is ${_n(y2 - y1)} ÷ ${x2 - x1} = ${_n(m)}, so the equation starts y = ${_term(m, 'x')}.',
        'Use the point ($x1, ${_n(y1)}): ${_n(y1)} = ${_n(m)} × $x1 plus the intercept, so the intercept is ${_subOf(y1, m * x1)} = ${_n(b)}.',
        'The y intercept is ${_n(b)}.',
      ];
    } else if (ask == 'yAt') {
      final xAsk = x2 + 3;
      final yAsk = m * xAsk + b;
      question =
          'A line passes through $pointsText. What is y when x = $xAsk?';
      answer = yAsk.toDouble();
      steps = [
        'The slope is ${_n(m)} and the y intercept is ${_n(b)}, so the equation is y = ${_lineEq(m, b)}.',
        'Put x = $xAsk in: y = ${_n(m)} × $xAsk ${b >= 0 ? '+' : minus} ${b.abs()} = ${_n(yAsk)}.',
        'y = ${_n(yAsk)}.',
      ];
    } else {
      final xAsk = x1 + 4;
      final yAsk = m * xAsk + b;
      question =
          'A line passes through $pointsText. What is x when y = ${_n(yAsk)}?';
      answer = xAsk.toDouble();
      steps = [
        'The slope is ${_n(m)} and the y intercept is ${_n(b)}, so the equation is y = ${_lineEq(m, b)}.',
        'Set y = ${_n(yAsk)} and solve: ${_term(m, 'x')} = ${_n(yAsk - b)}.',
        'Divide by ${_n(m)}: x = $xAsk.',
      ];
    }
    out.add(drill(
      id: 'g9lin${i + 1}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Linear relations slope and intercepts',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'g9lin${i + 1}'),
      steps: steps,
      hint: 'Find the slope first, then use one point to find the intercept.',
    ));
  }
  return out;
}

List<MathExercise> _parallelPerp9() {
  // (slope, kind)
  const items = [
    (2.0, 'parallel'),
    (4.0, 'perpendicular'),
    (-2.0, 'parallel'),
    (-5.0, 'perpendicular'),
    (0.5, 'perpendicular'),
    (-0.25, 'perpendicular'),
    (10.0, 'parallel'),
    (-1.0, 'perpendicular'),
    (0.2, 'perpendicular'),
    (3.0, 'parallel'),
    (-4.0, 'parallel'),
    (5.0, 'perpendicular'),
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final m = items[i].$1;
    final kind = items[i].$2;
    final answer = kind == 'parallel' ? m : -1 / m;
    out.add(drill(
      id: 'g9par${i + 1}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Parallel and perpendicular slopes',
      question: kind == 'parallel'
          ? 'A line has slope ${_n(m)}. What is the slope of a line parallel to it?'
          : 'A line has slope ${_n(m)}. What is the slope of a line perpendicular to it?',
      answerValue: answer,
      options: numOptions(answer, [1, -1, 0.5, -0.5, 2], 'g9par${i + 1}'),
      steps: kind == 'parallel'
          ? [
              'Parallel lines have equal slopes.',
              'The slope is ${_n(answer)}.',
            ]
          : [
              'Perpendicular slopes multiply to ${_n(-1)}, so the new slope is ${_n(-1)} divided by the old slope.',
              '${_n(-1)} ÷ ${_n(m)} = ${_n(answer)}.',
              'The slope is ${_n(answer)}.',
            ],
      hint: kind == 'parallel'
          ? 'Parallel means the slopes match.'
          : 'Flip the slope and change its sign.',
    ));
  }
  return out;
}

List<MathExercise> _systems9() {
  // (a1, b1, a2, b2, x, y)
  const items = [
    (2, 1, 1, 1, 3, 2),
    (1, 2, 3, 1, 2, 3),
    (3, 1, 1, -1, 2, 1),
    (2, 3, 1, 1, 1, 2),
    (4, 1, 2, -1, 3, 1),
    (1, 1, 2, 3, 4, -1),
    (5, 2, 3, 1, 1, 4),
    (2, -1, 1, 2, 3, 2),
    (3, 2, 1, 1, -1, 3),
    (1, 4, 2, 1, 5, 1),
  ];
  const asks = ['x', 'y', 'sum', 'x', 'y', 'sum', 'x', 'y', 'sum', 'x'];
  final out = <MathExercise>[];
  for (var i = 0; i < items.length; i++) {
    final a1 = items[i].$1, b1 = items[i].$2;
    final a2 = items[i].$3, b2 = items[i].$4;
    final x = items[i].$5, y = items[i].$6;
    final c1 = a1 * x + b1 * y;
    final c2 = a2 * x + b2 * y;
    final eq1 = '${_twoVar(a1, 'x', b1, 'y')} = ${_n(c1)}';
    final eq2 = '${_twoVar(a2, 'x', b2, 'y')} = ${_n(c2)}';
    final det = a1 * b2 - a2 * b1;
    final rhs = c1 * b2 - c2 * b1;
    final ask = asks[i];
    final double answer;
    final String question;
    final String lastStep;
    if (ask == 'x') {
      answer = x.toDouble();
      question = 'Solve the system: $eq1 and $eq2. What is x?';
      lastStep = 'x = ${_n(x)}.';
    } else if (ask == 'y') {
      answer = y.toDouble();
      question = 'Solve the system: $eq1 and $eq2. What is y?';
      lastStep = 'y = ${_n(y)}.';
    } else {
      answer = (x + y).toDouble();
      question = 'Solve the system: $eq1 and $eq2. What is x + y?';
      lastStep = 'x + y = ${_n(x)} + ${_n(y)} = ${_n(x + y)}.';
    }
    out.add(drill(
      id: 'g9sys${i + 1}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Systems of two equations',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 3], 'g9sys${i + 1}'),
      steps: [
        b1 == 1 && b2 == 1
            ? 'The y terms already match in both equations: $eq1 and $eq2.'
            : 'Multiply the first equation by ${_n(b2)} and the second by ${_n(b1)} so the y terms match: ${_twoVar(a1 * b2, 'x', b1 * b2, 'y')} = ${_n(c1 * b2)} and ${_twoVar(a2 * b1, 'x', b1 * b2, 'y')} = ${_n(c2 * b1)}.',
        'Subtract the second from the first: ${_term(det, 'x')} = ${_n(rhs)}.',
        det == 1 || det == -1
            ? 'So x = ${_n(x)}.'
            : 'Divide by ${_n(det)}: x = ${_n(x)}.',
        'Put x = ${_n(x)} into the first equation: ${_n(a1 * x)} ${b1 >= 0 ? '+' : minus} ${_term(b1.abs(), 'y')} = ${_n(c1)}, so y = ${_n(y)}.',
        lastStep,
      ],
      hint: 'Use elimination to remove one unknown, then substitute back.',
    ));
  }
  return out;
}

String _constSuffix(int v) => v >= 0 ? '+ $v' : '$minus ${v.abs()}';

List<MathExercise> _expandFactor9() {
  final out = <MathExercise>[];
  var counter = 0;
  // Expanding: (a, b) for a(x + b).
  const expand = [
    (3, 4),
    (2, -5),
    (4, 3),
    (5, -2),
    (6, 6),
    (3, -7),
  ];
  for (final (a, b) in expand) {
    final answer = '${a}x ${_constSuffix(a * b)}';
    counter++;
    final id = 'g9exf$counter';
    out.add(drill(
      id: id,
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Expanding and factoring expressions',
      question: 'Expand $a(x ${_constSuffix(b)}).',
      answerValue: 0,
      answerText: answer,
      options: strOptions(
        answer,
        [
          '${a}x ${_constSuffix(b)}',
          '${a}x ${_constSuffix(a + b)}',
          '${a + 1}x ${_constSuffix(a * b)}',
        ],
        id,
      ),
      steps: [
        'Multiply $a by each term inside the bracket.',
        '$a × x = ${a}x and $a × ${_n(b)} = ${_n(a * b)}.',
        'The answer is $answer.',
      ],
      hint: 'The number outside multiplies everything inside.',
    ));
  }
  // Factoring: (g, p, q) for g(p x + q), shown expanded.
  const factor = [
    (3, 2, 3),
    (4, 3, -2),
    (5, 1, 4),
    (2, 5, 3),
    (6, 2, -5),
    (7, 3, 2),
  ];
  for (final (g, p, q) in factor) {
    final shown = _lineEq(g * p, g * q);
    final answer = '$g(${_term(p, 'x')} ${_constSuffix(q)})';
    counter++;
    final id = 'g9exf$counter';
    out.add(drill(
      id: id,
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Expanding and factoring expressions',
      question: 'Factor $shown.',
      answerValue: 0,
      answerText: answer,
      options: strOptions(
        answer,
        [
          '${g + 1}(${_term(p, 'x')} ${_constSuffix(q)})',
          '$g(${_term(p, 'x')} ${_constSuffix(g * q)})',
          '$g(${_term(p, 'x')} ${_constSuffix(-q)})',
        ],
        id,
      ),
      steps: [
        'Find the greatest common factor of ${g * p} and ${_n(g * q)}: it is $g.',
        'Divide each term by $g: ${g * p}x ÷ $g = ${_term(p, 'x')} and ${_n(g * q)} ÷ $g = ${_n(q)}.',
        'The answer is $answer.',
      ],
      hint: 'Take out the greatest common factor.',
    ));
  }
  return out;
}

List<MathExercise> _samplingBias() {
  // (question, answer, distractors, work step, hint)
  const items = [
    (
      'A gym surveys its own members to ask whether people in town exercise enough. Why is this sample a problem?',
      'It is biased toward people who already exercise',
      [
        'It is too small to count',
        'It uses too many questions',
        'It is a random sample'
      ],
      'Gym members exercise more than the general town population, so their answers do not represent the town.',
      'Ask whether the group surveyed matches the group the question is about.',
    ),
    (
      'Which method gives every student at a school an equal chance of being surveyed?',
      'Picking names at random from the full student list',
      [
        'Asking students in the library at lunch',
        'Asking the first class that volunteers',
        'Posting the survey on a fan page'
      ],
      'Random picking from the full list gives everyone the same chance, so the sample can represent the school.',
      'Look for the method with no favourite group.',
    ),
    (
      'A hockey arena polls fans during a game about whether the town should fund a new arena. What is the main concern?',
      'Fans at the game are more likely to support the arena',
      [
        'The poll has too many answers',
        'The game is too loud for a poll',
        'Fans cannot read the questions'
      ],
      'People attending the game already like hockey, so they are not a fair cross section of the town.',
      'Think about who is being asked and what they likely think.',
    ),
    (
      'A website runs a poll that anyone can choose to answer. What kind of sample is this?',
      'A voluntary response sample',
      [
        'A random sample',
        'A census',
        'A systematic sample'
      ],
      'When people choose whether to take part, the sample is voluntary, and strong opinions are usually over represented.',
      'The key is that people choose for themselves.',
    ),
    (
      'A factory checks every 20th part coming off the line. What kind of sample is this?',
      'A systematic sample',
      ['A biased sample', 'A census', 'A voluntary sample'],
      'Picking items at a fixed interval is systematic sampling.',
      'A fixed gap between picks has its own name.',
    ),
    (
      'Asking every person in a population is called what?',
      'A census',
      ['A sample', 'A survey estimate', 'A poll'],
      'A census collects data from the whole population, not just part of it.',
      'It is the word used for counting everyone.',
    ),
    (
      'A survey about study habits is given only to students with top marks. What is wrong with it?',
      'It leaves out the students whose habits it most needs to see',
      [
        'Top students cannot answer surveys',
        'The questions are too long',
        'It asks too many students'
      ],
      'Study habits of the whole school cannot be learned from only the top group.',
      'A fair sample needs all kinds of students.',
    ),
    (
      'Which change would make a phone survey about bedtime habits fairer?',
      'Calling numbers chosen at random across the whole town',
      [
        'Calling only numbers listed under one street',
        'Calling friends of the survey team',
        'Calling at 3 in the morning only'
      ],
      'Random numbers across the whole town give all households a fair chance of being included.',
      'Fair means everyone has a chance to be picked.',
    ),
    (
      'A store asks shoppers leaving on Saturday morning what the town thinks of longer Sunday hours. Why might the results mislead?',
      'Saturday morning shoppers may not represent the whole town',
      [
        'Shoppers cannot tell time',
        'The store is too small',
        'Sunday hours are already set'
      ],
      'One time and one place catches only one kind of shopper.',
      'Who is missing from this sample?',
    ),
    (
      'A class wants a fair sample of the school. They pick 5 students at random from each grade. What is this called?',
      'A stratified sample',
      [
        'A convenience sample',
        'A voluntary sample',
        'A biased sample'
      ],
      'Splitting the population into groups and sampling from each group is stratified sampling.',
      'Each grade is a layer, or stratum.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g9sam${i + 1}',
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Sampling and bias',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g9sam${i + 1}'),
        steps: [
          items[i].$4,
          'The answer is ${items[i].$2}.',
        ],
        hint: items[i].$5,
      ),
  ];
}

List<MathExercise> _dataMeasures9() {
  const sets = [
    [14, 18, 22, 26, 30],
    [7, 9, 9, 12, 13, 15, 15],
    [25, 30, 25, 35, 40, 25],
    [11, 19, 23, 31, 37],
    [16, 20, 24, 28, 32, 36],
    [45, 50, 55, 60, 65, 55],
  ];
  const asks = ['mean', 'median', 'mode', 'range', 'median', 'mean'];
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
        'Divide by ${data.length} values: $sum ÷ ${data.length} = ${_n(answer)}.',
        'The mean is ${_n(answer)}.',
      ];
    } else if (ask == 'median') {
      answer = sorted.length.isOdd
          ? sorted[sorted.length ~/ 2].toDouble()
          : (sorted[sorted.length ~/ 2 - 1] + sorted[sorted.length ~/ 2]) / 2;
      steps = [
        'Order the values: ${sorted.join(', ')}.',
        sorted.length.isOdd
            ? 'The middle value is ${_n(answer)}.'
            : 'The middle two are ${sorted[sorted.length ~/ 2 - 1]} and ${sorted[sorted.length ~/ 2]}; their mean is ${_n(answer)}.',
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
        'The value $mode appears $best times, more than any other value.',
        'The mode is ${_n(answer)}.',
      ];
    } else {
      answer = (sorted.last - sorted.first).toDouble();
      steps = [
        'Greatest value ${sorted.last}, least value ${sorted.first}.',
        'Range: ${sorted.last} $minus ${sorted.first} = ${_n(answer)}.',
        'The range is ${_n(answer)}.',
      ];
    }
    out.add(drill(
      id: 'g9dat${i + 1}',
      grade: GradeLevel.nine,
      strand: Strand.data,
      topic: 'Single variable data measures',
      question: 'Data set: ${data.join(', ')}. What is the $ask?',
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'g9dat${i + 1}'),
      steps: steps,
      hint: 'Mean, median, mode, and range each describe the data in a different way.',
    ));
  }
  // Changing the mean: (old mean, count, added value).
  const changes = [
    (12, 5, 18),
    (20, 4, 8),
    (15, 9, 25),
    (8, 7, 22),
  ];
  for (var i = 0; i < changes.length; i++) {
    final mean = changes[i].$1;
    final count = changes[i].$2;
    final added = changes[i].$3;
    final total = mean * count;
    final newMean = (total + added) / (count + 1);
    out.add(drill(
      id: 'g9dat${sets.length + i + 1}',
      grade: GradeLevel.nine,
      strand: Strand.data,
      topic: 'Single variable data measures',
      question:
          'A data set of $count values has a mean of $mean. A new value of $added is added. What is the new mean?',
      answerValue: newMean,
      options:
          numOptions(newMean, [1, -1, 2, -2, 0.5], 'g9dat${sets.length + i + 1}'),
      steps: [
        'The old total is $mean × $count = $total.',
        'Add the new value: $total + $added = ${total + added}, and there are now ${count + 1} values.',
        'New mean: ${total + added} ÷ ${count + 1} = ${_n(newMean)}.',
      ],
      hint: 'Rebuild the total first, then divide by the new count.',
    ));
  }
  return out;
}

List<MathExercise> _scatter9() {
  final out = <MathExercise>[];
  var counter = 0;
  // Predictions from a line of best fit: (m, b, x).
  const fits = [
    (4, 40, 9),
    (3, 50, 8),
    (5, 30, 7),
    (2, 64, 11),
    (6, 25, 6),
    (4, 45, 8),
  ];
  for (final (m, b, x) in fits) {
    final y = m * x + b;
    counter++;
    out.add(drill(
      id: 'g9sct$counter',
      grade: GradeLevel.nine,
      strand: Strand.data,
      topic: 'Scatter plots and correlation',
      question:
          'A scatter plot of practice hours and score has a line of best fit y = ${_lineEq(m, b)}. Predict the score for x = $x hours.',
      answerValue: y.toDouble(),
      options: numOptions(y.toDouble(), [1, -1, 5, -5, 10], 'g9sct$counter'),
      steps: [
        'Put x = $x into the line of best fit.',
        'y = $m × $x ${b >= 0 ? '+' : minus} ${b.abs()} = $y.',
        'The predicted score is $y.',
      ],
      hint: 'A line of best fit turns an x value into a predicted y value.',
    ));
  }
  // Reading a described data set.
  const data = [
    (0, 42),
    (1, 50),
    (2, 55),
    (3, 63),
    (4, 66),
    (5, 74),
    (6, 81),
    (7, 88),
  ];
  final dataText = data.map((p) => '(${p.$1}, ${p.$2})').join(', ');
  final scored70 = data.where((p) => p.$2 >= 70).length;
  counter++;
  out.add(drill(
    id: 'g9sct$counter',
    grade: GradeLevel.nine,
    strand: Strand.data,
    topic: 'Scatter plots and correlation',
    question:
        'A scatter plot shows hours of practice and game score: $dataText. The points climb steadily to the right. How many players scored 70 or more?',
    answerValue: scored70.toDouble(),
    options:
        numOptions(scored70.toDouble(), [1, -1, 2, -2, 3], 'g9sct$counter'),
    steps: [
      'Count the pairs with a second number of 70 or more: ${data.where((p) => p.$2 >= 70).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
      'That is $scored70 players.',
    ],
    hint: 'The second number in each pair is the score.',
  ));
  final diff = data.last.$2 - data.first.$2;
  counter++;
  out.add(drill(
    id: 'g9sct$counter',
    grade: GradeLevel.nine,
    strand: Strand.data,
    topic: 'Scatter plots and correlation',
    question:
        'Using the same data: $dataText. What is the increase in score from the player with 0 hours to the player with 7 hours?',
    answerValue: diff.toDouble(),
    options: numOptions(diff.toDouble(), [1, -1, 5, -5, 10], 'g9sct$counter'),
    steps: [
      'The score at 0 hours is ${data.first.$2} and at 7 hours is ${data.last.$2}.',
      'Subtract: ${data.last.$2} $minus ${data.first.$2} = $diff.',
      'The increase is $diff.',
    ],
    hint: 'Match the hours to their scores, then subtract.',
  ));
  final at4 = data.firstWhere((p) => p.$1 == 4);
  counter++;
  out.add(drill(
    id: 'g9sct$counter',
    grade: GradeLevel.nine,
    strand: Strand.data,
    topic: 'Scatter plots and correlation',
    question:
        'Using the same data: $dataText. What score did the player with 4 hours of practice get?',
    answerValue: at4.$2.toDouble(),
    options:
        numOptions(at4.$2.toDouble(), [1, -1, 5, -5, 10], 'g9sct$counter'),
    steps: [
      'Find the pair starting with 4: (${at4.$1}, ${at4.$2}).',
      'The score is ${at4.$2}.',
    ],
    hint: 'Find the pair whose first number is 4.',
  ));
  final below60 = data.where((p) => p.$2 < 60).length;
  counter++;
  out.add(drill(
    id: 'g9sct$counter',
    grade: GradeLevel.nine,
    strand: Strand.data,
    topic: 'Scatter plots and correlation',
    question:
        'Using the same data: $dataText. How many players scored below 60?',
    answerValue: below60.toDouble(),
    options:
        numOptions(below60.toDouble(), [1, -1, 2, -2, 3], 'g9sct$counter'),
    steps: [
      'Count the pairs with a second number below 60: ${data.where((p) => p.$2 < 60).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
      'That is $below60 players.',
    ],
    hint: 'Count pairs with a small second number.',
  ));
  return out;
}

List<MathExercise> _pythag3d() {
  final out = <MathExercise>[];
  var counter = 0;
  // Right triangles: (a, b, c), ask hypotenuse or missing leg.
  const triples = [
    (9, 12, 15, 'hyp'),
    (8, 15, 17, 'leg'),
    (12, 16, 20, 'hyp'),
    (15, 36, 39, 'leg'),
    (20, 21, 29, 'hyp'),
  ];
  for (final (a, b, c, kind) in triples) {
    counter++;
    final id = 'g9pyt$counter';
    if (kind == 'hyp') {
      out.add(drill(
        id: id,
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        question:
            'A right triangle has legs $a cm and $b cm. What is the hypotenuse, in cm?',
        answerValue: c.toDouble(),
        options: numOptions(c.toDouble(), [1, -1, 2, -2, 5], id),
        steps: [
          'Square the legs: ${a * a} and ${b * b}.',
          'Add: ${a * a} + ${b * b} = ${c * c}.',
          'Square root: the hypotenuse is $c cm.',
        ],
        hint: 'Add the squares of the legs for the hypotenuse.',
      ));
    } else {
      out.add(drill(
        id: id,
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        question:
            'A right triangle has hypotenuse $c cm and one leg $a cm. What is the other leg, in cm?',
        answerValue: b.toDouble(),
        options: numOptions(b.toDouble(), [1, -1, 2, -2, 5], id),
        steps: [
          'Square the hypotenuse and the known leg: ${c * c} and ${a * a}.',
          'Subtract: ${c * c} $minus ${a * a} = ${b * b}.',
          'Square root: the other leg is $b cm.',
        ],
        hint: 'Subtract the squares when a leg is missing.',
      ));
    }
  }
  // Space diagonals of cuboids: (l, w, h, diagonal).
  const boxes = [
    (2, 3, 6, 7),
    (1, 4, 8, 9),
    (3, 4, 12, 13),
    (4, 4, 7, 9),
    (2, 6, 9, 11),
  ];
  for (final (l, w, h, diag) in boxes) {
    counter++;
    final id = 'g9pyt$counter';
    out.add(drill(
      id: id,
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Pythagorean theorem and 3D problems',
      question:
          'A rectangular box is $l cm by $w cm by $h cm. What is the length of the longest straight line inside the box, from one corner to the opposite corner, in cm?',
      answerValue: diag.toDouble(),
      options: numOptions(diag.toDouble(), [1, -1, 2, -2, 5], id),
      steps: [
        'Square all three edges: ${l * l}, ${w * w}, and ${h * h}.',
        'Add them: ${l * l} + ${w * w} + ${h * h} = ${diag * diag}.',
        'Square root: the longest line is $diag cm.',
      ],
      hint: 'In 3D, square and add all three edges, then take the square root.',
    ));
  }
  return out;
}

List<MathExercise> _volSurf9() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'g9vol$counter',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Volume and surface area',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [5, -5, 10, -10, 25], 'g9vol$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Cylinder volumes: (radius, height).
  const cylV = [(3, 10), (5, 6), (2, 15)];
  for (final (r, h) in cylV) {
    final v = 3.14 * r * r * h;
    out.add(make(
      'A cylinder has radius $r cm and height $h cm. Using 3.14 for pi, what is its volume, in cubic cm?',
      v,
      [
        'Volume is pi times radius squared times height.',
        '3.14 × ${r * r} × $h = ${_n(v)}.',
        'The volume is ${_n(v)} cubic cm.',
      ],
      'Base area times height.',
    ));
  }
  // Cone volumes: (radius, height).
  const coneV = [(3, 4), (6, 3), (3, 7)];
  for (final (r, h) in coneV) {
    final v = 3.14 * r * r * h / 3;
    out.add(make(
      'A cone has radius $r cm and height $h cm. Using 3.14 for pi, what is its volume, in cubic cm?',
      v,
      [
        'Volume of a cone is one third of pi times radius squared times height.',
        '3.14 × ${r * r} × $h ÷ 3 = ${_n(v)}.',
        'The volume is ${_n(v)} cubic cm.',
      ],
      'A cone holds one third of the matching cylinder.',
    ));
  }
  // Sphere volumes: (radius).
  const sphereV = [3, 6];
  for (final r in sphereV) {
    final v = 4 * 3.14 * r * r * r / 3;
    out.add(make(
      'A sphere has radius $r cm. Using 3.14 for pi, what is its volume, in cubic cm?',
      v,
      [
        'Volume of a sphere is 4/3 times pi times radius cubed.',
        '4 × 3.14 × ${r * r * r} ÷ 3 = ${_n(v)}.',
        'The volume is ${_n(v)} cubic cm.',
      ],
      'Cube the radius first.',
    ));
  }
  // Sphere surface areas: (radius).
  const sphereS = [5, 10];
  for (final r in sphereS) {
    final s = 4 * 3.14 * r * r;
    out.add(make(
      'A sphere has radius $r cm. Using 3.14 for pi, what is its surface area, in square cm?',
      s,
      [
        'Surface area of a sphere is 4 times pi times radius squared.',
        '4 × 3.14 × ${r * r} = ${_n(s)}.',
        'The surface area is ${_n(s)} square cm.',
      ],
      'Square the radius, then multiply by 4 and by 3.14.',
    ));
  }
  // Square based pyramid volumes: (base side, height).
  const pyrV = [(6, 4), (9, 5)];
  for (final (s, h) in pyrV) {
    final v = s * s * h / 3;
    out.add(make(
      'A square based pyramid has base side $s cm and height $h cm. What is its volume, in cubic cm?',
      v.toDouble(),
      [
        'Base area: $s × $s = ${s * s}.',
        'Volume is one third of base area times height: ${s * s} × $h ÷ 3 = ${_n(v)}.',
        'The volume is ${_n(v)} cubic cm.',
      ],
      'A pyramid holds one third of the matching prism.',
    ));
  }
  // One cylinder surface area.
  const r = 4;
  const h = 5;
  final side = 2 * 3.14 * r * h;
  final caps = 2 * 3.14 * r * r;
  final total = side + caps;
  out.add(make(
    'A closed cylinder has radius $r cm and height $h cm. Using 3.14 for pi, what is its surface area, in square cm?',
    total,
    [
      'Curved side: 2 × 3.14 × $r × $h = ${_n(side)}.',
      'Two caps: 2 × 3.14 × ${r * r} = ${_n(caps)}.',
      'Add: ${_n(side)} + ${_n(caps)} = ${_n(total)}.',
      'The surface area is ${_n(total)} square cm.',
    ],
    'Add the curved side and both caps.',
  ));
  return out;
}

List<MathExercise> _angleProps9() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'g9ang$counter',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Angle properties',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [5, -5, 10, -10, 15], 'g9ang$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Third angle of a triangle: (a, b).
  const third = [(55, 75), (38, 96), (64, 64)];
  for (final (a, b) in third) {
    final answer = 180 - a - b;
    out.add(make(
      'Two angles of a triangle are $a degrees and $b degrees. What is the third angle, in degrees?',
      answer.toDouble(),
      [
        'Angles in a triangle add to 180 degrees.',
        '180 $minus $a $minus $b = $answer.',
        'The third angle is $answer degrees.',
      ],
      'Triangle angles always add to 180.',
    ));
  }
  // Exterior angle equals sum of the two opposite interior angles.
  const exterior = [(42, 68), (55, 49)];
  for (final (a, b) in exterior) {
    final answer = a + b;
    out.add(make(
      'An exterior angle of a triangle sits at a corner whose two opposite interior angles are $a degrees and $b degrees. What is the exterior angle, in degrees?',
      answer.toDouble(),
      [
        'An exterior angle equals the sum of the two opposite interior angles.',
        '$a + $b = $answer.',
        'The exterior angle is $answer degrees.',
      ],
      'Add the two far interior angles.',
    ));
  }
  // Isosceles base angles: (vertex angle).
  const iso = [40, 86];
  for (final v in iso) {
    final answer = (180 - v) ~/ 2;
    out.add(make(
      'An isosceles triangle has a vertex angle of $v degrees. What is each base angle, in degrees?',
      answer.toDouble(),
      [
        'The base angles are equal, and all three angles add to 180.',
        '180 $minus $v = ${180 - v}, shared equally: ${180 - v} ÷ 2 = $answer.',
        'Each base angle is $answer degrees.',
      ],
      'Subtract the vertex angle, then halve what is left.',
    ));
  }
  // Interior angle sum of a polygon: (sides).
  const polys = [5, 7];
  for (final nSides in polys) {
    final answer = (nSides - 2) * 180;
    out.add(make(
      'What is the sum of the interior angles of a polygon with $nSides sides, in degrees?',
      answer.toDouble(),
      [
        'The sum is (number of sides $minus 2) × 180.',
        '($nSides $minus 2) × 180 = $answer.',
        'The sum is $answer degrees.',
      ],
      'Each extra side adds another 180 degrees.',
    ));
  }
  // Exterior angle of a regular polygon: (sides).
  const regExt = [6, 9, 5];
  for (final nSides in regExt) {
    final answer = 360 ~/ nSides;
    out.add(make(
      'What is the size of one exterior angle of a regular polygon with $nSides sides, in degrees?',
      answer.toDouble(),
      [
        'Exterior angles of any polygon add to 360 degrees.',
        'In a regular polygon they are all equal: 360 ÷ $nSides = $answer.',
        'One exterior angle is $answer degrees.',
      ],
      'Share 360 equally among the sides.',
    ));
  }
  return out;
}

List<MathExercise> _triQuadProps() {
  // (question, answer, distractors, work step, hint)
  const items = [
    (
      'What is a triangle with exactly two equal sides called?',
      'Isosceles triangle',
      ['Equilateral triangle', 'Scalene triangle', 'Right triangle'],
      'Two equal sides is the defining feature of an isosceles triangle.',
      'Think about how many sides are equal.',
    ),
    (
      'What is a quadrilateral with both pairs of opposite sides parallel called?',
      'Parallelogram',
      ['Trapezoid', 'Kite', 'Rhombus only'],
      'Both pairs of opposite sides parallel is the definition of a parallelogram.',
      'Parallel pairs are the key clue.',
    ),
    (
      'What is the longest side of a right triangle called?',
      'Hypotenuse',
      ['Leg', 'Base', 'Altitude'],
      'The side opposite the right angle is the longest side, the hypotenuse.',
      'It sits across from the 90 degree angle.',
    ),
    (
      'What is a quadrilateral with exactly one pair of parallel sides called?',
      'Trapezoid',
      ['Parallelogram', 'Rectangle', 'Square'],
      'One pair of parallel sides, and only one, makes a trapezoid.',
      'Count the parallel pairs.',
    ),
    (
      'What is a triangle with all three sides equal called?',
      'Equilateral triangle',
      ['Isosceles triangle', 'Scalene triangle', 'Obtuse triangle'],
      'All sides equal also means all angles equal, which defines an equilateral triangle.',
      'Every side and every angle matches.',
    ),
    (
      'A quadrilateral has diagonals that are equal in length and bisect each other. Which shape must it be?',
      'Rectangle',
      ['Kite', 'Trapezoid', 'Rhombus'],
      'Equal diagonals that bisect each other is a property of rectangles.',
      'Think of the shape with four right angles.',
    ),
    (
      'What is the sum of the interior angles of any quadrilateral, in degrees?',
      '360 degrees',
      ['180 degrees', '540 degrees', '720 degrees'],
      'A quadrilateral splits into two triangles, and 2 × 180 = 360.',
      'Split it into triangles.',
    ),
    (
      'What is a triangle with a 90 degree angle and two equal sides called?',
      'Right isosceles triangle',
      ['Equilateral triangle', 'Scalene triangle', 'Right scalene triangle'],
      'It has a right angle, so it is a right triangle, and two equal sides, so it is also isosceles.',
      'Both clues count.',
    ),
    (
      'What is a quadrilateral with four equal sides and four right angles called?',
      'Square',
      ['Rhombus', 'Rectangle', 'Kite'],
      'Four equal sides with four right angles is exactly a square.',
      'It is both a rhombus and a rectangle at once.',
    ),
    (
      'Which statement is always true about a rhombus?',
      'All four sides are equal',
      [
        'All four angles are right angles',
        'The diagonals are equal',
        'It has exactly one pair of parallel sides'
      ],
      'A rhombus is defined by four equal sides. Its angles and diagonals vary.',
      'Start from the definition.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g9shp${i + 1}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Properties of triangles and quadrilaterals',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g9shp${i + 1}'),
        steps: [
          items[i].$4,
          'The answer is ${items[i].$2}.',
        ],
        hint: items[i].$5,
      ),
  ];
}

List<MathExercise> _interest9() {
  final out = <MathExercise>[];
  var counter = 0;
  // Simple interest: (principal, rate percent, years).
  const simple = [
    (2400, 4.5, 2),
    (1500, 3.5, 4),
    (3200, 2.5, 3),
    (4000, 5.5, 2),
  ];
  for (final (p, r, t) in simple) {
    final interest = p * r * t / 100;
    counter++;
    out.add(drill(
      id: 'g9int$counter',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Simple and compound interest',
      question:
          'An investment of \$$p earns ${_n(r)}% simple interest per year for $t years. How much interest is earned, in dollars?',
      answerValue: interest,
      answerText: '\$${_n(interest)}',
      options: numOptions(interest, [10, -10, 25, -25, 50], 'g9int$counter')
          .map((o) => '\$$o')
          .toList(),
      steps: [
        'Simple interest: I = P × r × t.',
        'I = $p × ${_dec(r / 100)} × $t = ${_n(interest)}.',
        'The interest earned is \$${_n(interest)}.',
      ],
      hint: 'Simple interest pays only on the starting amount.',
    ));
  }
  // Compound interest: (principal, rate percent, years, ask interest only).
  const compound = [
    (1000, 10.0, 2, false),
    (2000, 5.0, 2, false),
    (500, 20.0, 2, true),
    (1000, 10.0, 3, false),
    (3000, 5.0, 2, true),
    (800, 25.0, 2, false),
  ];
  for (final (p, r, t, interestOnly) in compound) {
    var amount = p.toDouble();
    final yearSteps = <String>[];
    for (var year = 1; year <= t; year++) {
      final before = amount;
      amount = amount * (1 + r / 100);
      yearSteps.add(
          'After year $year: ${_n(before)} × ${_n(1 + r / 100)} = ${_n(amount)}.');
    }
    final interest = amount - p;
    final answer = interestOnly ? interest : amount;
    counter++;
    out.add(drill(
      id: 'g9int$counter',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Simple and compound interest',
      question: interestOnly
          ? 'An investment of \$$p earns ${_n(r)}% compound interest per year for $t years. How much interest is earned, in dollars?'
          : 'An investment of \$$p earns ${_n(r)}% compound interest per year for $t years. What is it worth at the end, in dollars?',
      answerValue: answer,
      answerText: '\$${_n(answer)}',
      options: numOptions(answer, [10, -10, 25, -25, 50], 'g9int$counter')
          .map((o) => '\$$o')
          .toList(),
      steps: [
        'Compound interest pays interest on the growing amount each year.',
        ...yearSteps,
        if (interestOnly)
          'Interest earned: ${_n(amount)} $minus $p = ${_n(interest)}.',
        interestOnly
            ? 'The interest earned is \$${_n(answer)}.'
            : 'The final value is \$${_n(answer)}.',
      ],
      hint: 'Grow the amount year by year, multiplying by 1 plus the rate each time.',
    ));
  }
  return out;
}

List<MathExercise> _pctChangeBudget() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    final delta = answer >= 10000
        ? 500.0
        : answer >= 1000
            ? 50.0
            : 10.0;
    return drill(
      id: 'g9bud$counter',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Percent change and budgeting',
      question: question,
      answerValue: answer,
      answerText: '\$${_n(answer)}',
      options:
          numOptions(answer, [delta, -delta, 2 * delta, -2 * delta, 5 * delta], 'g9bud$counter')
              .map((o) => '\$$o')
              .toList(),
      steps: steps,
      hint: hint,
    );
  }

  // Appreciation: (value, percent up).
  const up = [(250000, 4), (1200, 15), (45000, 6), (800, 12.5)];
  for (final (value, pct) in up) {
    final result = value * (1 + pct / 100);
    out.add(make(
      'An asset worth \$$value appreciates by ${_n(pct)}%. What is its new value, in dollars?',
      result,
      [
        'The increase is ${_n(pct)}% of $value: ${_n(value * pct / 100)}.',
        'Add it on: $value + ${_n(value * pct / 100)} = ${_n(result)}.',
        'The new value is \$${_n(result)}.',
      ],
      'Appreciation means the value grows by the percent.',
    ));
  }
  // Depreciation: (value, percent down).
  const down = [(20000, 15), (350, 20), (12000, 8), (640, 25)];
  for (final (value, pct) in down) {
    final result = value * (1 - pct / 100);
    out.add(make(
      'An asset worth \$$value depreciates by ${_n(pct)}%. What is its new value, in dollars?',
      result,
      [
        'The decrease is ${_n(pct)}% of $value: ${_n(value * pct / 100)}.',
        'Subtract it: $value $minus ${_n(value * pct / 100)} = ${_n(result)}.',
        'The new value is \$${_n(result)}.',
      ],
      'Depreciation means the value drops by the percent.',
    ));
  }
  // Budget percents: (income, percent, label).
  const slices = [
    (2600, 35, 'rent'),
    (3400, 15, 'savings'),
    (2800, 22.5, 'food'),
    (1950, 40, 'rent'),
  ];
  for (final (income, pct, label) in slices) {
    final result = income * pct / 100;
    out.add(make(
      'A monthly budget is based on an income of \$$income. The plan puts ${_n(pct)}% toward $label. How many dollars is that?',
      result,
      [
        'Take ${_n(pct)}% of $income: ${_dec(pct / 100)} × $income = ${_n(result)}.',
        'The amount for $label is \$${_n(result)}.',
      ],
      'Multiply the income by the percent as a decimal.',
    ));
  }
  return out;
}

List<MathExercise> _eqaoMixed() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(Strand strand, String question, double answer,
      String? answerText, List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'g9eqao$counter',
      grade: GradeLevel.nine,
      // The mixed review lives under Number Sense so the topic
      // has one home strand and one lesson, even though the
      // questions themselves span every strand.
      strand: Strand.number,
      topic: 'EQAO style mixed review',
      question: question,
      answerValue: answer,
      answerText: answerText,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'g9eqao$counter')
          .map((o) => answerText != null && answerText.startsWith('\$')
              ? '\$$o'
              : answerText != null && answerText.endsWith('%')
                  ? '$o%'
                  : o)
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  final expVal = _ipow(2, 3) * _ipow(2, 2);
  out.add(make(
    Strand.number,
    'What is the value of 2^3 × 2^2?',
    expVal.toDouble(),
    null,
    [
      'Add the exponents: 3 + 2 = 5.',
      '2^5 = $expVal.',
      'The value is $expVal.',
    ],
    'Same base, multiplying: add the exponents.',
  ));
  final eqX = (11 + 7) ~/ 3;
  out.add(make(
    Strand.algebra,
    'Solve: 3x $minus 7 = 11. What is x?',
    eqX.toDouble(),
    null,
    [
      'Add 7 to both sides: 3x = 18.',
      'Divide by 3: x = $eqX.',
    ],
    'Undo the subtracting, then the multiplying.',
  ));
  final slopeNum = (10 - 2) ~/ (5 - 1);
  out.add(make(
    Strand.algebra,
    'What is the slope of the line through (1, 2) and (5, 10)?',
    slopeNum.toDouble(),
    null,
    [
      'Change in y: 10 $minus 2 = 8. Change in x: 5 $minus 1 = 4.',
      'Slope: 8 ÷ 4 = $slopeNum.',
    ],
    'Slope is change in y over change in x.',
  ));
  final pctVal = 45 * 120 / 100;
  out.add(make(
    Strand.number,
    'What is 45% of 120?',
    pctVal,
    null,
    [
      'Write 45% as 0.45.',
      '0.45 × 120 = ${_n(pctVal)}.',
      'The answer is ${_n(pctVal)}.',
    ],
    'Change the percent to a decimal, then multiply.',
  ));
  final hyp = _isqrt(5 * 5 + 12 * 12);
  out.add(make(
    Strand.spatial,
    'A right triangle has legs 5 cm and 12 cm. What is the hypotenuse, in cm?',
    hyp.toDouble(),
    null,
    [
      'Square the legs: 25 and 144.',
      'Add: 25 + 144 = 169. The square root of 169 is $hyp.',
      'The hypotenuse is $hyp cm.',
    ],
    'Add the squares, then take the square root.',
  ));
  final meanVals = [12, 15, 18, 20, 25];
  final meanSum = meanVals.fold<int>(0, (s, v) => s + v);
  final meanVal = meanSum / meanVals.length;
  out.add(make(
    Strand.data,
    'What is the mean of ${meanVals.join(', ')}?',
    meanVal,
    null,
    [
      'Add: ${meanVals.join(' + ')} = $meanSum.',
      'Divide by 5: $meanSum ÷ 5 = ${_n(meanVal)}.',
      'The mean is ${_n(meanVal)}.',
    ],
    'Total divided by count.',
  ));
  final cylVol = 3.14 * 2 * 2 * 5;
  out.add(make(
    Strand.spatial,
    'A cylinder has radius 2 cm and height 5 cm. Using 3.14 for pi, what is its volume, in cubic cm?',
    cylVol,
    null,
    [
      'Volume is pi times radius squared times height.',
      '3.14 × 4 × 5 = ${_n(cylVol)}.',
      'The volume is ${_n(cylVol)} cubic cm.',
    ],
    'Base area times height.',
  ));
  final ineqBoundary = (9 - 1) ~/ 2;
  final ineqAnswer = ineqBoundary + 1;
  out.add(make(
    Strand.algebra,
    'What is the smallest whole number that makes 2x + 1 > 9 true?',
    ineqAnswer.toDouble(),
    null,
    [
      'Solve the matching equation: 2x + 1 = 9 gives x = $ineqBoundary.',
      'The boundary does not work, so move one step up.',
      'The smallest whole number is $ineqAnswer.',
    ],
    'Find the boundary, then step inside it.',
  ));
  final siInterest = 600 * 5 * 2 / 100;
  out.add(make(
    Strand.financial,
    'How much simple interest is earned on \$600 at 5% per year for 2 years, in dollars?',
    siInterest,
    '\$${_n(siInterest)}',
    [
      'I = P × r × t = 600 × 0.05 × 2.',
      'The interest is \$${_n(siInterest)}.',
    ],
    'Multiply principal, rate, and time.',
  ));
  final thirdAngle = 180 - 47 - 63;
  out.add(make(
    Strand.spatial,
    'Two angles in a triangle measure 47 degrees and 63 degrees. What is the third angle, in degrees?',
    thirdAngle.toDouble(),
    null,
    [
      'Triangle angles add to 180 degrees.',
      '180 $minus 47 $minus 63 = $thirdAngle.',
      'The third angle is $thirdAngle degrees.',
    ],
    'Subtract from 180.',
  ));
  final lineM = (7 - 3) ~/ (2 - 0);
  final lineB = 3;
  final lineY = lineM * 6 + lineB;
  out.add(make(
    Strand.algebra,
    'A line passes through (0, 3) and (2, 7). What is y when x = 6?',
    lineY.toDouble(),
    null,
    [
      'Slope: (7 $minus 3) ÷ (2 $minus 0) = $lineM. The y intercept is $lineB.',
      'Equation: y = ${_lineEq(lineM, lineB)}. Put x = 6 in: y = $lineY.',
    ],
    'Build the equation, then substitute.',
  ));
  final rootVal = _isqrt(196);
  out.add(make(
    Strand.number,
    'What is the square root of 196?',
    rootVal.toDouble(),
    null,
    [
      'Find the number that squares to 196.',
      '$rootVal × $rootVal = 196, so the square root is $rootVal.',
    ],
    'Try squaring numbers near 10 and 20.',
  ));
  return out;
}

List<MathExercise> _examLinear() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'g9exl$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Exam readiness: linear relations',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'g9exl$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // From (m, b): rotating asks.
  const lines = [
    (3, 2, 'slope', 1),
    (-2, 7, 'intercept', 2),
    (4, -3, 'yAt', 1),
    (-5, 1, 'xAt', 2),
  ];
  for (final (m, b, ask, x1) in lines) {
    final x2 = x1 + 2;
    final y1 = m * x1 + b;
    final y2 = m * x2 + b;
    final pointsText = '($x1, ${_n(y1)}) and ($x2, ${_n(y2)})';
    if (ask == 'slope') {
      out.add(make(
        'A line passes through $pointsText. What is its slope?',
        m.toDouble(),
        [
          'Change in y: ${_n(y2 - y1)}. Change in x: ${x2 - x1}.',
          'Slope: ${_n(y2 - y1)} ÷ ${x2 - x1} = ${_n(m)}.',
        ],
        'Rise over run.',
      ));
    } else if (ask == 'intercept') {
      out.add(make(
        'A line passes through $pointsText. What is its y intercept?',
        b.toDouble(),
        [
          'Slope: ${_n(y2 - y1)} ÷ ${x2 - x1} = ${_n(m)}.',
          'Use ($x1, ${_n(y1)}): the intercept is ${_subOf(y1, m * x1)} = ${_n(b)}.',
          'The y intercept is ${_n(b)}.',
        ],
        'Find the slope, then work back to x = 0.',
      ));
    } else if (ask == 'yAt') {
      final xAsk = x2 + 4;
      final yAsk = m * xAsk + b;
      out.add(make(
        'A line passes through $pointsText. What is y when x = $xAsk?',
        yAsk.toDouble(),
        [
          'The equation is y = ${_lineEq(m, b)}.',
          'Put x = $xAsk in: y = ${_n(yAsk)}.',
        ],
        'Build the equation first.',
      ));
    } else {
      final xAsk = x1 + 3;
      final yAsk = m * xAsk + b;
      out.add(make(
        'A line passes through $pointsText. What is x when y = ${_n(yAsk)}?',
        xAsk.toDouble(),
        [
          'The equation is y = ${_lineEq(m, b)}.',
          'Set y = ${_n(yAsk)} and solve: x = $xAsk.',
        ],
        'Substitute the y value, then solve.',
      ));
    }
  }
  // Parallel and perpendicular.
  final perpAnswer = -1 / 4;
  out.add(make(
    'Line A has slope 4. What is the slope of a line perpendicular to Line A?',
    perpAnswer,
    [
      'Perpendicular slopes multiply to ${_n(-1)}.',
      '${_n(-1)} ÷ 4 = ${_n(perpAnswer)}.',
      'The slope is ${_n(perpAnswer)}.',
    ],
    'Flip and change the sign.',
  ));
  out.add(make(
    'Line B has slope ${_n(-3)}. What is the slope of a line parallel to Line B?',
    -3,
    [
      'Parallel lines have equal slopes.',
      'The slope is ${_n(-3)}.',
    ],
    'Parallel slopes match.',
  ));
  // Small systems: (a1, b1, a2, b2, x, y, ask).
  const systems = [
    (2, 1, 1, 1, 4, 1, 'x'),
    (1, 3, 2, 1, 2, 3, 'y'),
  ];
  for (final (a1, b1, a2, b2, x, y, ask) in systems) {
    final c1 = a1 * x + b1 * y;
    final c2 = a2 * x + b2 * y;
    final det = a1 * b2 - a2 * b1;
    final rhs = c1 * b2 - c2 * b1;
    final answer = ask == 'x' ? x : y;
    out.add(make(
      'Solve the system: ${_twoVar(a1, 'x', b1, 'y')} = ${_n(c1)} and ${_twoVar(a2, 'x', b2, 'y')} = ${_n(c2)}. What is $ask?',
      answer.toDouble(),
      [
        'Eliminate y: multiply the first equation by ${_n(b2)} and the second by ${_n(b1)}, then subtract.',
        'That gives ${_term(det, 'x')} = ${_n(rhs)}, so x = ${_n(x)}.',
        'Substitute back: y = ${_n(y)}.',
        '$ask = ${_n(answer)}.',
      ],
      'Elimination, then substitution.',
    ));
  }
  // From a table: (m, b, xAsk).
  const tables = [(3, 4, 9), (5, -2, 8)];
  for (final (m, b, xAsk) in tables) {
    final ys = [for (var x = 0; x <= 3; x++) m * x + b];
    final yAsk = m * xAsk + b;
    out.add(make(
      'A table shows x: 0, 1, 2, 3 and y: ${ys.map(_n).join(', ')}. What is y when x = $xAsk?',
      yAsk.toDouble(),
      [
        'y grows by ${_n(m)} each step and starts at ${_n(b)}, so y = ${_lineEq(m, b)}.',
        'Put x = $xAsk in: y = $yAsk.',
      ],
      'Growth per step is the slope.',
    ));
  }
  // Slope and a point: (m, px, py, xAsk).
  const pointLines = [(3, 2, 5, 7), (-2, 1, 9, 5)];
  for (final (m, px, py, xAsk) in pointLines) {
    final yAsk = py + m * (xAsk - px);
    out.add(make(
      'A line has slope ${_n(m)} and passes through ($px, $py). What is y when x = $xAsk?',
      yAsk.toDouble(),
      [
        'From x = $px to x = $xAsk is a change of ${xAsk - px}.',
        'y changes by ${_n(m)} × ${xAsk - px} = ${_n(m * (xAsk - px))}, so y = $py ${_constSuffix(m * (xAsk - px))} = $yAsk.',
      ],
      'Multiply the slope by the change in x.',
    ));
  }
  return out;
}

List<MathExercise> _examNumber() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, String? answerText,
      List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'g9exn$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Exam readiness: number sense',
      question: question,
      answerValue: answer,
      answerText: answerText,
      options: numOptions(answer, [1, -1, 5, -5, 10], 'g9exn$counter')
          .map((o) => answerText != null && answerText.startsWith('\$')
              ? '\$$o'
              : answerText != null && answerText.endsWith('%')
                  ? '$o%'
                  : o)
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  final p1 = _ipow(3, 2 + 2);
  out.add(make('What is the value of 3^2 × 3^2?', p1.toDouble(), null, [
    'Add the exponents: 2 + 2 = 4.',
    '3^4 = $p1.',
    'The value is $p1.',
  ], 'Add exponents when multiplying powers.'));
  final p2 = _ipow(2, 6 - 3);
  out.add(make('What is the value of 2^6 ÷ 2^3?', p2.toDouble(), null, [
    'Subtract the exponents: 6 $minus 3 = 3.',
    '2^3 = $p2.',
    'The value is $p2.',
  ], 'Subtract exponents when dividing powers.'));
  final p3 = _ipow(4, 2 * 2);
  out.add(make('What is the value of (4^2)^2?', p3.toDouble(), null, [
    'Multiply the exponents: 2 × 2 = 4.',
    '4^4 = $p3.',
    'The value is $p3.',
  ], 'A power of a power means multiply exponents.'));
  final n1 = 1 / _ipow(2, 2);
  out.add(make('What is the value of 2^(${minus}2)?', n1, null, [
    'A negative exponent means reciprocal: 1/2^2.',
    '2^2 = 4, so the value is ${_n(n1)}.',
  ], 'Flip it into a fraction.'));
  final n2 = 1 / _ipow(10, 1);
  out.add(make('What is the value of 10^(${minus}1)?', n2, null, [
    'A negative exponent means reciprocal: 1/10.',
    '1 ÷ 10 = ${_n(n2)}.',
    'The value is ${_n(n2)}.',
  ], 'One tenth, written as a decimal.'));
  final r1 = -4.5 + 2.75;
  out.add(make('What is ${_n(-4.5)} + 2.75?', r1, null, [
    'The numbers have different signs, so subtract the smaller size from the bigger: 4.5 $minus 2.75 = ${_n(r1.abs())}.',
    'The bigger size is negative, so the answer is ${_n(r1)}.',
  ], 'Different signs: subtract sizes and keep the bigger sign.'));
  final r2 = 8.4 / 2.1;
  out.add(make('What is 8.4 ÷ 2.1?', r2, null, [
    'Multiply both numbers by 10: 84 ÷ 21.',
    '84 ÷ 21 = ${_n(r2)}.',
    'The answer is ${_n(r2)}.',
  ], 'Clear the decimals first.'));
  final pc1 = 18 * 250 / 100;
  out.add(make('What is 18% of 250?', pc1, null, [
    'Write 18% as 0.18.',
    '0.18 × 250 = ${_n(pc1)}.',
    'The answer is ${_n(pc1)}.',
  ], 'Percent to decimal, then multiply.'));
  final pc2 = 36 / 90 * 100;
  out.add(make('What percent of 90 is 36?', pc2, '${_n(pc2)}%', [
    'Divide: 36 ÷ 90 = ${_n(36 / 90)}.',
    'Multiply by 100: ${_n(pc2)}%.',
  ], 'Part divided by whole, times 100.'));
  final s1 = 3.7 * _ipow(10, 4);
  out.add(make(
      'What is 3.7 × 10^4 written as a standard number?', s1, null, [
    '10^4 = ${_ipow(10, 4)}.',
    '3.7 × ${_ipow(10, 4)} = ${_n(s1)}.',
    'The standard number is ${_n(s1)}.',
  ], 'The power moves the decimal point.'));
  out.add(make(
      'When 820000 is written in scientific notation, what is the coefficient?',
      8.2,
      null,
      [
        'Move the decimal point 5 places to sit after the 8.',
        'The coefficient is 8.2.',
      ],
      'The coefficient sits between 1 and 10.'));
  final o1 = (2 + 3) * _ipow(4, 2);
  out.add(make('What is the value of (2 + 3) × 4^2?', o1.toDouble(), null, [
    'Brackets first: 2 + 3 = 5. Exponents next: 4^2 = 16.',
    'Multiply: 5 × 16 = $o1.',
    'The value is $o1.',
  ], 'Follow BEDMAS: brackets, exponents, then multiply.'));
  return out;
}

List<MathExercise> _wordProblems9() {
  final out = <MathExercise>[];

  // Monthly budget leftover.
  final income = 2400;
  final spends = [950, 520, 260, 310];
  final spentTotal = spends.fold<int>(0, (s, v) => s + v);
  final leftOver = income - spentTotal;
  out.add(wordProblem(
    id: 'g9w1',
    grade: GradeLevel.nine,
    strand: Strand.financial,
    topic: 'Percent change and budgeting',
    question:
        'Maya earns \$2400 a month. Her expenses are \$950 rent, \$520 food, \$260 transport, and \$310 other costs. How much money is left at the end of the month, in dollars?',
    answerValue: leftOver.toDouble(),
    answerText: '\$${_n(leftOver)}',
    steps: [
      'Add the expenses: ${spends.join(' + ')} = $spentTotal.',
      'Subtract from the income: $income $minus $spentTotal = $leftOver.',
      'She has \$${_n(leftOver)} left.',
    ],
    hint: 'Total the expenses first.',
  ));

  // Compound interest savings.
  final saveP = 1500.0;
  final saveR = 4.0;
  final after1 = saveP * (1 + saveR / 100);
  final after2 = after1 * (1 + saveR / 100);
  out.add(wordProblem(
    id: 'g9w2',
    grade: GradeLevel.nine,
    strand: Strand.financial,
    topic: 'Simple and compound interest',
    question:
        'Tom invests \$1500 at 4% compound interest per year. What is the investment worth after 2 years, in dollars?',
    answerValue: after2,
    answerText: '\$${_n(after2)}',
    steps: [
      'After year 1: 1500 × 1.04 = ${_n(after1)}.',
      'After year 2: ${_n(after1)} × 1.04 = ${_n(after2)}.',
      'The investment is worth \$${_n(after2)}.',
    ],
    hint: 'Grow the amount twice, once per year.',
  ));

  // Depreciation of a car.
  final carValue = 28000;
  final carPct = 12;
  final carDrop = carValue * carPct / 100;
  final carNew = carValue - carDrop;
  out.add(wordProblem(
    id: 'g9w3',
    grade: GradeLevel.nine,
    strand: Strand.financial,
    topic: 'Percent change and budgeting',
    question:
        'A car worth \$28000 depreciates by 12% in one year. What is it worth after the year, in dollars?',
    answerValue: carNew.toDouble(),
    answerText: '\$${_n(carNew)}',
    steps: [
      'The drop is 12% of 28000: ${_n(carDrop)}.',
      'Subtract: 28000 $minus ${_n(carDrop)} = ${_n(carNew)}.',
      'The car is worth \$${_n(carNew)}.',
    ],
    hint: 'Find the drop, then subtract it.',
  ));

  // Systems: ticket sales.
  final adultPrice = 12;
  final childPrice = 8;
  final totalTickets = 15;
  final totalMoney = 152;
  final adults = (totalMoney - childPrice * totalTickets) ~/ (adultPrice - childPrice);
  final children = totalTickets - adults;
  out.add(wordProblem(
    id: 'g9w4',
    grade: GradeLevel.nine,
    strand: Strand.algebra,
    topic: 'Systems of two equations',
    question:
        'A theatre sells adult tickets for \$12 and child tickets for \$8. One show sells 15 tickets for a total of \$152. How many adult tickets were sold?',
    answerValue: adults.toDouble(),
    steps: [
      'If all 15 tickets were child tickets, the total would be 15 × 8 = \$${childPrice * totalTickets}.',
      'The extra money is 152 $minus ${childPrice * totalTickets} = ${totalMoney - childPrice * totalTickets}, and each adult ticket adds \$${adultPrice - childPrice} extra.',
      'Adults: ${totalMoney - childPrice * totalTickets} ÷ ${adultPrice - childPrice} = $adults, leaving $children child tickets.',
      '$adults adult tickets were sold.',
    ],
    hint: 'Compare the total with an all child ticket total.',
  ));

  // Phone plan linear relation.
  final planBase = 30;
  final planPerGb = 2;
  final planGb = 12;
  final planCost = planBase + planPerGb * planGb;
  out.add(wordProblem(
    id: 'g9w5',
    grade: GradeLevel.nine,
    strand: Strand.algebra,
    topic: 'Linear relations slope and intercepts',
    question:
        'A phone plan costs \$30 per month plus \$2 per gigabyte of data. How much is the bill in a month with 12 gigabytes of data, in dollars?',
    answerValue: planCost.toDouble(),
    answerText: '\$${_n(planCost)}',
    steps: [
      'Data cost: 2 × 12 = \$${planPerGb * planGb}.',
      'Add the base cost: ${planPerGb * planGb} + $planBase = $planCost.',
      'The bill is \$${_n(planCost)}.',
    ],
    hint: 'A fixed start plus a rate times the amount.',
  ));

  // Television diagonal.
  final tvW = 36;
  final tvH = 27;
  final tvDiag = _isqrt(tvW * tvW + tvH * tvH);
  out.add(wordProblem(
    id: 'g9w6',
    grade: GradeLevel.nine,
    strand: Strand.spatial,
    topic: 'Pythagorean theorem and 3D problems',
    question:
        'A television screen is 36 inches wide and 27 inches tall. What is the diagonal size of the screen, in inches?',
    answerValue: tvDiag.toDouble(),
    steps: [
      'Square the sides: ${tvW * tvW} and ${tvH * tvH}.',
      'Add: ${tvW * tvW} + ${tvH * tvH} = ${tvDiag * tvDiag}.',
      'Square root: the diagonal is $tvDiag inches.',
    ],
    hint: 'The diagonal is the hypotenuse of the screen rectangle.',
  ));

  // Pool volume.
  final poolR = 3;
  final poolD = 1.5;
  final poolV = 3.14 * poolR * poolR * poolD;
  out.add(wordProblem(
    id: 'g9w7',
    grade: GradeLevel.nine,
    strand: Strand.spatial,
    topic: 'Volume and surface area',
    question:
        'A round pool has radius 3 m and is 1.5 m deep. Using 3.14 for pi, what is the volume of water it holds when full, in cubic m?',
    answerValue: poolV,
    steps: [
      'Base area: 3.14 × ${poolR * poolR} = ${_n(3.14 * poolR * poolR)}.',
      'Multiply by the depth: ${_n(3.14 * poolR * poolR)} × $poolD = ${_n(poolV)}.',
      'The pool holds ${_n(poolV)} cubic m.',
    ],
    hint: 'Treat the pool as a cylinder.',
  ));

  // Discount then tax.
  final itemPrice = 160;
  final discountPct = 25;
  final salePrice = itemPrice * (100 - discountPct) / 100;
  final withTax = salePrice * 113 / 100;
  out.add(wordProblem(
    id: 'g9w8',
    grade: GradeLevel.nine,
    strand: Strand.financial,
    topic: 'Percent and proportional reasoning',
    question:
        'A jacket priced at \$160 is discounted by 25%. HST of 13% is then added. What is the final cost, in dollars?',
    answerValue: withTax,
    answerText: '\$${_n(withTax)}',
    steps: [
      'Sale price: 75% of 160 is ${_n(salePrice)}.',
      'Add 13% tax: ${_n(salePrice)} × 1.13 = ${_n(withTax)}.',
      'The final cost is \$${_n(withTax)}.',
    ],
    hint: 'Discount first, then tax on the sale price.',
  ));

  // Scatter prediction in a story.
  final fitM = 5;
  final fitB = 30;
  final fitX = 8;
  final fitY = fitM * fitX + fitB;
  out.add(wordProblem(
    id: 'g9w9',
    grade: GradeLevel.nine,
    strand: Strand.data,
    topic: 'Scatter plots and correlation',
    question:
        'A coach models score from practice hours with the line y = 5x + 30. Predict the score of a player who practices 8 hours.',
    answerValue: fitY.toDouble(),
    steps: [
      'Put x = $fitX into the model.',
      'y = $fitM × $fitX + $fitB = $fitY.',
      'The predicted score is $fitY.',
    ],
    hint: 'Substitute the hours into the model.',
  ));

  // Rearranging in a story: travel time.
  final tripD = 432;
  final tripR = 96;
  final tripT = tripD / tripR;
  out.add(wordProblem(
    id: 'g9w10',
    grade: GradeLevel.nine,
    strand: Strand.algebra,
    topic: 'Rearranging formulas',
    question:
        'A train travels 432 km at a steady 96 km/h. How long does the trip take, in hours?',
    answerValue: tripT,
    steps: [
      'Time is distance divided by speed.',
      '432 ÷ 96 = ${_n(tripT)}.',
      'The trip takes ${_n(tripT)} hours.',
    ],
    hint: 'Rearrange d = r × t to solve for t.',
  ));

  // House appreciation.
  final houseValue = 520000;
  final housePct = 5;
  final houseNew = houseValue * (100 + housePct) / 100;
  out.add(wordProblem(
    id: 'g9w11',
    grade: GradeLevel.nine,
    strand: Strand.financial,
    topic: 'Percent change and budgeting',
    question:
        'A house worth \$520000 appreciates by 5% in one year. What is its new value, in dollars?',
    answerValue: houseNew,
    answerText: '\$${_n(houseNew)}',
    steps: [
      'The increase is 5% of 520000: ${_n(houseValue * housePct / 100)}.',
      'Add it on: 520000 + ${_n(houseValue * housePct / 100)} = ${_n(houseNew)}.',
      'The new value is \$${_n(houseNew)}.',
    ],
    hint: 'Find the increase, then add it.',
  ));

  // Isosceles roof angle.
  final vertex = 50;
  final baseAngle = (180 - vertex) ~/ 2;
  out.add(wordProblem(
    id: 'g9w12',
    grade: GradeLevel.nine,
    strand: Strand.spatial,
    topic: 'Angle properties',
    question:
        'A roof cross section is an isosceles triangle with a peak angle of 50 degrees. What is the size of each angle where the roof meets the walls, in degrees?',
    answerValue: baseAngle.toDouble(),
    steps: [
      'The two base angles are equal and the angles add to 180.',
      '180 $minus $vertex = ${180 - vertex}, shared equally: ${180 - vertex} ÷ 2 = $baseAngle.',
      'Each angle is $baseAngle degrees.',
    ],
    hint: 'The base angles of an isosceles triangle are equal.',
  ));

  return out;
}
