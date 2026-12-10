// Extra grade 9 drills that deepen every topic pool, in the
// same style, difficulty, and answer formats as grade9.dart.
// All answers are computed from the operands in code.
// All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade9MoreDrills => [
      ..._expMore(),
      ..._ratMore(),
      ..._pctMore(),
      ..._eqMore(),
      ..._ineqMore(),
      ..._linMore(),
      ..._parMore(),
      ..._sysMore(),
      ..._exfMore(),
      ..._samMore(),
      ..._datMore(),
      ..._sctMore(),
      ..._pytMore(),
      ..._volMore(),
      ..._angMore(),
      ..._shpMore(),
      ..._intMore(),
      ..._budMore(),
      ..._eqaoMore(),
      ..._exlMore(),
      ..._exnMore(),
    ];

String _n(num v) => fmtNum(v.toDouble());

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

String _subOf(num a, num b) => b < 0
    ? '${_n(a)} $minus (${_n(b)})'
    : '${_n(a)} $minus ${_n(b)}';

int _ipow(int base, int exp) {
  var result = 1;
  for (var i = 0; i < exp; i++) {
    result *= base;
  }
  return result;
}

String _term(int coef, String v) {
  if (coef == 1) return v;
  if (coef == -1) return '$minus$v';
  return '${_n(coef)}$v';
}

String _twoVar(int a, String v1, int b, String v2) {
  final first = _term(a, v1);
  if (b == 0) return first;
  if (b > 0) return '$first + ${_term(b, v2)}';
  return '$first $minus ${_term(b.abs(), v2)}';
}

String _lineEq(int m, int b) {
  final first = _term(m, 'x');
  if (b == 0) return first;
  if (b > 0) return '$first + $b';
  return '$first $minus ${b.abs()}';
}

String _constSuffix(int v) => v >= 0 ? '+ $v' : '$minus ${v.abs()}';

List<MathExercise> _expMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9exp$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Exponent laws',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 10, -10, 100], 'x9exp$counter'),
      steps: steps,
      hint: hint,
    );
  }

  final prod = _ipow(4, 2 + 2);
  out.add(make(
    'What is the value of 4^2 × 4^2?',
    prod.toDouble(),
    [
      'When multiplying powers with the same base, add the exponents: 2 + 2 = 4.',
      '4^4 = $prod.',
      'The value is $prod.',
    ],
    'Same base, multiplying: add the exponents.',
  ));
  final quot = _ipow(10, 6 - 3);
  out.add(make(
    'What is the value of 10^6 ÷ 10^3?',
    quot.toDouble(),
    [
      'When dividing powers with the same base, subtract the exponents: 6 $minus 3 = 3.',
      '10^3 = $quot.',
      'The value is $quot.',
    ],
    'Same base, dividing: subtract the exponents.',
  ));
  final powpow = _ipow(2, 3 * 2);
  out.add(make(
    'What is the value of (2^3)^2?',
    powpow.toDouble(),
    [
      'For a power of a power, multiply the exponents: 3 × 2 = 6.',
      '2^6 = $powpow.',
      'The value is $powpow.',
    ],
    'A power raised to a power: multiply the exponents.',
  ));
  const missBase = 3, missKnown = 2, missTotal = 7;
  final missX = missTotal - missKnown;
  out.add(make(
    'A product of powers is written $missBase^x × $missBase^$missKnown = $missBase^$missTotal. What is x?',
    missX.toDouble(),
    [
      'The exponents add: x + $missKnown = $missTotal.',
      'Subtract $missKnown from both sides: x = $missX.',
      'The missing exponent is $missX.',
    ],
    'Work backwards from the total exponent.',
  ));
  final big = _ipow(5, 3), small = _ipow(5, 2);
  final gap = big - small;
  out.add(make(
    'How much greater is 5^3 than 5^2?',
    gap.toDouble(),
    [
      'Work out each power: 5^3 = $big and 5^2 = $small.',
      'Subtract: $big $minus $small = $gap.',
      'It is greater by $gap.',
    ],
    'Evaluate both powers before comparing them.',
  ));
  const startCells = 3, doubles = 4;
  final cells = startCells * _ipow(2, doubles);
  out.add(make(
    'A sample starts with $startCells bacteria. The count doubles each hour, so after $doubles hours the count is $startCells × 2^$doubles. What is the count?',
    cells.toDouble(),
    [
      'First the power: 2^$doubles = ${_ipow(2, doubles)}.',
      'Multiply by the starting count: $startCells × ${_ipow(2, doubles)} = $cells.',
      'The count is $cells.',
    ],
    'Do the power first, then multiply.',
  ));
  return out;
}

List<MathExercise> _ratMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9rat$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Rational numbers',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [0.5, -0.5, 1, -1, 2], 'x9rat$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Direct operations with new operands: (a, op, b).
  const direct = [
    (5.6, '+', 2.35),
    (4.25, '-', 6.5),
    (0.9, 'x', 30.0),
    (12.6, '/', 3.0),
  ];
  for (final (a, op, b) in direct) {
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
    final symbol = op == 'x' ? '×' : op == '/' ? '÷' : op == '+' ? '+' : minus;
    out.add(make(
      'What is ${_n(a)} $symbol ${_n(b)}?',
      result,
      [
        'Work it out: ${_n(a)} $symbol ${_n(b)} = ${_n(result)}.',
        'The answer is ${_n(result)}.',
      ],
      'Write every number in the same form, then use the sign rules.',
    ));
  }
  // Missing value forms.
  const addStart = 2.35, addEnd = 6.1;
  final addMiss = addEnd - addStart;
  out.add(make(
    'What number added to ${_n(addStart)} gives ${_n(addEnd)}?',
    addMiss,
    [
      'Subtract the starting number from the target: ${_n(addEnd)} $minus ${_n(addStart)} = ${_n(addMiss)}.',
      'The missing number is ${_n(addMiss)}.',
    ],
    'Undo the addition with a subtraction.',
  ));
  const subStart = 9.4, subEnd = 3.85;
  final subMiss = subStart - subEnd;
  out.add(make(
    'What number subtracted from ${_n(subStart)} gives ${_n(subEnd)}?',
    subMiss,
    [
      'The missing number is the gap between the two values: ${_n(subStart)} $minus ${_n(subEnd)} = ${_n(subMiss)}.',
      'The missing number is ${_n(subMiss)}.',
    ],
    'Find the gap between the start and the result.',
  ));
  const multBy = 0.5, multEnd = 7.5;
  final multMiss = multEnd / multBy;
  out.add(make(
    'What number multiplied by ${_n(multBy)} gives ${_n(multEnd)}?',
    multMiss,
    [
      'Divide the result by the multiplier: ${_n(multEnd)} ÷ ${_n(multBy)} = ${_n(multMiss)}.',
      'The missing number is ${_n(multMiss)}.',
    ],
    'Undo the multiplication with a division.',
  ));
  // Applied and ordering forms.
  const dawn = -2.5, rise = 6.75;
  final noon = dawn + rise;
  out.add(make(
    'At dawn the temperature was ${_n(dawn)} degrees. By noon it had risen by ${_n(rise)} degrees. What was the temperature at noon, in degrees?',
    noon,
    [
      'Start at ${_n(dawn)} and move up by ${_n(rise)}: ${_n(dawn)} + ${_n(rise)} = ${_n(noon)}.',
      'The temperature at noon was ${_n(noon)} degrees.',
    ],
    'A rise means add, even when the start is below zero.',
  ));
  const depth = -3.6, climb = 1.85;
  final diver = depth + climb;
  out.add(make(
    'A diver is ${_n(depth)} m relative to the surface. The diver rises ${_n(climb)} m. What is the new position, in m?',
    diver,
    [
      'Add the rise to the starting position: ${_n(depth)} + ${_n(climb)} = ${_n(diver)}.',
      'The new position is ${_n(diver)} m.',
    ],
    'Below the surface is negative, and rising adds.',
  ));
  const orderSet = [-1.5, 2.25, 0.75, -0.25, 1.5];
  final sorted = [...orderSet]..sort();
  final middle = sorted[sorted.length ~/ 2];
  out.add(make(
    'The numbers ${orderSet.map(_n).join(', ')} are ordered from least to greatest. What is the middle number?',
    middle,
    [
      'Ordered: ${sorted.map(_n).join(', ')}.',
      'The middle number is ${_n(middle)}.',
    ],
    'Sort the numbers first, watching the negative signs.',
  ));
  return out;
}

List<MathExercise> _pctMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, String answerText,
      List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'x9pct$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Percent and proportional reasoning',
      question: question,
      answerValue: answer,
      answerText: answerText,
      options: numOptions(answer, [1, -1, 5, -5, 10], 'x9pct$counter')
          .map((o) => answerText.endsWith('%') ? '$o%' : o)
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  // Reverse percent, find the whole: (part, percent).
  const wholes = [(36, 45.0), (27, 30.0)];
  for (final (part, pct) in wholes) {
    final whole = part / (pct / 100);
    out.add(make(
      '$part is ${_n(pct)}% of what number?',
      whole,
      _n(whole),
      [
        'Write the percent as a decimal: ${_n(pct)}% = ${_dec(pct / 100)}.',
        'Divide the part by the decimal: $part ÷ ${_dec(pct / 100)} = ${_n(whole)}.',
        'The number is ${_n(whole)}.',
      ],
      'The part is a percent of the whole, so divide by the percent.',
    ));
  }
  // Proportional reasoning stories: (given amount, given count, new count).
  const recipes = [(3, 12, 28), (180, 3, 7)];
  const recipeText = [
    ('cups of flour', 'muffins', 'cups'),
    ('km', 'hours', 'km'),
  ];
  for (var i = 0; i < recipes.length; i++) {
    final (amount, count, newCount) = recipes[i];
    final result = amount * newCount / count;
    final question = i == 0
        ? 'A recipe uses $amount cups of flour for $count muffins. At the same rate, how many cups of flour are needed for $newCount muffins?'
        : 'A car travels $amount km in $count hours at a steady speed. At the same speed, how far does it travel in $newCount hours, in km?';
    out.add(make(
      question,
      result,
      _n(result),
      [
        'Find the unit rate: $amount ÷ $count = ${_n(amount / count)} per one.',
        'Multiply by $newCount: ${_n(amount / count)} × $newCount = ${_n(result)}.',
        'The answer is ${_n(result)} ${recipeText[i].$3}.',
      ],
      'Find the amount for one first, then scale up.',
    ));
  }
  // Inverse scale: real length to map length.
  const realKm = 28, perCm = 4;
  final mapCm = realKm / perCm;
  out.add(make(
    'On a map, 1 cm represents $perCm km. A bridge is $realKm km long in real life. How long is it on the map, in cm?',
    mapCm,
    _n(mapCm),
    [
      'Divide the real length by the scale: $realKm ÷ $perCm = ${_n(mapCm)}.',
      'The bridge is ${_n(mapCm)} cm on the map.',
    ],
    'Going from real life back to the map means dividing.',
  ));
  // One more percent of a number with new operands.
  const pctOf = 62.5, baseAmt = 240.0;
  final partVal = pctOf * baseAmt / 100;
  out.add(make(
    'What is ${_n(pctOf)}% of ${_n(baseAmt)}?',
    partVal,
    _n(partVal),
    [
      'Write the percent as a decimal: ${_n(pctOf)}% = ${_dec(pctOf / 100)}.',
      'Multiply: ${_dec(pctOf / 100)} × ${_n(baseAmt)} = ${_n(partVal)}.',
      'The answer is ${_n(partVal)}.',
    ],
    'Percent means out of 100. Change it to a decimal first.',
  ));
  return out;
}

List<MathExercise> _eqMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9eq$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Solving linear equations',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 3], 'x9eq$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Two sided equations: (a, c, x, b) for a x + b = c x + d.
  const twoSided = [
    (8, 3, 3, 4),
    (5, 2, -3, 6),
    (9, 4, 2, -5),
  ];
  for (final (a, c, x, b) in twoSided) {
    final d = a * x + b - c * x;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final dText = d >= 0 ? '+ $d' : '$minus ${d.abs()}';
    out.add(make(
      'Solve for x: ${_term(a, 'x')} $bText = ${_term(c, 'x')} $dText.',
      x.toDouble(),
      [
        'Move the x terms together: subtract ${_term(c, 'x')} from both sides to get ${_term(a - c, 'x')} $bText = ${_n(d)}.',
        'Undo the constant: ${_term(a - c, 'x')} = ${_n((a - c) * x)}.',
        'Divide by ${a - c}: x = ${_n(x)}.',
      ],
      'Collect the x terms on one side first.',
    ));
  }
  // Bracket equations: (a, x, b) for a(x + b) = c.
  const brackets = [
    (7, 3, -2),
    (3, -4, 6),
    (8, 1, 3),
  ];
  for (final (a, x, b) in brackets) {
    final c = a * (x + b);
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    out.add(make(
      'Solve for x: $a(x $bText) = ${_n(c)}.',
      x.toDouble(),
      [
        'Expand the bracket: ${_term(a, 'x')} ${a * b >= 0 ? '+' : minus} ${_n((a * b).abs())} = ${_n(c)}.',
        'Undo the constant: ${_term(a, 'x')} = ${_n(c - a * b)}.',
        'Divide by $a: x = ${_n(x)}.',
      ],
      'Expand the bracket first, then solve the two step equation.',
    ));
  }
  // Plain two step equations: (a, b, x) for a x + b = c.
  const twoStep = [
    (4, 9, 6),
    (6, -5, 3),
    (9, 7, 4),
  ];
  for (final (a, b, x) in twoStep) {
    final c = a * x + b;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    out.add(make(
      'Solve for x: ${_term(a, 'x')} $bText = ${_n(c)}.',
      x.toDouble(),
      [
        'Undo the constant first: ${_term(a, 'x')} = ${_n(c - b)}.',
        'Divide by $a: x = ${_n(x)}.',
      ],
      'Undo the adding or subtracting before the multiplying.',
    ));
  }
  // Division form: (d, b, c) for x divided by d plus b equals c.
  const divForm = [
    (5, 3, 8),
    (4, 6, 11),
  ];
  for (final (d, b, c) in divForm) {
    final x = d * (c - b);
    out.add(make(
      'Solve for x: x ÷ $d + $b = $c.',
      x.toDouble(),
      [
        'Undo the adding: x ÷ $d = ${c - b}.',
        'Multiply by $d: x = ${_n(x)}.',
      ],
      'Undo the adding first, then the dividing.',
    ));
  }
  // Story form.
  const storyMult = 6, storyAdd = 4, storyResult = 58;
  final storyX = (storyResult - storyAdd) ~/ storyMult;
  out.add(make(
    'A number is multiplied by $storyMult and then $storyAdd is added. The result is $storyResult. What is the number?',
    storyX.toDouble(),
    [
      'Undo the adding: $storyResult $minus $storyAdd = ${storyResult - storyAdd}.',
      'Undo the multiplying: ${storyResult - storyAdd} ÷ $storyMult = $storyX.',
      'The number is $storyX.',
    ],
    'Work backwards from the result.',
  ));
  return out;
}

List<MathExercise> _ineqMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9inq$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Solving linear inequalities',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 3], 'x9inq$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Which number makes it true: (a, b, op, boundary).
  const which = [
    (6, 4, '<', 3),
    (3, -7, '>', 4),
    (7, 2, '<', 2),
  ];
  for (final (a, b, op, boundary) in which) {
    final c = a * boundary + b;
    final sample = op == '<' ? boundary - 1 : boundary + 1;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final checkValue = a * sample + b;
    out.add(make(
      'Which number makes ${_term(a, 'x')} $bText $op ${_n(c)} true?',
      sample.toDouble(),
      [
        'Solve the matching equation to find the boundary: x = $boundary.',
        'Test x = ${_n(sample)}: ${_n(checkValue)} is ${op == '<' ? 'less than' : 'greater than'} ${_n(c)}, so it works.',
        'A number that makes it true is ${_n(sample)}.',
      ],
      'Find the boundary, then test a number on the correct side.',
    ));
  }
  // Greatest or smallest whole number: (a, b, op, c).
  const bounds = [
    (3, 6, '<', 24),
    (6, -4, '>', 38),
    (4, 11, '<', 35),
  ];
  for (final (a, b, op, c) in bounds) {
    final boundary = (c - b) ~/ a;
    final answer = op == '<' ? boundary - 1 : boundary + 1;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    final wording = op == '<' ? 'greatest' : 'smallest';
    out.add(make(
      'What is the $wording whole number that makes ${_term(a, 'x')} $bText $op ${_n(c)} true?',
      answer.toDouble(),
      [
        'Solve the matching equation: the boundary is x = $boundary.',
        'The boundary itself does not work because the inequality is strict.',
        'The $wording whole number that works is ${_n(answer)}.',
      ],
      'The answer sits one step inside the boundary.',
    ));
  }
  // Boundary value form: (a, b, c) for a x + b compared with c.
  const boundaryAsks = [
    (5, -3, 27),
    (2, 9, 25),
    (8, -6, 50),
  ];
  for (final (a, b, c) in boundaryAsks) {
    final boundary = (c - b) ~/ a;
    final bText = b >= 0 ? '+ $b' : '$minus ${b.abs()}';
    out.add(make(
      'For the inequality ${_term(a, 'x')} $bText > ${_n(c)}, what is the boundary value of x?',
      boundary.toDouble(),
      [
        'Set the expression equal to ${_n(c)} and solve: ${_term(a, 'x')} = ${_n(c - b)}.',
        'Divide by $a: the boundary value is $boundary.',
      ],
      'The boundary is where the two sides are exactly equal.',
    ));
  }
  // Single x term form: (b, op, c) for x + b compared with c.
  const single = [
    (7, '<', 15),
    (12, '>', 20),
    (5, '<', 9),
  ];
  for (final (b, op, c) in single) {
    final boundary = c - b;
    final answer = op == '<' ? boundary - 1 : boundary + 1;
    final wording = op == '<' ? 'greatest' : 'smallest';
    out.add(make(
      'What is the $wording whole number that makes x + $b $op ${_n(c)} true?',
      answer.toDouble(),
      [
        'Solve the matching equation: the boundary is x = $boundary.',
        'The boundary itself does not work because the inequality is strict.',
        'The $wording whole number that works is ${_n(answer)}.',
      ],
      'The answer sits one step inside the boundary.',
    ));
  }
  return out;
}

List<MathExercise> _linMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9lin$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Linear relations slope and intercepts',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'x9lin$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Two point lines: (m, b, x1) with rotating asks.
  const items = [
    (3, 5, 2, 'slope'),
    (-3, 6, 2, 'intercept'),
    (5, 2, 1, 'yAt'),
    (-2, -4, 3, 'xAt'),
  ];
  for (final (m, b, x1, ask) in items) {
    final x2 = x1 + 2;
    final y1 = m * x1 + b;
    final y2 = m * x2 + b;
    final pointsText = '($x1, ${_n(y1)}) and ($x2, ${_n(y2)})';
    if (ask == 'slope') {
      out.add(make(
        'A line passes through $pointsText. What is its slope?',
        m.toDouble(),
        [
          'Change in y: ${_subOf(y2, y1)} = ${_n(y2 - y1)}.',
          'Change in x: ${_subOf(x2, x1)} = ${_n(x2 - x1)}.',
          'Slope: ${_n(y2 - y1)} ÷ ${x2 - x1} = ${_n(m)}.',
        ],
        'Find the slope first, then use one point to find the intercept.',
      ));
    } else if (ask == 'intercept') {
      out.add(make(
        'A line passes through $pointsText. What is its y intercept?',
        b.toDouble(),
        [
          'The slope is ${_n(y2 - y1)} ÷ ${x2 - x1} = ${_n(m)}, so the equation starts y = ${_term(m, 'x')}.',
          'Use the point ($x1, ${_n(y1)}): the intercept is ${_subOf(y1, m * x1)} = ${_n(b)}.',
          'The y intercept is ${_n(b)}.',
        ],
        'Find the slope first, then use one point to find the intercept.',
      ));
    } else if (ask == 'yAt') {
      final xAsk = x2 + 3;
      final yAsk = m * xAsk + b;
      out.add(make(
        'A line passes through $pointsText. What is y when x = $xAsk?',
        yAsk.toDouble(),
        [
          'The slope is ${_n(m)} and the y intercept is ${_n(b)}, so the equation is y = ${_lineEq(m, b)}.',
          'Put x = $xAsk in: y = ${_n(yAsk)}.',
          'y = ${_n(yAsk)}.',
        ],
        'Find the slope first, then use one point to find the intercept.',
      ));
    } else {
      final xAsk = x1 + 4;
      final yAsk = m * xAsk + b;
      out.add(make(
        'A line passes through $pointsText. What is x when y = ${_n(yAsk)}?',
        xAsk.toDouble(),
        [
          'The slope is ${_n(m)} and the y intercept is ${_n(b)}, so the equation is y = ${_lineEq(m, b)}.',
          'Set y = ${_n(yAsk)} and solve: ${_term(m, 'x')} = ${_n(yAsk - b)}.',
          'Divide by ${_n(m)}: x = $xAsk.',
        ],
        'Find the slope first, then use one point to find the intercept.',
      ));
    }
  }
  // Table form: (m, b, ask).
  const tables = [
    (2, 6, 'slope'),
    (-4, 10, 'intercept'),
    (3, -7, 'yAt'),
  ];
  for (final (m, b, ask) in tables) {
    final ys = [for (var x = 0; x <= 3; x++) m * x + b];
    final tableText =
        'A table shows x: 0, 1, 2, 3 and y: ${ys.map(_n).join(', ')}.';
    if (ask == 'slope') {
      out.add(make(
        '$tableText What is the slope of the relation?',
        m.toDouble(),
        [
          'y changes from ${_n(ys[0])} to ${_n(ys[1])} when x grows by 1.',
          'The change is ${_n(ys[1] - ys[0])}, so the slope is ${_n(m)}.',
        ],
        'The slope is the step size in the y column.',
      ));
    } else if (ask == 'intercept') {
      out.add(make(
        '$tableText What is the y intercept of the relation?',
        b.toDouble(),
        [
          'The y intercept is the y value when x = 0.',
          'The table starts at y = ${_n(b)} when x = 0.',
          'The y intercept is ${_n(b)}.',
        ],
        'Look at the y value paired with x = 0.',
      ));
    } else {
      const xAsk = 6;
      final yAsk = m * xAsk + b;
      out.add(make(
        '$tableText What is y when x = $xAsk?',
        yAsk.toDouble(),
        [
          'y grows by ${_n(m)} each step and starts at ${_n(b)}, so y = ${_lineEq(m, b)}.',
          'Put x = $xAsk in: y = ${_n(yAsk)}.',
          'y = ${_n(yAsk)}.',
        ],
        'Build the equation from the table first.',
      ));
    }
  }
  // Direct equation form.
  const eqY = [
    (4, -5, 7),
    (-3, 8, 4),
  ];
  for (final (m, b, xAsk) in eqY) {
    final yAsk = m * xAsk + b;
    out.add(make(
      'The equation of a line is y = ${_lineEq(m, b)}. What is y when x = $xAsk?',
      yAsk.toDouble(),
      [
        'Put x = $xAsk into the equation: y = ${_n(m)} × $xAsk ${b >= 0 ? '+' : minus} ${b.abs()}.',
        'y = ${_n(yAsk)}.',
      ],
      'Substitute the x value into the equation.',
    ));
  }
  const eqM = 2, eqB = 3, eqYval = 19;
  final eqX = (eqYval - eqB) ~/ eqM;
  out.add(make(
    'The equation of a line is y = ${_lineEq(eqM, eqB)}. What is x when y = $eqYval?',
    eqX.toDouble(),
    [
      'Set y = $eqYval and solve: ${_term(eqM, 'x')} = ${eqYval - eqB}.',
      'Divide by $eqM: x = $eqX.',
    ],
    'Substitute the y value, then solve for x.',
  ));
  return out;
}

List<MathExercise> _parMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9par$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Parallel and perpendicular slopes',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 0.5, -0.5, 2], 'x9par$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Standard form with new slopes: (slope, kind).
  const standard = [
    (6.0, 'parallel'),
    (8.0, 'perpendicular'),
    (-7.0, 'parallel'),
    (0.25, 'perpendicular'),
  ];
  for (final (m, kind) in standard) {
    final answer = kind == 'parallel' ? m : -1 / m;
    final eqSign = (answer * 100).round() / 100 == answer ? '=' : '≈';
    out.add(make(
      kind == 'parallel'
          ? 'A line has slope ${_n(m)}. What is the slope of a line parallel to it?'
          : 'A line has slope ${_n(m)}. What is the slope of a line perpendicular to it? Round your answer to two decimal places.',
      answer,
      kind == 'parallel'
          ? [
              'Parallel lines have equal slopes.',
              'The slope is ${_n(answer)}.',
            ]
          : [
              'Perpendicular slopes multiply to ${_n(-1)}, so the new slope is ${_n(-1)} divided by the old slope.',
              '${_n(-1)} ÷ ${_n(m)} $eqSign ${_n(answer)}.',
              'The slope is ${_n(answer)}.',
            ],
      kind == 'parallel'
          ? 'Parallel means the slopes match.'
          : 'Flip the slope and change its sign.',
    ));
  }
  // Named lines form: (slope, kind).
  const named = [
    (-2.0, 'perpendicular'),
    (5.0, 'perpendicular'),
    (-0.5, 'parallel'),
  ];
  for (final (m, kind) in named) {
    final answer = kind == 'parallel' ? m : -1 / m;
    out.add(make(
      kind == 'parallel'
          ? 'Line A has slope ${_n(m)}. Line B is parallel to Line A. What is the slope of Line B?'
          : 'Line A has slope ${_n(m)}. Line B is perpendicular to Line A. What is the slope of Line B?',
      answer,
      kind == 'parallel'
          ? [
              'Parallel lines have equal slopes, so Line B matches Line A.',
              'The slope of Line B is ${_n(answer)}.',
            ]
          : [
              'Perpendicular slopes are negative reciprocals: flip ${_n(m)} and change its sign.',
              'The slope of Line B is ${_n(answer)}.',
            ],
      kind == 'parallel'
          ? 'Parallel means the slopes match.'
          : 'Flip the slope and change its sign.',
    ));
  }
  // Equation form: (slope in the equation, kind).
  const eqForm = [
    (7, 'parallel'),
    (-4, 'perpendicular'),
  ];
  for (final (m, kind) in eqForm) {
    final answer = kind == 'parallel' ? m.toDouble() : -1 / m;
    out.add(make(
      kind == 'parallel'
          ? 'A line is parallel to the line y = ${_lineEq(m, 3)}. What is its slope?'
          : 'A line is perpendicular to the line y = ${_lineEq(m, 3)}. What is its slope?',
      answer,
      kind == 'parallel'
          ? [
              'The slope of y = ${_lineEq(m, 3)} is ${_n(m)}, and parallel lines share it.',
              'The slope is ${_n(answer)}.',
            ]
          : [
              'The slope of y = ${_lineEq(m, 3)} is ${_n(m)}. Take the negative reciprocal.',
              '${_n(-1)} ÷ ${_n(m)} = ${_n(answer)}.',
              'The slope is ${_n(answer)}.',
            ],
      kind == 'parallel'
          ? 'Read the slope off the equation, then keep it.'
          : 'Read the slope off the equation, then flip and change the sign.',
    ));
  }
  // One more standard form with a fractional slope.
  const fracM = 0.2;
  out.add(make(
    'A line has slope ${_n(fracM)}. What is the slope of a line parallel to it?',
    fracM,
    [
      'Parallel lines have equal slopes.',
      'The slope is ${_n(fracM)}.',
    ],
    'Parallel means the slopes match.',
  ));
  return out;
}

List<MathExercise> _sysMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(
      String eq1, String eq2, int x, int y, String ask, double answer,
      int det, int rhs, int a1, int b1, int c1) {
    counter++;
    final lastStep = ask == 'x'
        ? 'x = ${_n(x)}.'
        : ask == 'y'
            ? 'y = ${_n(y)}.'
            : ask == 'sum'
                ? 'x + y = ${_n(x)} + ${_n(y)} = ${_n(x + y)}.'
                : 'x $minus y = ${_n(x)} $minus ${_n(y)} = ${_n(x - y)}.';
    return drill(
      id: 'x9sys$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Systems of two equations',
      question: ask == 'sum'
          ? 'Solve the system: $eq1 and $eq2. What is x + y?'
          : ask == 'diff'
              ? 'Solve the system: $eq1 and $eq2. What is x $minus y?'
              : 'Solve the system: $eq1 and $eq2. What is $ask?',
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 3], 'x9sys$counter'),
      steps: [
        'Eliminate y by matching the y terms in $eq1 and $eq2, then subtract.',
        'That gives ${_term(det, 'x')} = ${_n(rhs)}, so x = ${_n(x)}.',
        'Put x = ${_n(x)} into the first equation: ${_n(a1 * x)} ${b1 >= 0 ? '+' : minus} ${_term(b1.abs(), 'y')} = ${_n(c1)}, so y = ${_n(y)}.',
        lastStep,
      ],
      hint: 'Use elimination to remove one unknown, then substitute back.',
    );
  }

  // (a1, b1, a2, b2, x, y, ask)
  const items = [
    (3, 2, 1, 1, 2, 3, 'x'),
    (2, 1, 4, 3, 3, -1, 'y'),
    (5, 1, 2, 2, -2, 4, 'sum'),
    (1, 5, 3, 2, 4, 2, 'x'),
    (4, 3, 2, 1, 1, -2, 'y'),
    (2, 4, 5, 1, -1, 5, 'sum'),
    (2, 1, 1, 3, 5, 1, 'diff'),
    (3, 1, 2, -1, 2, 4, 'diff'),
    (1, 2, 4, 1, 6, -2, 'diff'),
  ];
  for (final (a1, b1, a2, b2, x, y, ask) in items) {
    final c1 = a1 * x + b1 * y;
    final c2 = a2 * x + b2 * y;
    final det = a1 * b2 - a2 * b1;
    final rhs = c1 * b2 - c2 * b1;
    final answer = ask == 'x'
        ? x.toDouble()
        : ask == 'y'
            ? y.toDouble()
            : ask == 'sum'
                ? (x + y).toDouble()
                : (x - y).toDouble();
    out.add(make(
      '${_twoVar(a1, 'x', b1, 'y')} = ${_n(c1)}',
      '${_twoVar(a2, 'x', b2, 'y')} = ${_n(c2)}',
      x,
      y,
      ask,
      answer,
      det,
      rhs,
      a1,
      b1,
      c1,
    ));
  }
  // Story form: two numbers with a given sum and difference.
  const pairs = [(27, 5), (34, 8), (19, 3)];
  for (final (sum, diff) in pairs) {
    final smaller = (sum - diff) ~/ 2;
    final larger = smaller + diff;
    counter++;
    out.add(drill(
      id: 'x9sys$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Systems of two equations',
      question:
          'Two numbers add to $sum and the larger number is $diff more than the smaller number. What is the larger number?',
      answerValue: larger.toDouble(),
      options: numOptions(larger.toDouble(), [1, -1, 2, -2, 3], 'x9sys$counter'),
      steps: [
        'Take the difference away from the sum and share what is left: $sum $minus $diff = ${sum - diff}, so the smaller number is $smaller.',
        'Add the difference back: $smaller + $diff = $larger.',
        'The larger number is $larger.',
      ],
      hint: 'Remove the difference first, then share the rest equally.',
    ));
  }
  return out;
}

List<MathExercise> _exfMore() {
  final out = <MathExercise>[];
  var counter = 0;
  // Expanding one bracket: (a, b) for a(x + b).
  const expand = [
    (7, 2),
    (4, -6),
    (8, 5),
  ];
  for (final (a, b) in expand) {
    final answer = '${a}x ${_constSuffix(a * b)}';
    counter++;
    final id = 'x9exf$counter';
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
    (8, 2, 3),
    (3, 4, -3),
    (9, 1, 5),
  ];
  for (final (g, p, q) in factor) {
    final shown = _lineEq(g * p, g * q);
    final answer = '$g(${_term(p, 'x')} ${_constSuffix(q)})';
    counter++;
    final id = 'x9exf$counter';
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
  // Expanding with two variables: (a, p, q) for a(p x + q y).
  const expandTwo = [
    (3, 2, 5),
    (2, 4, 3),
  ];
  for (final (a, p, q) in expandTwo) {
    final answer = '${a * p}x + ${a * q}y';
    counter++;
    final id = 'x9exf$counter';
    out.add(drill(
      id: id,
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Expanding and factoring expressions',
      question: 'Expand $a(${p}x + ${q}y).',
      answerValue: 0,
      answerText: answer,
      options: strOptions(
        answer,
        [
          '${a * p}x + ${q}y',
          '${p}x + ${a * q}y',
          '${a * p}x + ${a * p}y',
        ],
        id,
      ),
      steps: [
        'Multiply $a by each term inside the bracket.',
        '$a × ${p}x = ${a * p}x and $a × ${q}y = ${a * q}y.',
        'The answer is $answer.',
      ],
      hint: 'The number outside multiplies both variable terms.',
    ));
  }
  // Factoring with two variables: (g, p, q) for g(p x + q y).
  const factorTwo = [
    (6, 2, 3),
    (4, 3, 5),
  ];
  for (final (g, p, q) in factorTwo) {
    final answer = '$g(${p}x + ${q}y)';
    counter++;
    final id = 'x9exf$counter';
    out.add(drill(
      id: id,
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Expanding and factoring expressions',
      question: 'Factor ${g * p}x + ${g * q}y.',
      answerValue: 0,
      answerText: answer,
      options: strOptions(
        answer,
        [
          '${g + 2}(${p}x + ${q}y)',
          '$g(${p}x + ${g * q}y)',
          '$g(${g * p}x + ${q}y)',
        ],
        id,
      ),
      steps: [
        'Find the greatest common factor of ${g * p} and ${g * q}: it is $g.',
        'Divide each term by $g: ${g * p}x ÷ $g = ${p}x and ${g * q}y ÷ $g = ${q}y.',
        'The answer is $answer.',
      ],
      hint: 'Take out the greatest common factor of both terms.',
    ));
  }
  return out;
}

List<MathExercise> _samMore() {
  // (question, answer, distractors, work step, hint)
  const items = [
    (
      'A survey about town recreation spending is handed out at a skate park. Why might the results mislead?',
      'People at the skate park are more likely to favour recreation spending',
      [
        'Skate park visitors cannot read surveys',
        'The survey has too many pages',
        'The town is too small to survey'
      ],
      'One location catches mostly people who already use recreation spaces, so the sample leans one way.',
      'Think about who is being asked and what they likely think.',
    ),
    (
      'A radio station posts a survey link and listeners choose whether to complete it. What kind of sample is this?',
      'A voluntary response sample',
      ['A random sample', 'A census', 'A systematic sample'],
      'When people choose whether to take part, the sample is voluntary, and strong opinions are usually over represented.',
      'The key is that people choose for themselves.',
    ),
    (
      'A school checks every 10th student entering the building for a survey. What kind of sample is this?',
      'A systematic sample',
      ['A voluntary sample', 'A census', 'A convenience sample'],
      'Picking students at a fixed interval is systematic sampling.',
      'A fixed gap between picks has its own name.',
    ),
    (
      'A principal chooses 40 students by lottery from the full enrolment list. What kind of sample is this?',
      'A random sample',
      ['A biased sample', 'A voluntary sample', 'A convenience sample'],
      'A lottery gives every student on the list the same chance of being picked.',
      'Look for the method with no favourite group.',
    ),
    (
      'A reporter surveys people in a mall food court at noon about eating habits. What kind of sample is this?',
      'A convenience sample',
      ['A random sample', 'A stratified sample', 'A census'],
      'Surveying whoever is easiest to reach is convenience sampling, and it rarely matches the whole population.',
      'The sample was chosen because it was easy to reach.',
    ),
    (
      'A town surveys 20 households chosen at random from each neighbourhood. What kind of sample is this?',
      'A stratified sample',
      ['A voluntary sample', 'A convenience sample', 'A biased sample'],
      'Splitting the town into neighbourhoods and sampling from each one is stratified sampling.',
      'Each neighbourhood is a layer, or stratum.',
    ),
    (
      'Every student in one class is surveyed about that class trip fund. What is this called for that class?',
      'A census of the class',
      ['A sample of the class', 'A poll estimate', 'A random sample'],
      'Collecting data from every member of the group is a census of that group.',
      'It is the word used for counting everyone in the group.',
    ),
    (
      'A survey asks: Do you agree that the unfair new rule should be dropped? What is the main problem with this question?',
      'The wording pushes people toward one answer',
      [
        'The question is too short',
        'The question uses too many words',
        'The question has no answer choices'
      ],
      'Calling the rule unfair inside the question leads people toward agreeing, so the answers are biased.',
      'Watch for loaded words inside the question itself.',
    ),
    (
      'A survey of 8 people is used to describe the opinions of a city of 90000 people. What is the main concern?',
      'The sample is far too small to represent the city',
      [
        'The city is too large to have opinions',
        'Eight people cannot answer questions',
        'The survey needs more questions'
      ],
      'A handful of people cannot capture the variety of a whole city, no matter how they are chosen.',
      'Think about how many people the results claim to describe.',
    ),
    (
      'A health survey is sent only to people with email addresses. Who is left out?',
      'People without email access',
      [
        'People who exercise often',
        'People who live in the town',
        'People who answer surveys quickly'
      ],
      'Anyone without email never gets the survey, so their habits and opinions are missing.',
      'Who never even receives this survey?',
    ),
    (
      'A researcher picks 3 whole classes at random and surveys everyone in those classes. What kind of sample is this?',
      'A cluster sample',
      ['A voluntary sample', 'A census', 'A convenience sample'],
      'Picking whole groups at random and surveying everyone inside them is cluster sampling.',
      'The groups themselves are picked, then everyone inside counts.',
    ),
    (
      'Why does using a larger random sample usually give better results?',
      'It makes the sample more likely to match the population',
      [
        'It removes the need for random picking',
        'It guarantees every answer is correct',
        'It makes the questions shorter'
      ],
      'With more randomly picked people, the mix of opinions usually settles closer to the whole population.',
      'More random picks usually means a closer match.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'x9sam${i + 1}',
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Sampling and bias',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'x9sam${i + 1}'),
        steps: [
          items[i].$4,
          'The answer is ${items[i].$2}.',
        ],
        hint: items[i].$5,
      ),
  ];
}

List<MathExercise> _datMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9dat$counter',
      grade: GradeLevel.nine,
      strand: Strand.data,
      topic: 'Single variable data measures',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'x9dat$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Fresh data sets: (data, ask).
  const sets = [
    ([18, 22, 26, 30, 34], 'mean'),
    ([5, 8, 11, 11, 14, 17], 'median'),
    ([9, 13, 9, 17, 21, 9], 'mode'),
    ([28, 35, 42, 49, 56], 'range'),
  ];
  for (final (data, ask) in sets) {
    final sorted = [...data]..sort();
    final sum = data.fold<int>(0, (s, v) => s + v);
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
        'The middle two are ${sorted[sorted.length ~/ 2 - 1]} and ${sorted[sorted.length ~/ 2]}; their mean is ${_n(answer)}.',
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
    out.add(make(
      'Data set: ${data.join(', ')}. What is the $ask?',
      answer,
      steps,
      'Mean, median, mode, and range each describe the data in a different way.',
    ));
  }
  // Changing the mean: (old mean, count, added value).
  const changes = [
    (18, 5, 30),
    (10, 9, 20),
  ];
  for (final (mean, count, added) in changes) {
    final total = mean * count;
    final newMean = (total + added) / (count + 1);
    out.add(make(
      'A data set of $count values has a mean of $mean. A new value of $added is added. What is the new mean?',
      newMean,
      [
        'The old total is $mean × $count = $total.',
        'Add the new value: $total + $added = ${total + added}, and there are now ${count + 1} values.',
        'New mean: ${total + added} ÷ ${count + 1} = ${_n(newMean)}.',
      ],
      'Rebuild the total first, then divide by the new count.',
    ));
  }
  // Missing value from a known mean: (mean, known values).
  const missing = [
    (15, [10, 12, 18, 20]),
    (20, [14, 22, 26, 30]),
    (9, [5, 7, 11, 13]),
  ];
  for (final (mean, known) in missing) {
    final totalCount = known.length + 1;
    final total = mean * totalCount;
    final knownSum = known.fold<int>(0, (s, v) => s + v);
    final fifth = total - knownSum;
    out.add(make(
      'Five values have a mean of $mean. Four of the values are ${known.join(', ')}. What is the fifth value?',
      fifth.toDouble(),
      [
        'The total of all five values is $mean × $totalCount = $total.',
        'The four known values add to $knownSum: ${known.join(' + ')} = $knownSum.',
        'The fifth value is $total $minus $knownSum = $fifth.',
      ],
      'Use the mean to rebuild the total, then subtract what you know.',
    ));
  }
  // Ordering forms: (data, ask, position from the sorted list).
  const orderAsks = [
    ([31, 24, 38, 27, 35], 'second greatest'),
    ([14, 9, 22, 17, 26], 'second smallest'),
    ([45, 38, 52, 41, 49], 'middle'),
  ];
  for (final (data, ask) in orderAsks) {
    final sorted = [...data]..sort();
    final double answer;
    if (ask == 'second greatest') {
      answer = sorted[sorted.length - 2].toDouble();
    } else if (ask == 'second smallest') {
      answer = sorted[1].toDouble();
    } else {
      answer = sorted[sorted.length ~/ 2].toDouble();
    }
    out.add(make(
      ask == 'middle'
          ? 'Data set: ${data.join(', ')}. When the values are ordered, what is the middle value?'
          : 'Data set: ${data.join(', ')}. What is the $ask value?',
      answer,
      [
        'Order the values: ${sorted.join(', ')}.',
        ask == 'middle'
            ? 'The middle value in the ordered list is ${_n(answer)}.'
            : 'Counting in from the end of the ordered list, the $ask value is ${_n(answer)}.',
        'The answer is ${_n(answer)}.',
      ],
      'Order the values first, then count to the position asked for.',
    ));
  }
  return out;
}

List<MathExercise> _sctMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9sct$counter',
      grade: GradeLevel.nine,
      strand: Strand.data,
      topic: 'Scatter plots and correlation',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 5, -5, 10], 'x9sct$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Predictions from a line of best fit: (m, b, x).
  const fits = [
    (7, 20, 5),
    (2, 80, 9),
    (8, 15, 4),
    (3, 60, 12),
  ];
  for (final (m, b, x) in fits) {
    final y = m * x + b;
    out.add(make(
      'A scatter plot of practice hours and score has a line of best fit y = ${_lineEq(m, b)}. Predict the score for x = $x hours.',
      y.toDouble(),
      [
        'Put x = $x into the line of best fit.',
        'y = $m × $x ${b >= 0 ? '+' : minus} ${b.abs()} = $y.',
        'The predicted score is $y.',
      ],
      'A line of best fit turns an x value into a predicted y value.',
    ));
  }
  // Reading a new described data set.
  const data = [
    (0, 35),
    (1, 44),
    (2, 52),
    (3, 61),
    (4, 69),
    (5, 78),
    (6, 84),
    (7, 93),
  ];
  final dataText = data.map((p) => '(${p.$1}, ${p.$2})').join(', ');
  final scored80 = data.where((p) => p.$2 >= 80).length;
  out.add(make(
    'A scatter plot shows hours of study and test score: $dataText. The points climb steadily to the right. How many students scored 80 or more?',
    scored80.toDouble(),
    [
      'Count the pairs with a second number of 80 or more: ${data.where((p) => p.$2 >= 80).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
      'That is $scored80 students.',
    ],
    'The second number in each pair is the score.',
  ));
  final diff = data.last.$2 - data.first.$2;
  out.add(make(
    'Using the same data: $dataText. What is the increase in score from the student with 0 hours to the student with 7 hours?',
    diff.toDouble(),
    [
      'The score at 0 hours is ${data.first.$2} and at 7 hours is ${data.last.$2}.',
      'Subtract: ${data.last.$2} $minus ${data.first.$2} = $diff.',
      'The increase is $diff.',
    ],
    'Match the hours to their scores, then subtract.',
  ));
  final at5 = data.firstWhere((p) => p.$1 == 5);
  out.add(make(
    'Using the same data: $dataText. What score did the student with 5 hours of study get?',
    at5.$2.toDouble(),
    [
      'Find the pair starting with 5: (${at5.$1}, ${at5.$2}).',
      'The score is ${at5.$2}.',
    ],
    'Find the pair whose first number is 5.',
  ));
  final below50 = data.where((p) => p.$2 < 50).length;
  out.add(make(
    'Using the same data: $dataText. How many students scored below 50?',
    below50.toDouble(),
    [
      'Count the pairs with a second number below 50: ${data.where((p) => p.$2 < 50).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
      'That is $below50 students.',
    ],
    'Count pairs with a small second number.',
  ));
  // Inverse predictions: (m, b, y), find x.
  const inverse = [
    (4, 20, 52),
    (5, 10, 60),
  ];
  for (final (m, b, y) in inverse) {
    final x = (y - b) ~/ m;
    out.add(make(
      'A line of best fit is y = ${_lineEq(m, b)}. What x value gives a predicted y of $y?',
      x.toDouble(),
      [
        'Set y = $y in the line: ${_term(m, 'x')} ${b >= 0 ? '+' : minus} ${b.abs()} = $y.',
        'Undo the constant: ${_term(m, 'x')} = ${y - b}. Divide by $m: x = $x.',
        'The x value is $x.',
      ],
      'Put the y value in and solve the equation for x.',
    ));
  }
  // Reading the line itself.
  const slopeLine = (6, 25);
  out.add(make(
    'The line of best fit for a scatter plot is y = ${_lineEq(slopeLine.$1, slopeLine.$2)}. What is the slope of this line?',
    slopeLine.$1.toDouble(),
    [
      'In y = mx + b form, the slope is the number multiplying x.',
      'The slope is ${slopeLine.$1}.',
    ],
    'The slope is the number in front of x.',
  ));
  const startLine = (3, 48);
  out.add(make(
    'The line of best fit for a scatter plot is y = ${_lineEq(startLine.$1, startLine.$2)}. What is the predicted y value when x = 0?',
    startLine.$2.toDouble(),
    [
      'When x = 0, only the constant term is left: y = ${_n(startLine.$2)}.',
      'The predicted value at x = 0 is ${startLine.$2}.',
    ],
    'Put x = 0 into the line.',
  ));
  return out;
}

List<MathExercise> _pytMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9pyt$counter',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Pythagorean theorem and 3D problems',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'x9pyt$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // Plain triangles: (a, b, c, kind).
  const triples = [
    (7, 24, 25, 'hyp'),
    (10, 24, 26, 'leg'),
    (30, 40, 50, 'hyp'),
  ];
  for (final (a, b, c, kind) in triples) {
    if (kind == 'hyp') {
      out.add(make(
        'A right triangle has legs $a cm and $b cm. What is the hypotenuse, in cm?',
        c.toDouble(),
        [
          'Square the legs: ${a * a} and ${b * b}.',
          'Add: ${a * a} + ${b * b} = ${c * c}.',
          'Square root: the hypotenuse is $c cm.',
        ],
        'Add the squares of the legs for the hypotenuse.',
      ));
    } else {
      out.add(make(
        'A right triangle has hypotenuse $c cm and one leg $a cm. What is the other leg, in cm?',
        b.toDouble(),
        [
          'Square the hypotenuse and the known leg: ${c * c} and ${a * a}.',
          'Subtract: ${c * c} $minus ${a * a} = ${b * b}.',
          'Square root: the other leg is $b cm.',
        ],
        'Subtract the squares when a leg is missing.',
      ));
    }
  }
  // Space diagonals: (l, w, h, diagonal).
  const boxes = [
    (6, 8, 24, 26),
    (5, 10, 10, 15),
  ];
  for (final (l, w, h, diag) in boxes) {
    out.add(make(
      'A rectangular box is $l cm by $w cm by $h cm. What is the length of the longest straight line inside the box, from one corner to the opposite corner, in cm?',
      diag.toDouble(),
      [
        'Square all three edges: ${l * l}, ${w * w}, and ${h * h}.',
        'Add them: ${l * l} + ${w * w} + ${h * h} = ${diag * diag}.',
        'Square root: the longest line is $diag cm.',
      ],
      'In 3D, square and add all three edges, then take the square root.',
    ));
  }
  // Ladder stories: (ladder, foot distance, height reached).
  const ladders = [
    (13, 5, 12),
    (17, 8, 15),
    (25, 7, 24),
  ];
  for (final (ladder, foot, height) in ladders) {
    out.add(make(
      'A ladder $ladder m long leans against a wall. Its foot is $foot m from the wall. How high up the wall does the ladder reach, in m?',
      height.toDouble(),
      [
        'The ladder is the hypotenuse: square it and the foot distance: ${ladder * ladder} and ${foot * foot}.',
        'Subtract: ${ladder * ladder} $minus ${foot * foot} = ${height * height}.',
        'Square root: the ladder reaches $height m up the wall.',
      ],
      'The ladder is the hypotenuse, so subtract the squares.',
    ));
  }
  // Rectangle diagonals: (width, height, diagonal).
  const fields = [
    (9, 40, 41),
    (12, 35, 37),
  ];
  for (final (w, h, diag) in fields) {
    out.add(make(
      'A rectangular field is $w m wide and $h m long. How long is the diagonal path across the field, in m?',
      diag.toDouble(),
      [
        'The diagonal is the hypotenuse of a right triangle with legs $w and $h.',
        'Square and add: ${w * w} + ${h * h} = ${diag * diag}.',
        'Square root: the diagonal path is $diag m.',
      ],
      'The diagonal splits the rectangle into two right triangles.',
    ));
  }
  // Walking distance stories: (east, north, straight line distance).
  const walks = [
    (6, 8, 10),
    (5, 12, 13),
  ];
  for (final (east, north, dist) in walks) {
    out.add(make(
      'A hiker walks $east km east and then $north km north. How far is the hiker from the starting point, in km?',
      dist.toDouble(),
      [
        'The two walks form the legs of a right triangle.',
        'Square and add: ${east * east} + ${north * north} = ${dist * dist}.',
        'Square root: the hiker is $dist km from the start.',
      ],
      'East and north are perpendicular, so the direct distance is a hypotenuse.',
    ));
  }
  return out;
}

List<MathExercise> _volMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9vol$counter',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Volume and surface area',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [5, -5, 10, -10, 25], 'x9vol$counter'),
      steps: steps,
      hint: hint,
    );
  }

  const cylR = 4, cylH = 8;
  final cylV = 3.14 * cylR * cylR * cylH;
  out.add(make(
    'A cylinder has radius $cylR cm and height $cylH cm. Using 3.14 for pi, what is its volume, in cubic cm?',
    cylV,
    [
      'Volume is pi times radius squared times height.',
      '3.14 × ${cylR * cylR} × $cylH = ${_n(cylV)}.',
      'The volume is ${_n(cylV)} cubic cm.',
    ],
    'Base area times height.',
  ));
  const coneR = 6, coneH = 5;
  final coneV = 3.14 * coneR * coneR * coneH / 3;
  out.add(make(
    'A cone has radius $coneR cm and height $coneH cm. Using 3.14 for pi, what is its volume, in cubic cm?',
    coneV,
    [
      'Volume of a cone is one third of pi times radius squared times height.',
      '3.14 × ${coneR * coneR} × $coneH ÷ 3 = ${_n(coneV)}.',
      'The volume is ${_n(coneV)} cubic cm.',
    ],
    'A cone holds one third of the matching cylinder.',
  ));
  const sphR = 2;
  final sphV = 4 * 3.14 * sphR * sphR * sphR / 3;
  out.add(make(
    'A sphere has radius $sphR cm. Using 3.14 for pi, what is its volume, in cubic cm? Round your answer to two decimal places.',
    sphV,
    [
      'Volume of a sphere is 4/3 times pi times radius cubed.',
      '4 × 3.14 × ${sphR * sphR * sphR} ÷ 3 ≈ ${_n(sphV)}.',
      'The volume is ${_n(sphV)} cubic cm.',
    ],
    'Cube the radius first.',
  ));
  // Cubes: a new shape for this topic.
  const cubeVolSide = 7;
  final cubeVol = cubeVolSide * cubeVolSide * cubeVolSide;
  out.add(make(
    'A cube has side length $cubeVolSide cm. What is its volume, in cubic cm?',
    cubeVol.toDouble(),
    [
      'Volume of a cube is side × side × side.',
      '$cubeVolSide × $cubeVolSide × $cubeVolSide = $cubeVol.',
      'The volume is $cubeVol cubic cm.',
    ],
    'All three edges of a cube are the same.',
  ));
  const cubeSaSide = 5;
  final cubeSa = 6 * cubeSaSide * cubeSaSide;
  out.add(make(
    'A cube has side length $cubeSaSide cm. What is its surface area, in square cm?',
    cubeSa.toDouble(),
    [
      'Each face has area $cubeSaSide × $cubeSaSide = ${cubeSaSide * cubeSaSide}.',
      'A cube has 6 faces: 6 × ${cubeSaSide * cubeSaSide} = $cubeSa.',
      'The surface area is $cubeSa square cm.',
    ],
    'Work out one face, then multiply by 6 faces.',
  ));
  // Rectangular prism surface areas: (l, w, h).
  const prisms = [
    (3, 4, 5),
    (6, 2, 4),
  ];
  for (final (l, w, h) in prisms) {
    final sa = 2 * (l * w + l * h + w * h);
    out.add(make(
      'A rectangular prism is $l cm by $w cm by $h cm. What is its surface area, in square cm?',
      sa.toDouble(),
      [
        'The three different faces have areas ${l * w}, ${l * h}, and ${w * h}.',
        'Each face appears twice: 2 × (${l * w} + ${l * h} + ${w * h}) = $sa.',
        'The surface area is $sa square cm.',
      ],
      'Find the three face areas, add them, and double the total.',
    ));
  }
  const pyrS = 12, pyrH = 6;
  final pyrV = pyrS * pyrS * pyrH / 3;
  out.add(make(
    'A square based pyramid has base side $pyrS cm and height $pyrH cm. What is its volume, in cubic cm?',
    pyrV,
    [
      'Base area: $pyrS × $pyrS = ${pyrS * pyrS}.',
      'Volume is one third of base area times height: ${pyrS * pyrS} × $pyrH ÷ 3 = ${_n(pyrV)}.',
      'The volume is ${_n(pyrV)} cubic cm.',
    ],
    'A pyramid holds one third of the matching prism.',
  ));
  const scR = 3, scH = 7;
  final scSide = 2 * 3.14 * scR * scH;
  final scCaps = 2 * 3.14 * scR * scR;
  final scTotal = scSide + scCaps;
  out.add(make(
    'A closed cylinder has radius $scR cm and height $scH cm. Using 3.14 for pi, what is its surface area, in square cm?',
    scTotal,
    [
      'Curved side: 2 × 3.14 × $scR × $scH = ${_n(scSide)}.',
      'Two caps: 2 × 3.14 × ${scR * scR} = ${_n(scCaps)}.',
      'Add: ${_n(scSide)} + ${_n(scCaps)} = ${_n(scTotal)}.',
      'The surface area is ${_n(scTotal)} square cm.',
    ],
    'Add the curved side and both caps.',
  ));
  return out;
}

List<MathExercise> _angMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9ang$counter',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Angle properties',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [5, -5, 10, -10, 15], 'x9ang$counter'),
      steps: steps,
      hint: hint,
    );
  }

  const third = [(72, 48), (29, 117)];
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
  const extA = 63, extB = 57;
  final extAns = extA + extB;
  out.add(make(
    'An exterior angle of a triangle sits at a corner whose two opposite interior angles are $extA degrees and $extB degrees. What is the exterior angle, in degrees?',
    extAns.toDouble(),
    [
      'An exterior angle equals the sum of the two opposite interior angles.',
      '$extA + $extB = $extAns.',
      'The exterior angle is $extAns degrees.',
    ],
    'Add the two far interior angles.',
  ));
  const vertex = 118;
  final baseAns = (180 - vertex) ~/ 2;
  out.add(make(
    'An isosceles triangle has a vertex angle of $vertex degrees. What is each base angle, in degrees?',
    baseAns.toDouble(),
    [
      'The base angles are equal, and all three angles add to 180.',
      '180 $minus $vertex = ${180 - vertex}, shared equally: ${180 - vertex} ÷ 2 = $baseAns.',
      'Each base angle is $baseAns degrees.',
    ],
    'Subtract the vertex angle, then halve what is left.',
  ));
  const polySides = 8;
  final polySum = (polySides - 2) * 180;
  out.add(make(
    'What is the sum of the interior angles of a polygon with $polySides sides, in degrees?',
    polySum.toDouble(),
    [
      'The sum is (number of sides $minus 2) × 180.',
      '($polySides $minus 2) × 180 = $polySum.',
      'The sum is $polySum degrees.',
    ],
    'Each extra side adds another 180 degrees.',
  ));
  const regSides = 12;
  final regExt = 360 ~/ regSides;
  out.add(make(
    'What is the size of one exterior angle of a regular polygon with $regSides sides, in degrees?',
    regExt.toDouble(),
    [
      'Exterior angles of any polygon add to 360 degrees.',
      'In a regular polygon they are all equal: 360 ÷ $regSides = $regExt.',
      'One exterior angle is $regExt degrees.',
    ],
    'Share 360 equally among the sides.',
  ));
  // Interior angle of a regular polygon: a new form for this topic.
  const regIntSides = [6, 5];
  for (final nSides in regIntSides) {
    final sum = (nSides - 2) * 180;
    final each = sum ~/ nSides;
    out.add(make(
      'What is the size of one interior angle of a regular polygon with $nSides sides, in degrees?',
      each.toDouble(),
      [
        'The interior angles add to ($nSides $minus 2) × 180 = $sum degrees.',
        'In a regular polygon they are all equal: $sum ÷ $nSides = $each.',
        'One interior angle is $each degrees.',
      ],
      'Find the total first, then share it equally.',
    ));
  }
  // Supplementary and complementary angles.
  const supp = 123;
  final suppAns = 180 - supp;
  out.add(make(
    'Two angles are supplementary. One of them is $supp degrees. What is the other angle, in degrees?',
    suppAns.toDouble(),
    [
      'Supplementary angles add to 180 degrees.',
      '180 $minus $supp = $suppAns.',
      'The other angle is $suppAns degrees.',
    ],
    'Supplementary pairs add to 180.',
  ));
  const comp = 38;
  final compAns = 90 - comp;
  out.add(make(
    'Two angles are complementary. One of them is $comp degrees. What is the other angle, in degrees?',
    compAns.toDouble(),
    [
      'Complementary angles add to 90 degrees.',
      '90 $minus $comp = $compAns.',
      'The other angle is $compAns degrees.',
    ],
    'Complementary pairs add to 90.',
  ));
  return out;
}

List<MathExercise> _shpMore() {
  // (question, answer, distractors, work step, hint)
  const items = [
    (
      'What is a quadrilateral with two pairs of adjacent equal sides called?',
      'Kite',
      ['Trapezoid', 'Rhombus', 'Parallelogram'],
      'The equal sides sit next to each other in two pairs, which defines a kite.',
      'Adjacent means the equal sides touch each other.',
    ),
    (
      'What is the size of each angle in an equilateral triangle, in degrees?',
      '60 degrees',
      ['90 degrees', '45 degrees', '180 degrees'],
      'The angles add to 180 degrees and all three are equal: 180 ÷ 3 = 60.',
      'Share 180 equally among the three equal angles.',
    ),
    (
      'What is a triangle with no equal sides called?',
      'Scalene triangle',
      ['Isosceles triangle', 'Equilateral triangle', 'Right triangle'],
      'No equal sides is the defining feature of a scalene triangle.',
      'Think about how many sides are equal: none.',
    ),
    (
      'Which statement is always true about a rectangle?',
      'Opposite sides are equal and parallel',
      [
        'All four sides are equal',
        'The diagonals are perpendicular',
        'It has exactly one pair of parallel sides'
      ],
      'A rectangle has both pairs of opposite sides equal and parallel, with four right angles.',
      'Start from the definition.',
    ),
    (
      'Which statement is always true about the diagonals of a parallelogram?',
      'They bisect each other',
      [
        'They are equal in length',
        'They are perpendicular',
        'They are the same length as the sides'
      ],
      'In any parallelogram, each diagonal cuts the other into two equal parts.',
      'Bisect means cut into two equal parts.',
    ),
    (
      'How many pairs of parallel sides does a trapezoid have?',
      'Exactly one pair',
      ['Two pairs', 'No pairs', 'Three pairs'],
      'A trapezoid is defined by exactly one pair of parallel sides.',
      'Count the parallel pairs.',
    ),
    (
      'A triangle has angles of 90 degrees, 60 degrees, and 30 degrees, and all of its sides have different lengths. What is it called?',
      'Right scalene triangle',
      ['Equilateral triangle', 'Right isosceles triangle', 'Obtuse triangle'],
      'It has a right angle, so it is a right triangle, and no equal sides, so it is scalene.',
      'Both clues count.',
    ),
    (
      'What do we call a parallelogram with four equal sides?',
      'Rhombus',
      ['Rectangle', 'Kite', 'Trapezoid'],
      'A parallelogram with four equal sides is a rhombus.',
      'Equal sides on a parallelogram give it a special name.',
    ),
    (
      'What is the sum of the interior angles of any triangle, in degrees?',
      '180 degrees',
      ['90 degrees', '360 degrees', '270 degrees'],
      'The three interior angles of any triangle always add to 180 degrees.',
      'It is half of the quadrilateral total.',
    ),
    (
      'Which statement is always true about an isosceles triangle?',
      'At least two of its angles are equal',
      [
        'All three sides are equal',
        'It has a right angle',
        'Its diagonals bisect each other'
      ],
      'The angles opposite the equal sides of an isosceles triangle are equal.',
      'Equal sides come with equal angles.',
    ),
    (
      'A quadrilateral has both pairs of opposite angles equal. Which shape is it always a member of?',
      'Parallelogram',
      ['Kite', 'Trapezoid', 'Scalene triangle'],
      'Equal opposite angles in both pairs is a property every parallelogram has, and it guarantees the shape is one.',
      'Think of the shape family with parallel opposite sides.',
    ),
    (
      'What is a regular quadrilateral called?',
      'Square',
      ['Rhombus', 'Rectangle', 'Kite'],
      'A regular quadrilateral has all sides and all angles equal, which is a square.',
      'Regular means every side and every angle matches.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'x9shp${i + 1}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Properties of triangles and quadrilaterals',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'x9shp${i + 1}'),
        steps: [
          items[i].$4,
          'The answer is ${items[i].$2}.',
        ],
        hint: items[i].$5,
      ),
  ];
}

List<MathExercise> _intMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9int$counter',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Simple and compound interest',
      question: question,
      answerValue: answer,
      answerText: '\$${_n(answer)}',
      options: numOptions(answer, [10, -10, 25, -25, 50], 'x9int$counter')
          .map((o) => '\$$o')
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  // Simple interest with new operands: (principal, rate percent, years).
  const simple = [
    (1800, 6.0, 3),
    (2500, 4.0, 5),
  ];
  for (final (p, r, t) in simple) {
    final interest = p * r * t / 100;
    out.add(make(
      'An investment of \$$p earns ${_n(r)}% simple interest per year for $t years. How much interest is earned, in dollars?',
      interest,
      [
        'Simple interest: I = P × r × t.',
        'I = $p × ${_dec(r / 100)} × $t = ${_n(interest)}.',
        'The interest earned is \$${_n(interest)}.',
      ],
      'Simple interest pays only on the starting amount.',
    ));
  }
  // Compound interest with new operands: (principal, rate, years, interest only).
  const compound = [
    (1500, 10.0, 2, false),
    (4000, 5.0, 2, true),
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
    out.add(make(
      interestOnly
          ? 'An investment of \$$p earns ${_n(r)}% compound interest per year for $t years. How much interest is earned, in dollars?'
          : 'An investment of \$$p earns ${_n(r)}% compound interest per year for $t years. What is it worth at the end, in dollars?',
      answer,
      [
        'Compound interest pays interest on the growing amount each year.',
        ...yearSteps,
        if (interestOnly)
          'Interest earned: ${_n(amount)} $minus $p = ${_n(interest)}.',
        interestOnly
            ? 'The interest earned is \$${_n(answer)}.'
            : 'The final value is \$${_n(answer)}.',
      ],
      'Grow the amount year by year, multiplying by 1 plus the rate each time.',
    ));
  }
  // Simple interest final balance: a new ask for this topic.
  const balances = [
    (2000, 3.0, 4),
    (1200, 5.0, 3),
    (3500, 2.0, 5),
  ];
  for (final (p, r, t) in balances) {
    final interest = p * r * t / 100;
    final balance = p + interest;
    out.add(make(
      'An account starts with \$$p and earns ${_n(r)}% simple interest per year for $t years. What is the final balance, in dollars?',
      balance,
      [
        'Interest: I = $p × ${_dec(r / 100)} × $t = ${_n(interest)}.',
        'Add the interest to the starting amount: $p + ${_n(interest)} = ${_n(balance)}.',
        'The final balance is \$${_n(balance)}.',
      ],
      'Balance is principal plus interest.',
    ));
  }
  // Missing principal: (interest, rate percent, years).
  const principals = [
    (360.0, 6.0, 3),
    (450.0, 5.0, 3),
  ];
  for (final (interest, r, t) in principals) {
    final principal = interest / (r / 100 * t);
    out.add(make(
      'Simple interest of \$${_n(interest)} is earned at ${_n(r)}% per year over $t years. What was the starting amount, in dollars?',
      principal,
      [
        'Rearrange I = P × r × t to get P = I ÷ (r × t).',
        'P = ${_n(interest)} ÷ ${_dec(r / 100 * t)} = ${_n(principal)}.',
        'The starting amount was \$${_n(principal)}.',
      ],
      'Work the interest formula backwards.',
    ));
  }
  // Missing time: (principal, rate percent, interest).
  const times = [
    (1000, 4.0, 200.0),
    (2000, 5.0, 300.0),
  ];
  for (final (p, r, interest) in times) {
    final years = interest / (p * r / 100);
    counter++;
    out.add(drill(
      id: 'x9int$counter',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Simple and compound interest',
      question:
          'An investment of \$$p earns ${_n(r)}% simple interest per year. How many years does it take to earn \$${_n(interest)} of interest?',
      answerValue: years,
      options: numOptions(years, [1, -1, 2, -2, 3], 'x9int$counter'),
      steps: [
        'Interest per year: $p × ${_dec(r / 100)} = ${_n(p * r / 100)}.',
        'Divide the target interest by the yearly interest: ${_n(interest)} ÷ ${_n(p * r / 100)} = ${_n(years)}.',
        'It takes ${_n(years)} years.',
      ],
      hint: 'Find the interest earned in one year first.',
    ));
  }
  // Compound interest in a bank account story.
  const storyP = 2500, storyR = 4.0;
  final storyAfter1 = storyP * (1 + storyR / 100);
  final storyAfter2 = storyAfter1 * (1 + storyR / 100);
  out.add(make(
    'A bank account starts with \$$storyP and earns ${_n(storyR)}% compound interest each year. What is the balance after 2 years, in dollars?',
    storyAfter2,
    [
      'After year 1: $storyP × ${_n(1 + storyR / 100)} = ${_n(storyAfter1)}.',
      'After year 2: ${_n(storyAfter1)} × ${_n(1 + storyR / 100)} = ${_n(storyAfter2)}.',
      'The balance after 2 years is \$${_n(storyAfter2)}.',
    ],
    'Grow the balance year by year.',
  ));
  return out;
}

List<MathExercise> _budMore() {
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
      id: 'x9bud$counter',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Percent change and budgeting',
      question: question,
      answerValue: answer,
      answerText: '\$${_n(answer)}',
      options: numOptions(answer, [delta, -delta, 2 * delta, -2 * delta, 5 * delta], 'x9bud$counter')
          .map((o) => '\$$o')
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  const up = [(900, 20.0), (60000, 5.0)];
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
  const down = [(45000, 10.0), (250, 40.0)];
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
  const slices = [
    (4200, 25.0, 'transport'),
    (3100, 20.0, 'savings'),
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
  // Reverse budgeting: a slice amount and its percent give the income.
  const reverse = [
    (1050.0, 35.0, 'Rent'),
    (480.0, 15.0, 'Savings'),
  ];
  for (final (amount, pct, label) in reverse) {
    final income = amount / (pct / 100);
    out.add(make(
      '$label of \$${_n(amount)} per month is ${_n(pct)}% of a monthly income. What is the monthly income, in dollars?',
      income,
      [
        'The slice is ${_dec(pct / 100)} of the income, so divide: ${_n(amount)} ÷ ${_dec(pct / 100)} = ${_n(income)}.',
        'The monthly income is \$${_n(income)}.',
      ],
      'A known slice and its percent let you divide back to the whole.',
    ));
  }
  // The dollar size of a percent change only.
  const changeAmt = (800, 15.0);
  final changeVal = changeAmt.$1 * changeAmt.$2 / 100;
  out.add(make(
    'A bike worth \$${changeAmt.$1} increases in value by ${_n(changeAmt.$2)}%. By how many dollars does its value increase?',
    changeVal,
    [
      'The increase is ${_n(changeAmt.$2)}% of ${changeAmt.$1}: ${_dec(changeAmt.$2 / 100)} × ${changeAmt.$1} = ${_n(changeVal)}.',
      'The value increases by \$${_n(changeVal)}.',
    ],
    'This time only the change amount is asked for, not the new value.',
  ));
  // Budget leftover story.
  const storyIncome = 3600, storyRent = 1400, storyOther = 1750;
  final storyLeft = storyIncome - storyRent - storyOther;
  out.add(make(
    'A monthly income is \$$storyIncome. Rent is \$$storyRent and all other costs total \$$storyOther. How much money is left at the end of the month, in dollars?',
    storyLeft.toDouble(),
    [
      'Total spending: $storyRent + $storyOther = ${storyRent + storyOther}.',
      'Subtract from the income: $storyIncome $minus ${storyRent + storyOther} = $storyLeft.',
      'The amount left is \$${_n(storyLeft)}.',
    ],
    'Total the spending first, then subtract it from the income.',
  ));
  return out;
}

List<MathExercise> _eqaoMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, String? answerText,
      List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'x9eqao$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'EQAO style mixed review',
      question: question,
      answerValue: answer,
      answerText: answerText,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'x9eqao$counter')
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

  final expVal = _ipow(3, 8 - 5);
  out.add(make(
    'What is the value of 3^8 ÷ 3^5?',
    expVal.toDouble(),
    null,
    [
      'Subtract the exponents: 8 $minus 5 = 3.',
      '3^3 = $expVal.',
      'The value is $expVal.',
    ],
    'Same base, dividing: subtract the exponents.',
  ));
  const brA = 2, brB = 4, brX = 5;
  final brC = brA * (brX + brB);
  out.add(make(
    'Solve: $brA(x + $brB) = $brC. What is x?',
    brX.toDouble(),
    null,
    [
      'Divide both sides by $brA: x + $brB = ${brC ~/ brA}.',
      'Subtract $brB: x = $brX.',
    ],
    'Undo the bracket by dividing first.',
  ));
  const riseOld = 40, riseNew = 50;
  final risePct = (riseNew - riseOld) / riseOld * 100;
  out.add(make(
    'A price rises from \$$riseOld to \$$riseNew. What is the percent increase?',
    risePct,
    '${_n(risePct)}%',
    [
      'Change: $riseNew $minus $riseOld = ${riseNew - riseOld}.',
      'Divide by the starting price and multiply by 100: ${riseNew - riseOld} ÷ $riseOld × 100 = ${_n(risePct)}.',
      'The percent increase is ${_n(risePct)}%.',
    ],
    'Compare the change to the starting price.',
  ));
  const coneR2 = 3, coneH2 = 6;
  final coneVol = 3.14 * coneR2 * coneR2 * coneH2 / 3;
  out.add(make(
    'A cone has radius $coneR2 cm and height $coneH2 cm. Using 3.14 for pi, what is its volume, in cubic cm?',
    coneVol,
    null,
    [
      'Volume of a cone is one third of pi times radius squared times height.',
      '3.14 × ${coneR2 * coneR2} × $coneH2 ÷ 3 = ${_n(coneVol)}.',
      'The volume is ${_n(coneVol)} cubic cm.',
    ],
    'A cone holds one third of the matching cylinder.',
  ));
  const medData = [8, 11, 14, 17, 20, 23];
  final medVal = (medData[2] + medData[3]) / 2;
  out.add(make(
    'What is the median of ${medData.join(', ')}?',
    medVal,
    null,
    [
      'The values are already in order, and there are ${medData.length} of them.',
      'Average the two middle values: (${medData[2]} + ${medData[3]}) ÷ 2 = ${_n(medVal)}.',
      'The median is ${_n(medVal)}.',
    ],
    'With an even count, average the two middle values.',
  ));
  const perpNum = 4, perpDen = 3;
  final perpAns = -perpDen / perpNum;
  out.add(make(
    'What is the slope of a line perpendicular to a line with slope $perpNum/$perpDen?',
    perpAns,
    null,
    [
      'Perpendicular slopes are negative reciprocals: flip the fraction and change the sign.',
      'The negative reciprocal of $perpNum/$perpDen is ${_n(perpAns)}.',
      'The slope is ${_n(perpAns)}.',
    ],
    'Flip the slope and change its sign.',
  ));
  const octSides = 8;
  final octExt = 360 ~/ octSides;
  out.add(make(
    'What is the size of one exterior angle of a regular polygon with $octSides sides, in degrees?',
    octExt.toDouble(),
    null,
    [
      'Exterior angles add to 360 degrees and are all equal in a regular polygon.',
      '360 ÷ $octSides = $octExt.',
      'One exterior angle is $octExt degrees.',
    ],
    'Share 360 equally among the sides.',
  ));
  const ciP = 2000, ciR = 5.0;
  final ciAfter1 = ciP * (1 + ciR / 100);
  final ciFinal = ciAfter1 * (1 + ciR / 100);
  out.add(make(
    'An investment of \$$ciP earns ${_n(ciR)}% compound interest per year. What is it worth after 2 years, in dollars?',
    ciFinal,
    '\$${_n(ciFinal)}',
    [
      'After year 1: $ciP × ${_n(1 + ciR / 100)} = ${_n(ciAfter1)}.',
      'After year 2: ${_n(ciAfter1)} × ${_n(1 + ciR / 100)} = ${_n(ciFinal)}.',
      'The investment is worth \$${_n(ciFinal)}.',
    ],
    'Grow the amount twice, once per year.',
  ));
  const ratA = 7.35, ratB = 2.6;
  final ratAns = ratA - ratB;
  out.add(make(
    'What is ${_n(ratA)} $minus ${_n(ratB)}?',
    ratAns,
    null,
    [
      'Line up the decimal points and subtract: ${_n(ratA)} $minus ${_n(ratB)} = ${_n(ratAns)}.',
      'The answer is ${_n(ratAns)}.',
    ],
    'Match the decimal places before subtracting.',
  ));
  const sysA1 = 2, sysB1 = 1, sysA2 = 1, sysB2 = 1;
  const sysX = 4, sysY = 5;
  final sysC1 = sysA1 * sysX + sysB1 * sysY;
  final sysC2 = sysA2 * sysX + sysB2 * sysY;
  out.add(make(
    'Solve the system: ${_twoVar(sysA1, 'x', sysB1, 'y')} = ${_n(sysC1)} and ${_twoVar(sysA2, 'x', sysB2, 'y')} = ${_n(sysC2)}. What is x?',
    sysX.toDouble(),
    null,
    [
      'Subtract the second equation from the first to remove y: ${_term(sysA1 - sysA2, 'x')} = ${_n(sysC1 - sysC2)}.',
      'So x = $sysX, and substituting back gives y = $sysY.',
      'x = $sysX.',
    ],
    'Elimination, then substitution.',
  ));
  return out;
}

List<MathExercise> _exlMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, List<String> steps,
      String hint) {
    counter++;
    return drill(
      id: 'x9exl$counter',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Exam readiness: linear relations',
      question: question,
      answerValue: answer,
      options: numOptions(answer, [1, -1, 2, -2, 5], 'x9exl$counter'),
      steps: steps,
      hint: hint,
    );
  }

  // From (m, b, ask, x1): rotating asks through two points.
  const lines = [
    (2, 9, 'slope', 2),
    (-4, 3, 'intercept', 1),
    (5, -4, 'yAt', 1),
    (-3, -6, 'xAt', 2),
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
  // Direct equation asks.
  const deM = 6, deB = -7, deX = 4;
  final deY = deM * deX + deB;
  out.add(make(
    'For the line y = ${_lineEq(deM, deB)}, what is y when x = $deX?',
    deY.toDouble(),
    [
      'Put x = $deX into the equation: y = $deM × $deX $minus ${deB.abs()}.',
      'y = ${_n(deY)}.',
    ],
    'Substitute the x value into the equation.',
  ));
  const de2M = -2, de2B = 11, de2Y = 3;
  final de2X = (de2Y - de2B) ~/ de2M;
  out.add(make(
    'For the line y = ${_lineEq(de2M, de2B)}, what is x when y = $de2Y?',
    de2X.toDouble(),
    [
      'Set y = $de2Y and solve: ${_term(de2M, 'x')} = ${_n(de2Y - de2B)}.',
      'Divide by ${_n(de2M)}: x = $de2X.',
    ],
    'Substitute the y value, then solve.',
  ));
  const de3M = 5, de3B = -9;
  out.add(make(
    'For the line y = ${_lineEq(de3M, de3B)}, what is its slope?',
    de3M.toDouble(),
    [
      'In y = mx + b form, the slope is the number multiplying x.',
      'The slope is $de3M.',
    ],
    'The slope is the number in front of x.',
  ));
  // From a table: (m, b, xAsk).
  const tables = [(4, 3, 10), (-2, 15, 7)];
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
  // One small system: (a1, b1, a2, b2, x, y).
  const sysT = (3, 1, 1, 2, 3, 2);
  final (sa1, sb1, sa2, sb2, sx, sy) = sysT;
  final sc1 = sa1 * sx + sb1 * sy;
  final sc2 = sa2 * sx + sb2 * sy;
  final sdet = sa1 * sb2 - sa2 * sb1;
  final srhs = sc1 * sb2 - sc2 * sb1;
  out.add(make(
    'Solve the system: ${_twoVar(sa1, 'x', sb1, 'y')} = ${_n(sc1)} and ${_twoVar(sa2, 'x', sb2, 'y')} = ${_n(sc2)}. What is y?',
    sy.toDouble(),
    [
      'Eliminate y: multiply the first equation by ${_n(sb2)} and the second by ${_n(sb1)}, then subtract.',
      'That gives ${_term(sdet, 'x')} = ${_n(srhs)}, so x = ${_n(sx)}.',
      'Substitute back: y = ${_n(sy)}.',
      'y = ${_n(sy)}.',
    ],
    'Elimination, then substitution.',
  ));
  return out;
}

List<MathExercise> _exnMore() {
  final out = <MathExercise>[];
  var counter = 0;
  MathExercise make(String question, double answer, String? answerText,
      List<String> steps, String hint) {
    counter++;
    return drill(
      id: 'x9exn$counter',
      grade: GradeLevel.nine,
      strand: Strand.number,
      topic: 'Exam readiness: number sense',
      question: question,
      answerValue: answer,
      answerText: answerText,
      options: numOptions(answer, [1, -1, 5, -5, 10], 'x9exn$counter')
          .map((o) => answerText != null && answerText.endsWith('%') ? '$o%' : o)
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  final p1 = _ipow(5, 3 + 1);
  out.add(make('What is the value of 5^3 × 5^1?', p1.toDouble(), null, [
    'Add the exponents: 3 + 1 = 4.',
    '5^4 = $p1.',
    'The value is $p1.',
  ], 'Add exponents when multiplying powers.'));
  final p2 = _ipow(2, 3 * 3);
  out.add(make('What is the value of (2^3)^3?', p2.toDouble(), null, [
    'Multiply the exponents: 3 × 3 = 9.',
    '2^9 = $p2.',
    'The value is $p2.',
  ], 'A power of a power means multiply exponents.'));
  final p3 = 1 / _ipow(10, 2);
  out.add(make('What is the value of 10^(${minus}2)?', p3, null, [
    'A negative exponent means reciprocal: 1/10^2.',
    '10^2 = 100, so the value is ${_n(p3)}.',
  ], 'Flip it into a fraction.'));
  final r1 = -6.25 + 3.5;
  out.add(make('What is ${_n(-6.25)} + 3.5?', r1, null, [
    'The numbers have different signs, so subtract the smaller size from the bigger: 6.25 $minus 3.5 = ${_n(r1.abs())}.',
    'The bigger size is negative, so the answer is ${_n(r1)}.',
  ], 'Different signs: subtract sizes and keep the bigger sign.'));
  final r2 = 9.6 / 1.6;
  out.add(make('What is 9.6 ÷ 1.6?', r2, null, [
    'Multiply both numbers by 10: 96 ÷ 16.',
    '96 ÷ 16 = ${_n(r2)}.',
    'The answer is ${_n(r2)}.',
  ], 'Clear the decimals first.'));
  final pc1 = 35 * 180 / 100;
  out.add(make('What is 35% of 180?', pc1, null, [
    'Write 35% as 0.35.',
    '0.35 × 180 = ${_n(pc1)}.',
    'The answer is ${_n(pc1)}.',
  ], 'Percent to decimal, then multiply.'));
  final pc2 = 60 / 75 * 100;
  out.add(make('What percent of 75 is 60?', pc2, '${_n(pc2)}%', [
    'Divide: 60 ÷ 75 = ${_n(60 / 75)}.',
    'Multiply by 100: ${_n(pc2)}%.',
  ], 'Part divided by whole, times 100.'));
  final s1 = 5.4 * _ipow(10, 3);
  out.add(make('What is 5.4 × 10^3 written as a standard number?', s1, null, [
    '10^3 = ${_ipow(10, 3)}.',
    '5.4 × ${_ipow(10, 3)} = ${_n(s1)}.',
    'The standard number is ${_n(s1)}.',
  ], 'The power moves the decimal point.'));
  const sciNum = 63000, sciExp = 4;
  out.add(make(
      'When $sciNum is written in scientific notation, what is the exponent of 10?',
      sciExp.toDouble(),
      null,
      [
        'The coefficient is 6.3, and the decimal point moves $sciExp places to make $sciNum.',
        'The exponent is $sciExp.',
      ],
      'Count how many places the decimal point moves.'));
  final o1 = (7 - 2) * _ipow(3, 2);
  out.add(make('What is the value of (7 $minus 2) × 3^2?', o1.toDouble(), null, [
    'Brackets first: 7 $minus 2 = 5. Exponents next: 3^2 = 9.',
    'Multiply: 5 × 9 = $o1.',
    'The value is $o1.',
  ], 'Follow BEDMAS: brackets, exponents, then multiply.'));
  return out;
}
