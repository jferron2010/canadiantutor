// Extra grade 12 drills, added so every grade 12 topic pool
// holds at least 22 distinct questions in at least 4 shapes.
// Ontario MHF4U, MCV4U, and MDM4U. Answers are computed in code
// from the operands, and every steps list ends by stating the
// answer, matching the rest of the content.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade12MoreDrills => [
      ..._endBehaviourMore(),
      ..._logEvalMore(),
      ..._evalPolyMore(),
      ..._examMore(),
      ..._logAppsMore(),
      ..._logLawsMore(),
      ..._ratesMore(),
      ..._solveExpMore(),
      ..._factorMore(),
      ..._expectedMore(),
      ..._meanSdMore(),
      ..._normalMore(),
      ..._permCombMore(),
      ..._probCountingMore(),
      ..._sinkingMore(),
      ..._powersMore(),
      ..._ampPeriodMore(),
      ..._specialAnglesMore(),
      ..._radiansMore(),
      ..._sinusoidMore(),
      ..._vectorsMore(),
    ];

String _si(int v) => v < 0 ? '$minus ${v.abs()}' : '$v';
String _term(int v) => v >= 0 ? '+ $v' : '$minus ${v.abs()}';
String _f(num v) => fmtNum(v.toDouble());
String _f4(num v) {
  final r = (v * 10000).round() / 10000;
  var s = r.toStringAsFixed(4);
  while (s.endsWith('0')) {
    s = s.substring(0, s.length - 1);
  }
  if (s.endsWith('.')) s = s.substring(0, s.length - 1);
  return s.replaceAll('-', minus);
}

double _rad(double deg) => deg * pi / 180;

int _fact(int n) {
  var out = 1;
  for (var k = 2; k <= n; k++) {
    out *= k;
  }
  return out;
}

int _nCr(int n, int r) => _fact(n) ~/ (_fact(r) * _fact(n - r));
int _nPr(int n, int r) => _fact(n) ~/ _fact(n - r);

const List<String> _sups = ['⁰', '¹', '²', '³', '⁴', '⁵', '⁶', '⁷', '⁸', '⁹'];
String _sup(int d) => _sups[d];

MathExercise _ex(
  String id,
  Strand strand,
  String topic,
  String question,
  double ans,
  List<String> steps,
  String hint, {
  List<double> deltas = const [1, -1, 2, -2, 10, -10],
}) {
  return drill(
    id: id,
    grade: GradeLevel.twelve,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: ans,
    options: numOptions(ans, deltas, id),
    steps: steps,
    hint: hint,
  );
}

MathExercise _mc(
  String id,
  Strand strand,
  String topic,
  String question,
  String ans,
  List<String> distractors,
  List<String> leadSteps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.twelve,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: 0,
    answerText: ans,
    options: strOptions(ans, distractors, id),
    steps: [...leadSteps, 'The correct choice is: $ans.'],
    hint: hint,
  );
}

String _poly12(int a, int deg, int c) =>
    '${_si(a)}x${_sup(deg)} ${_term(c)}';

// ----------------------------------------------------------------
// End behaviour of polynomials (multiple choice)
// ----------------------------------------------------------------
List<MathExercise> _endBehaviourMore() {
  final out = <MathExercise>[];
  var n = 0;
  // Shape: one end only, for a monomial style polynomial.
  for (final (a, deg, c, right) in [
    (4, 3, 2, true),
    (-2, 5, 7, true),
    (3, 4, -5, false),
    (-5, 2, 1, false),
    (2, 6, -3, true),
    (-1, 3, 9, false),
  ]) {
    n++;
    // Value sign at the asked end: sign of a times (side sign)^deg.
    final sideSign = right ? 1 : -1;
    var endSign = a > 0 ? 1 : -1;
    if (sideSign < 0 && deg.isOdd) endSign = -endSign;
    final ans = endSign > 0 ? 'y grows large positive' : 'y grows large negative';
    final other = endSign > 0 ? 'y grows large negative' : 'y grows large positive';
    out.add(_mc(
      'x12eb$n',
      Strand.algebra,
      'End behaviour of polynomials',
      'For f(x) = ${_poly12(a, deg, c)}, as x grows large ${right ? 'positive' : 'negative'}, what happens to y?',
      ans,
      [other, 'y approaches 0', 'y levels off at ${_si(c)}'],
      [
        'Only the leading term ${_si(a)}x${_sup(deg)} matters for end behaviour.',
        'Its degree is $deg and its coefficient is ${_si(a)}, which fixes the direction at this end.',
      ],
      'Look only at the highest power term.',
    ));
  }
  // Shape: both ends as a paired statement with fresh wording.
  for (final (a, deg, c) in [(2, 4, 3), (-3, 4, -2), (5, 5, 1), (-4, 3, 6)]) {
    n++;
    final even = deg.isEven;
    final up = a > 0;
    final String ans;
    if (even && up) {
      ans = 'Left end up and right end up';
    } else if (even) {
      ans = 'Left end down and right end down';
    } else if (up) {
      ans = 'Left end down and right end up';
    } else {
      ans = 'Left end up and right end down';
    }
    out.add(_mc(
      'x12eb$n',
      Strand.algebra,
      'End behaviour of polynomials',
      'Which pair describes both ends of the graph of f(x) = ${_poly12(a, deg, c)}?',
      ans,
      [
        'Left end up and right end up',
        'Left end down and right end down',
        'Left end down and right end up',
        'Left end up and right end down',
      ].where((s) => s != ans).toList(),
      [
        'The degree $deg is ${even ? 'even, so both ends point the same way' : 'odd, so the ends point opposite ways'}.',
        'The leading coefficient ${_si(a)} is ${up ? 'positive' : 'negative'}, which sets the direction of the right end.',
      ],
      'Even degree means same direction, odd degree means opposite.',
    ));
  }
  // Shape: error spotting.
  for (final (a, deg, c, claim) in [
    (3, 2, 4, 'Both ends grow large negative'),
    (-2, 3, 5, 'Both ends grow large positive'),
    (4, 5, -1, 'Both ends grow large positive'),
    (-6, 4, 2, 'The ends go in opposite directions'),
  ]) {
    n++;
    final even = deg.isEven;
    final up = a > 0;
    final String ans;
    if (even && up) {
      ans = 'Both ends grow large positive';
    } else if (even) {
      ans = 'Both ends grow large negative';
    } else if (up) {
      ans = 'As x grows large positive, y grows large positive; as x grows large negative, y grows large negative';
    } else {
      ans = 'As x grows large positive, y grows large negative; as x grows large negative, y grows large positive';
    }
    out.add(_mc(
      'x12eb$n',
      Strand.algebra,
      'End behaviour of polynomials',
      'A student claims the end behaviour of f(x) = ${_poly12(a, deg, c)} is: $claim. What is the end behaviour really?',
      ans,
      [
        'Both ends grow large positive',
        'Both ends grow large negative',
        'As x grows large positive, y grows large positive; as x grows large negative, y grows large negative',
        'As x grows large positive, y grows large negative; as x grows large negative, y grows large positive',
      ].where((s) => s != ans).toList(),
      [
        'Check the claim against the leading term ${_si(a)}x${_sup(deg)}.',
        'Degree $deg with leading coefficient ${_si(a)} gives the true end behaviour.',
      ],
      'Test the claim against the degree and the leading coefficient.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Evaluating logarithms
// ----------------------------------------------------------------
List<MathExercise> _logEvalMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12le$n', Strand.algebra, 'Evaluating logarithms', q, ans,
        steps, hint,
        deltas: const [1, -1, 2, -2, 3, -3]);
  }

  // Direct shape with fresh pairs.
  for (final (base, value) in [(2, 128), (3, 81), (10, 100), (5, 625)]) {
    final ans = (log(value) / log(base)).roundToDouble();
    out.add(make(
      'What is log base $base of $value?',
      ans,
      [
        'Ask: $base raised to what power gives $value?',
        '$base^${_f(ans)} = $value.',
        'So log base $base of $value is ${_f(ans)}.',
      ],
      'A logarithm is an exponent in disguise.',
    ));
  }
  // Inverse shape: name the exponent in words.
  for (final (base, value) in [(2, 16), (4, 32 * 2), (6, 216), (8, 512)]) {
    final ans = (log(value) / log(base)).roundToDouble();
    out.add(make(
      '$base raised to what power equals $value? Give the power.',
      ans,
      [
        'The power is the logarithm: log base $base of $value.',
        '$base^${_f(ans)} = $value.',
        'The power is ${_f(ans)}.',
      ],
      'Try small whole powers of the base.',
    ));
  }
  // Missing value shape: find the argument.
  for (final (base, k) in [(3, 4), (2, 9), (10, 5), (7, 3)]) {
    final ans = pow(base, k).toDouble();
    out.add(make(
      'Log base $base of a number equals ${_f(k.toDouble())}. What is the number?',
      ans,
      [
        'Rewrite the log statement as a power: the number equals $base^$k.',
        '$base^$k = ${_f(ans)}.',
        'The number is ${_f(ans)}.',
      ],
      'Turn the logarithm back into a power.',
    ));
  }
  // Comparison shape: difference of two logs.
  for (final (base, big, small) in [(2, 64, 8), (3, 243, 27)]) {
    final aBig = (log(big) / log(base)).roundToDouble();
    final aSmall = (log(small) / log(base)).roundToDouble();
    final ans = aBig - aSmall;
    out.add(make(
      'How much larger is log base $base of $big than log base $base of $small?',
      ans,
      [
        'Log base $base of $big is ${_f(aBig)} and log base $base of $small is ${_f(aSmall)}.',
        '${_f(aBig)} $minus ${_f(aSmall)} = ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'Evaluate each logarithm, then subtract.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Evaluating polynomials
// ----------------------------------------------------------------
List<MathExercise> _evalPolyMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12ep$n', Strand.algebra, 'Evaluating polynomials', q, ans,
        steps, hint);
  }

  // Direct shape, fresh coefficients. f(x) = a x cubed + b x squared + c x + d.
  for (final (a, b, c, d, x) in [
    (2, 1, -3, 4, 3),
    (1, -2, 5, -1, 2),
    (3, 0, 1, 6, 2),
    (1, 5, -2, 0, 3),
  ]) {
    final ans = (a * x * x * x + b * x * x + c * x + d).toDouble();
    out.add(make(
      'For f(x) = ${a}x³ ${_term(b)}x² ${_term(c)}x ${_term(d)}, what is f(${_si(x)})?',
      ans,
      [
        'Put ${_si(x)} in place of x. Powers first: ${_si(x)}² = ${x * x} and ${_si(x)}³ = ${x * x * x}.',
        'f(${_si(x)}) = ${a * x * x * x} ${_term(b * x * x)} ${_term(c * x)} ${_term(d)}.',
        'f(${_si(x)}) = ${_f(ans)}.',
      ],
      'Compute the powers before multiplying.',
    ));
  }
  // Missing coefficient shape: f(x) = x squared + c x + d, f(a) known, find c.
  for (final (d, a, c) in [(3, 2, 4), (-2, 3, 5), (7, 4, 2), (1, 5, 3)]) {
    final target = a * a + c * a + d;
    final ans = c.toDouble();
    out.add(make(
      'For f(x) = x² + cx ${_term(d)}, f(${_si(a)}) = ${_si(target)}. What is the value of c?',
      ans,
      [
        'Put x = ${_si(a)}: ${_si(a * a)} + ${_si(a)}c ${_term(d)} = ${_si(target)}.',
        'So ${_si(a)}c = ${_si(target - a * a - d)} and c = ${_si(target - a * a - d)} ÷ ${_si(a)}.',
        'The value of c is ${_f(ans)}.',
      ],
      'Substitute the known point, then solve for c.',
    ));
  }
  // Inverse shape: solve f(x) = target for a linear f.
  for (final (a, b, x) in [(3, 5, 4), (2, -7, 6), (5, 11, 3), (4, -9, 5)]) {
    final target = a * x + b;
    final ans = x.toDouble();
    out.add(make(
      'For f(x) = ${a}x ${_term(b)}, f(x) = ${_si(target)}. What is x?',
      ans,
      [
        'Set ${a}x ${_term(b)} = ${_si(target)}.',
        '${a}x = ${_si(target - b)}, so x = ${_si(target - b)} ÷ $a.',
        'x is ${_f(ans)}.',
      ],
      'Undo the operations in reverse order.',
    ));
  }
  // Comparison shape: gap between two values of one cubic.
  for (final (a, b, x1, x2) in [(1, 2, 1, 3), (2, -1, 2, 4)]) {
    double fv(int x) => (a * x * x * x + b * x).toDouble();
    final ans = fv(x2) - fv(x1);
    out.add(make(
      'For f(x) = ${a}x³ ${_term(b)}x, how much larger is f(${_si(x2)}) than f(${_si(x1)})?',
      ans,
      [
        'f(${_si(x1)}) = ${_f(fv(x1))} and f(${_si(x2)}) = ${_f(fv(x2))}.',
        '${_f(fv(x2))} $minus ${_f(fv(x1))} = ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'Evaluate at both inputs, then subtract.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Exam readiness: advanced functions
// ----------------------------------------------------------------
List<MathExercise> _examMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint,
      {List<double> deltas = const [1, -1, 2, -2, 3, -3]}) {
    n++;
    return _ex('x12ea$n', Strand.algebra,
        'Exam readiness: advanced functions', q, ans, steps, hint,
        deltas: deltas);
  }

  // Direct mixed review with fresh values.
  for (final (base, value) in [(2, 256), (4, 256)]) {
    final ans = (log(value) / log(base)).roundToDouble();
    out.add(make(
      'What is log base $base of $value?',
      ans,
      [
        '$base raised to the power ${_f(ans)} equals $value.',
        'So log base $base of $value is ${_f(ans)}.',
        'The answer is ${_f(ans)}.',
      ],
      'A logarithm answers: what exponent?',
    ));
  }
  for (final deg in [270.0, 315.0]) {
    final ans = deg * pi / 180;
    out.add(make(
      'Convert ${_f(deg)} degrees to radians, to two decimal places.',
      ans,
      [
        'Multiply by pi over 180.',
        '${_f(deg)} × pi ÷ 180 = ${_f(ans)}.',
        'The angle is ${_f(ans)} radians.',
      ],
      '180 degrees is pi radians.',
      deltas: const [0.5, -0.5, 1, -1, 0.25, -0.25],
    ));
  }
  // Missing value shape: solve an exponential equation.
  for (final (base, exp) in [(3, 5), (5, 4)]) {
    final target = pow(base, exp).toInt();
    final ans = exp.toDouble();
    out.add(make(
      'Solve $base^x = $target.',
      ans,
      [
        'Write $target as a power of $base: $target = $base^$exp.',
        'With equal bases, the exponents match.',
        'x is ${_f(ans)}.',
      ],
      'Get both sides to the same base.',
    ));
  }
  // Applied story shape: exponential growth evaluated.
  for (final (start, mult, t) in [(300, 3, 3), (50, 2, 6)]) {
    final ans = (start * pow(mult, t)).toDouble();
    out.add(make(
      'A culture starts with $start cells and multiplies by $mult each day. How many cells are there after $t days?',
      ans,
      [
        'The count is $start × $mult^$t.',
        '$mult^$t = ${_f(pow(mult, t))}, and $start × ${_f(pow(mult, t))} = ${_f(ans)}.',
        'There are ${_f(ans)} cells.',
      ],
      'Repeated multiplication is a power.',
      deltas: const [100, -100, 500, -500, 1000, -1000],
    ));
  }
  // Comparison shape: gap between two derivative values.
  for (final (a, x1, x2) in [(2, 1, 4), (3, 2, 5)]) {
    // f(x) = a x squared, derivative 2 a x.
    final d1 = 2 * a * x1;
    final d2 = 2 * a * x2;
    final ans = (d2 - d1).toDouble();
    out.add(make(
      'For f(x) = ${a}x², how much larger is the derivative at x = ${_si(x2)} than at x = ${_si(x1)}?',
      ans,
      [
        'The derivative is ${2 * a}x, giving ${_si(d1)} at x = ${_si(x1)} and ${_si(d2)} at x = ${_si(x2)}.',
        '${_si(d2)} $minus ${_si(d1)} = ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'Differentiate first, then evaluate both points.',
    ));
  }
  // Error spotting shape: a claimed average rate, corrected.
  for (final (a, x2, claim) in [(1, 3, 2), (2, 4, 6)]) {
    // f(x) = a x squared from 0 to x2: average rate is a times x2.
    final ans = (a * x2).toDouble();
    out.add(make(
      'A student says the average rate of change of f(x) = ${a}x² from x = 0 to x = ${_si(x2)} is ${_si(claim)}. What is the average rate of change really?',
      ans,
      [
        'f(0) = 0 and f(${_si(x2)}) = ${_si(a * x2 * x2)}.',
        'Average rate = ${_si(a * x2 * x2)} ÷ ${_si(x2)} = ${_f(ans)}.',
        'The average rate of change is ${_f(ans)}.',
      ],
      'Divide the change in y by the change in x.',
    ));
  }
  // Direct derivative shape with fresh values.
  for (final (b, x) in [(7, 3), (4, 6)]) {
    final ans = (2 * x + b).toDouble();
    out.add(make(
      'For f(x) = x² + ${b}x, what is the derivative at x = $x?',
      ans,
      [
        'The derivative is 2x + ${_si(b)}.',
        'At x = $x that is ${2 * x} + ${_si(b)} = ${_f(ans)}.',
        'The derivative is ${_f(ans)}.',
      ],
      'Differentiate, then substitute.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Logarithm applications
// ----------------------------------------------------------------
List<MathExercise> _logAppsMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint,
      {List<double> deltas = const [1, -1, 2, -2, 10, -10]}) {
    n++;
    return _ex('x12la$n', Strand.algebra, 'Logarithm applications', q, ans,
        steps, hint,
        deltas: deltas);
  }

  // Applied pH shape in new contexts.
  for (final (name, p) in [
    ('Orange juice', 4),
    ('Soap solution', 9),
    ('Rainwater', 6),
    ('Black coffee', 5),
  ]) {
    final ans = p.toDouble();
    out.add(make(
      '$name has a hydrogen ion concentration of 10^($minus$p) moles per litre. Using pH = $minus log of the concentration, what is its pH?',
      ans,
      [
        'pH = $minus log(10^($minus$p)).',
        'The log base 10 of 10^($minus$p) is ${_si(-p)}, and negating gives ${_f(ans)}.',
        'The pH is ${_f(ans)}.',
      ],
      'Log base 10 undoes the power of 10.',
      deltas: const [1, -1, 2, -2, 0.5, -0.5],
    ));
  }
  // Comparison shape: Richter gap as a multiple.
  for (final (big, small) in [(7, 4), (8, 5), (6, 2), (9, 6)]) {
    final ans = pow(10, big - small).toDouble();
    out.add(make(
      'How many times more intense is a magnitude $big earthquake than a magnitude $small earthquake, if each Richter step multiplies intensity by 10?',
      ans,
      [
        'The gap is $big $minus $small = ${big - small} steps.',
        'Each step multiplies by 10, so the multiple is 10^${big - small} = ${_f(ans)}.',
        'It is ${_f(ans)} times more intense.',
      ],
      'Subtract the magnitudes, then use that many factors of 10.',
      deltas: const [10, -10, 100, -100, 1000, -1000],
    ));
  }
  // Applied decibel shape: dB = 10 log of the intensity ratio.
  for (final ratio in [100, 10000, 1000000]) {
    final ans = 10 * (log(ratio) / log(10));
    out.add(make(
      'A sound is $ratio times as intense as the reference level. Using decibels = 10 × log base 10 of the intensity ratio, how many decibels is it?',
      ans,
      [
        'Log base 10 of $ratio is ${_f(log(ratio) / log(10))}.',
        'Multiply by 10: 10 × ${_f(log(ratio) / log(10))} = ${_f(ans)}.',
        'It is ${_f(ans)} decibels.',
      ],
      'A power of 10 has a whole number logarithm.',
      deltas: const [10, -10, 5, -5, 20, -20],
    ));
  }
  // Missing value shape: pH back to the exponent.
  for (final p in [3, 8, 2]) {
    final ans = (-p).toDouble();
    out.add(make(
      'A solution has pH ${_f(p.toDouble())}. Its hydrogen ion concentration is 10 raised to what power, in moles per litre?',
      ans,
      [
        'pH = $minus log of the concentration, so log of the concentration is ${_si(-p)}.',
        'The concentration is 10^(${_si(-p)}).',
        'The power is ${_f(ans)}.',
      ],
      'Negate the pH to get the exponent.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Logarithm laws
// ----------------------------------------------------------------
List<MathExercise> _logLawsMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12ll$n', Strand.algebra, 'Logarithm laws', q, ans, steps,
        hint,
        deltas: const [1, -1, 2, -2, 3, -3]);
  }

  // Difference shape: subtracting logs divides the values.
  for (final (base, x, y) in [(2, 64, 8), (3, 81, 9), (10, 10000, 100), (5, 625, 25)]) {
    final ans = (log(x ~/ y) / log(base)).roundToDouble();
    out.add(make(
      'What is log base $base of $x minus log base $base of $y?',
      ans,
      [
        'Subtracting logarithms with the same base means dividing the values: log base $base of ${x ~/ y}.',
        '$base^${_f(ans)} = ${x ~/ y}.',
        'The difference is ${_f(ans)}.',
      ],
      'The quotient law turns subtraction of logs into one log of a quotient.',
    ));
  }
  // Power law shape: a multiple of a log.
  for (final (base, v, k) in [(2, 8, 2), (3, 9, 3), (10, 10, 4), (5, 5, 3)]) {
    final ans = (k * log(v) / log(base)).roundToDouble();
    out.add(make(
      'What is $k × log base $base of $v?',
      ans,
      [
        'The power law moves the multiplier into the power: log base $base of $v^$k = log base $base of ${_f(pow(v, k))}.',
        '$base^${_f(ans)} = ${_f(pow(v, k))}.',
        'The value is ${_f(ans)}.',
      ],
      'A multiplier in front of a log becomes an exponent inside it.',
    ));
  }
  // Sum shape with fresh triples (existing shape, new values).
  for (final (base, x, y) in [(2, 8, 16), (7, 7, 49)]) {
    final ans = (log(x * y) / log(base)).roundToDouble();
    out.add(make(
      'What is log base $base of $x plus log base $base of $y?',
      ans,
      [
        'Adding logarithms with the same base means multiplying the values: log base $base of ${x * y}.',
        '$base^${_f(ans)} = ${x * y}.',
        'The sum is ${_f(ans)}.',
      ],
      'The product law turns addition of logs into one log of a product.',
    ));
  }
  // Missing value shape: one part of a sum is unknown.
  for (final (base, knownVal, total) in [(2, 8, 6), (3, 27, 5)]) {
    final knownLog = (log(knownVal) / log(base)).roundToDouble();
    final ans = total - knownLog;
    out.add(make(
      'Log base $base of a product equals ${_f(total.toDouble())}, and one factor contributes log base $base of $knownVal. What is the log value contributed by the other factor?',
      ans,
      [
        'Log base $base of $knownVal is ${_f(knownLog)}.',
        '${_f(total.toDouble())} $minus ${_f(knownLog)} = ${_f(ans)}.',
        'The other factor contributes ${_f(ans)}.',
      ],
      'The logs of the factors add to the log of the product.',
    ));
  }
  // Error spotting shape.
  for (final (base, x, y, claim) in [(2, 4, 4, 4), (10, 100, 100, 4)]) {
    final ans = (log(x * y) / log(base)).roundToDouble();
    out.add(make(
      'A student says log base $base of $x plus log base $base of $y equals ${_f(claim.toDouble())}, by adding the two values inside. What is the sum really?',
      ans,
      [
        'Adding logs means multiplying the values inside, giving log base $base of ${x * y}.',
        '$base^${_f(ans)} = ${x * y}.',
        'The sum is ${_f(ans)}.',
      ],
      'Logs add when the values multiply, not the other way round.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Rates of change and derivatives (needs 6 to reach 22; 8 added)
// ----------------------------------------------------------------
List<MathExercise> _ratesMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12rc$n', Strand.algebra, 'Rates of change and derivatives',
        q, ans, steps, hint,
        deltas: const [1, -1, 2, -2, 3, -3]);
  }

  // Applied story shape: position and velocity.
  for (final (a, b, t) in [(2, 3, 4), (1, 5, 3), (3, 2, 2)]) {
    // s(t) = a t squared + b t; velocity is 2 a t + b.
    final ans = (2 * a * t + b).toDouble();
    out.add(make(
      'A ball has position s(t) = ${a}t² ${_term(b)}t metres after t seconds. What is its velocity at t = ${_si(t)} seconds, in metres per second?',
      ans,
      [
        'Velocity is the derivative of position: s prime of t = ${2 * a}t ${_term(b)}.',
        'At t = ${_si(t)}: ${2 * a * t} ${_term(b)} = ${_f(ans)}.',
        'The velocity is ${_f(ans)} metres per second.',
      ],
      'Differentiate the position to get velocity.',
    ));
  }
  // Comparison shape: gap between two instantaneous rates.
  for (final (a, t1, t2) in [(1, 2, 5), (2, 1, 3)]) {
    // f(x) = a x cubed; derivative 3 a x squared.
    final d1 = 3 * a * t1 * t1;
    final d2 = 3 * a * t2 * t2;
    final ans = (d2 - d1).toDouble();
    out.add(make(
      'For f(x) = ${a}x³, how much larger is the instantaneous rate of change at x = ${_si(t2)} than at x = ${_si(t1)}?',
      ans,
      [
        'The derivative is ${3 * a}x², giving ${_si(d1)} at x = ${_si(t1)} and ${_si(d2)} at x = ${_si(t2)}.',
        '${_si(d2)} $minus ${_si(d1)} = ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'Instantaneous rate means the derivative at the point.',
    ));
  }
  // Error spotting shape.
  for (final (a, b, x0, claim) in [(2, 4, 3, 20), (1, -6, 2, 2), (3, 1, 1, 8)]) {
    // f(x) = a x squared + b x; derivative 2 a x + b.
    final ans = (2 * a * x0 + b).toDouble();
    out.add(make(
      'A student says the derivative of f(x) = ${a}x² ${_term(b)}x at x = ${_si(x0)} is ${_si(claim)}. What is the derivative really?',
      ans,
      [
        'Differentiate term by term: the derivative is ${2 * a}x ${_term(b)}.',
        'At x = ${_si(x0)}: ${2 * a * x0} ${_term(b)} = ${_f(ans)}.',
        'The derivative is ${_f(ans)}.',
      ],
      'Bring each exponent down and reduce it by one.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Solving exponential equations
// ----------------------------------------------------------------
List<MathExercise> _solveExpMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12se$n', Strand.algebra, 'Solving exponential equations', q,
        ans, steps, hint,
        deltas: const [1, -1, 2, -2, 3, -3]);
  }

  // Scaled exponent shape: base^(a x) = target.
  for (final (base, a, x) in [(2, 2, 3), (3, 2, 2), (5, 3, 1), (2, 3, 2)]) {
    final target = pow(base, a * x).toInt();
    final ans = x.toDouble();
    out.add(make(
      'Solve $base^(${a}x) = $target.',
      ans,
      [
        'Write the right side as a power of $base: $target = $base^${a * x}.',
        'With equal bases, ${a}x = ${a * x}, so x = ${a * x} ÷ $a.',
        'x = ${_f(ans)}.',
      ],
      'Get both sides to the same base, then divide by the coefficient of x.',
    ));
  }
  // Missing base shape: b^k = value, find b.
  for (final (b, k) in [(5, 3), (4, 3), (9, 2), (6, 2)]) {
    final target = pow(b, k).toInt();
    final ans = b.toDouble();
    out.add(make(
      'A number raised to the power $k gives $target. The number is a whole number. What is the number?',
      ans,
      [
        'Look for a whole number whose power $k is $target.',
        '${_f(ans)}^$k = $target.',
        'The number is ${_f(ans)}.',
      ],
      'Test small whole numbers raised to the given power.',
    ));
  }
  // Applied story shape: doubling count as an equation.
  for (final (start, hours) in [(100, 5), (250, 4), (40, 6)]) {
    final target = start * pow(2, hours).toInt();
    final ans = hours.toDouble();
    out.add(make(
      'A colony starts with $start bacteria and doubles every hour, so its count after t hours is $start × 2^t. After how many hours does the count reach ${_f(target.toDouble())}?',
      ans,
      [
        'Set $start × 2^t = ${_f(target.toDouble())}, so 2^t = ${_f(pow(2, hours))}.',
        'Write ${_f(pow(2, hours))} as a power of 2: 2^$hours.',
        't = ${_f(ans)} hours.',
      ],
      'Divide by the starting count first, then match powers of 2.',
    ));
  }
  // Negative exponent shape.
  for (final (base, x) in [(2, 3), (3, 2)]) {
    final target = pow(base, x).toInt();
    final ans = (-x).toDouble();
    out.add(make(
      'Solve $base^($minus x) = $target.',
      ans,
      [
        'Write $target as a power of $base: $target = $base^$x.',
        'So $minus x = $x, which gives x = ${_si(-x)}.',
        'x = ${_f(ans)}.',
      ],
      'Match the exponents, keeping the sign straight.',
    ));
  }
  // Error spotting shape.
  {
    final target = pow(4, 3).toInt();
    const ans = 3.0;
    out.add(make(
      'A student solves 4^x = $target and gets x = 4. What is x really?',
      ans,
      [
        'Write $target as a power of 4: $target = 4^3.',
        'With equal bases, the exponents are equal.',
        'x = ${_f(ans)}.',
      ],
      'Check the claim by raising 4 to the claimed power.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// The factor theorem
// ----------------------------------------------------------------
List<MathExercise> _factorMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12ft$n', Strand.algebra, 'The factor theorem', q, ans,
        steps, hint);
  }

  // Divisor (x + a) shape: the root is negative a. f(x) = p x squared + q x + r.
  for (final (p, q, r, a) in [(1, 2, -3, 2), (2, -3, 1, 3), (1, 5, 4, 1), (3, 1, -2, 2)]) {
    final root = -a;
    final ans = (p * root * root + q * root + r).toDouble();
    out.add(make(
      'What is the remainder when f(x) = ${p}x² ${_term(q)}x ${_term(r)} is divided by (x + ${_si(a)})?',
      ans,
      [
        'The divisor x + ${_si(a)} has root x = ${_si(root)}, and the remainder equals f(${_si(root)}).',
        'f(${_si(root)}) = ${p * root * root} ${_term(q * root)} ${_term(r)}.',
        'The remainder is ${_f(ans)}.',
      ],
      'For a divisor x + a, evaluate at the negative root.',
    ));
  }
  // Missing coefficient shape: (x minus a) is a factor, so f(a) = 0.
  for (final (q, r, a) in [(3, -14, 2), (-4, 3, 1), (5, -24, 3), (2, -24, 4)]) {
    // f(x) = p x squared + q x + r with f(a) = 0 gives p = (0 minus q a minus r) over a squared.
    final p = (0 - q * a - r) ~/ (a * a);
    final ans = p.toDouble();
    out.add(make(
      'For f(x) = px² ${_term(q)}x ${_term(r)}, the binomial (x $minus ${_si(a)}) is a factor. What is the value of p?',
      ans,
      [
        'A factor means f(${_si(a)}) = 0: p × ${a * a} ${_term(q * a)} ${_term(r)} = 0.',
        'So p × ${a * a} = ${_si(-(q * a + r))} and p = ${_si(-(q * a + r))} ÷ ${a * a}.',
        'The value of p is ${_f(ans)}.',
      ],
      'A factor leaves a remainder of zero.',
    ));
  }
  // Remainder shape with fresh quadratics (existing shape, new values).
  for (final (p, q, r, a) in [(2, 3, -5, 2), (1, -4, 9, 3), (5, 2, 0, 1)]) {
    final ans = (p * a * a + q * a + r).toDouble();
    out.add(make(
      'What is the remainder when f(x) = ${p}x² ${_term(q)}x ${_term(r)} is divided by (x $minus ${_si(a)})?',
      ans,
      [
        'The remainder theorem says the remainder equals f(${_si(a)}).',
        'f(${_si(a)}) = ${p * a * a} ${_term(q * a)} ${_term(r)}.',
        'The remainder is ${_f(ans)}.',
      ],
      'Evaluate the polynomial at the root of the divisor.',
    ));
  }
  // Comparison shape: gap between two remainders of one polynomial.
  for (final (p, q, a1, a2) in [(1, 1, 1, 3), (2, -2, 2, 4)]) {
    double fv(int x) => (p * x * x + q * x).toDouble();
    final ans = fv(a2) - fv(a1);
    out.add(make(
      'For f(x) = ${p}x² ${_term(q)}x, how much larger is the remainder on division by (x $minus ${_si(a2)}) than the remainder on division by (x $minus ${_si(a1)})?',
      ans,
      [
        'The remainders are f(${_si(a1)}) = ${_f(fv(a1))} and f(${_si(a2)}) = ${_f(fv(a2))}.',
        '${_f(fv(a2))} $minus ${_f(fv(a1))} = ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'Each remainder is the polynomial value at the divisor root.',
    ));
  }
  // Error spotting shape.
  {
    const p = 1, q = 6, r = 5, a = 2;
    final ans = (p * a * a + q * a + r).toDouble();
    out.add(make(
      'A student says the remainder when f(x) = ${p}x² ${_term(q)}x ${_term(r)} is divided by (x $minus ${_si(a)}) is 15. What is the remainder really?',
      ans,
      [
        'The remainder equals f(${_si(a)}).',
        'f(${_si(a)}) = ${p * a * a} ${_term(q * a)} ${_term(r)}.',
        'The remainder is ${_f(ans)}.',
      ],
      'Evaluate the polynomial at the root of the divisor.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Expected value
// ----------------------------------------------------------------
List<MathExercise> _expectedMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12ev$n', Strand.data, 'Expected value', q, ans, steps, hint,
        deltas: const [0.5, -0.5, 1, -1, 2, -2]);
  }

  // Three prize shape.
  for (final (v1, p1, v2, p2, v3, p3) in [
    (50.0, 0.1, 20.0, 0.2, 5.0, 0.4),
    (100.0, 0.05, 25.0, 0.2, 10.0, 0.3),
    (30.0, 0.2, 15.0, 0.3, 3.0, 0.5),
    (12.0, 0.25, 6.0, 0.25, 2.0, 0.5),
  ]) {
    final ans = v1 * p1 + v2 * p2 + v3 * p3;
    out.add(make(
      'A game pays \$${_f(v1)} with probability ${_f(p1)}, pays \$${_f(v2)} with probability ${_f(p2)}, pays \$${_f(v3)} with probability ${_f(p3)}, and pays nothing otherwise. What is the expected payout, in dollars?',
      ans,
      [
        'Multiply each prize by its probability and add.',
        'Expected value = ${_f(v1 * p1)} + ${_f(v2 * p2)} + ${_f(v3 * p3)}.',
        'The expected payout is \$${_f(ans)}.',
      ],
      'Expected value is a probability weighted average.',
    ));
  }
  // Net of cost shape.
  for (final (v1, p1, v2, p2, cost) in [
    (20.0, 0.25, 8.0, 0.5, 5.0),
    (40.0, 0.1, 10.0, 0.4, 3.0),
    (15.0, 0.4, 5.0, 0.4, 4.0),
    (60.0, 0.1, 12.0, 0.25, 6.0),
  ]) {
    final gross = v1 * p1 + v2 * p2;
    final ans = gross - cost;
    out.add(make(
      'A ticket costs \$${_f(cost)}. The game pays \$${_f(v1)} with probability ${_f(p1)}, pays \$${_f(v2)} with probability ${_f(p2)}, and pays nothing otherwise. What is the expected net gain per ticket, in dollars?',
      ans,
      [
        'Expected payout = ${_f(v1)} × ${_f(p1)} + ${_f(v2)} × ${_f(p2)} = ${_f(gross)}.',
        'Subtract the cost: ${_f(gross)} $minus ${_f(cost)} = ${_f(ans)}.',
        'The expected net gain is \$${_f(ans)}.',
      ],
      'Find the expected payout, then subtract the ticket cost.',
    ));
  }
  // Missing probability shape.
  for (final (prize, expected) in [(20.0, 5.0), (50.0, 10.0), (8.0, 2.0)]) {
    final ans = expected / prize;
    out.add(make(
      'A game pays \$${_f(prize)} with an unknown probability and pays nothing otherwise. The expected payout is \$${_f(expected)}. What is the probability of winning the prize, as a decimal?',
      ans,
      [
        'Expected value = prize × probability, so probability = ${_f(expected)} ÷ ${_f(prize)}.',
        '${_f(expected)} ÷ ${_f(prize)} = ${_f(ans)}.',
        'The probability is ${_f(ans)}.',
      ],
      'Divide the expected value by the prize.',
    ));
  }
  // Error spotting shape: an unweighted average was used.
  for (final (v1, p1, v2, p2) in [(10.0, 0.1, 2.0, 0.9), (24.0, 0.25, 4.0, 0.75)]) {
    final ans = v1 * p1 + v2 * p2;
    final wrongAvg = (v1 + v2) / 2;
    out.add(make(
      'A student averages the prizes \$${_f(v1)} and \$${_f(v2)} to get \$${_f(wrongAvg)} and calls that the expected payout of a game that pays \$${_f(v1)} with probability ${_f(p1)} and \$${_f(v2)} with probability ${_f(p2)}. What is the expected payout really, in dollars?',
      ans,
      [
        'A plain average ignores the probabilities. Weight each prize instead.',
        'Expected value = ${_f(v1)} × ${_f(p1)} + ${_f(v2)} × ${_f(p2)} = ${_f(ans)}.',
        'The expected payout is \$${_f(ans)}.',
      ],
      'Probabilities are weights, so a plain average is wrong here.',
    ));
  }
  // Applied spinner shape.
  {
    const ans = 0.25 * 12 + 0.75 * 4;
    out.add(make(
      'A spinner lands on a \$12 sector with probability 0.25 and on a \$4 sector with probability 0.75. What is the expected winnings per spin, in dollars?',
      ans,
      [
        'Multiply each prize by its probability and add.',
        'Expected value = 12 × 0.25 + 4 × 0.75 = ${_f(12 * 0.25)} + ${_f(4 * 0.75)}.',
        'The expected winnings are \$${_f(ans)}.',
      ],
      'Expected value is a probability weighted average.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Mean and standard deviation
// ----------------------------------------------------------------
List<MathExercise> _meanSdMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12ms$n', Strand.data, 'Mean and standard deviation', q, ans,
        steps, hint,
        deltas: const [0.5, -0.5, 1, -1, 2, -2]);
  }

  double meanOf(List<int> d) => d.reduce((a, b) => a + b) / d.length;
  double sdOf(List<int> d) {
    final m = meanOf(d);
    var sq = 0.0;
    for (final v in d) {
      sq += (v - m) * (v - m);
    }
    return sqrt(sq / d.length);
  }

  // Standard deviation shape with fresh sets.
  for (final data in [
    [6, 8, 10, 12, 14],
    [0, 5, 10, 15, 20],
    [7, 7, 10, 13, 13],
    [15, 17, 19, 21, 23],
  ]) {
    final ans = sdOf(data);
    final m = meanOf(data);
    var sq = 0.0;
    for (final v in data) {
      sq += (v - m) * (v - m);
    }
    out.add(make(
      'For the data set ${data.join(', ')}, what is the population standard deviation, to two decimal places?',
      ans,
      [
        'The mean is ${data.reduce((a, b) => a + b)} ÷ ${data.length} = ${_f(m)}.',
        'Square each gap from the mean, average the squares to get ${_f(sq / data.length)}, then take the square root.',
        'The standard deviation is ${_f(ans)}.',
      ],
      'Standard deviation measures the typical distance from the mean.',
    ));
  }
  // Missing value shape: the mean is given, one value is unknown.
  for (final (data, unknown) in [
    ([4, 6, 9, 11], 10),
    ([3, 7, 8, 12], 15),
    ([10, 14, 16, 20], 15),
    ([5, 9, 13, 18], 20),
  ]) {
    final known = data.reduce((a, b) => a + b);
    final count = data.length + 1;
    final mean = (known + unknown) / count;
    final ans = unknown.toDouble();
    out.add(make(
      'The values ${data.join(', ')} and one unknown value have a mean of ${_f(mean)}. What is the unknown value?',
      ans,
      [
        'A mean of ${_f(mean)} over $count values needs a total of ${_f(mean * count)}.',
        'The known values total $known, so the unknown value is ${_f(mean * count)} $minus $known.',
        'The unknown value is ${_f(ans)}.',
      ],
      'Work backwards from the total the mean requires.',
    ));
  }
  // Weighted mean shape.
  for (final (v1, w1, v2, w2) in [(80, 3, 90, 1), (70, 2, 85, 2), (60, 1, 84, 3)]) {
    final ans = (v1 * w1 + v2 * w2) / (w1 + w2);
    out.add(make(
      'A course mark combines a score of ${_si(v1)} counted $w1 times with a score of ${_si(v2)} counted $w2 times. What is the weighted mean?',
      ans,
      [
        'Multiply each score by its weight and add: ${_si(v1 * w1)} + ${_si(v2 * w2)} = ${_si(v1 * w1 + v2 * w2)}.',
        'Divide by the total weight ${w1 + w2}: ${_si(v1 * w1 + v2 * w2)} ÷ ${w1 + w2} = ${_f(ans)}.',
        'The weighted mean is ${_f(ans)}.',
      ],
      'Weights say how many times each score counts.',
    ));
  }
  // Comparison shape: gap between two means.
  for (final (a, b) in [
    ([2, 4, 6, 8], [3, 5, 7]),
    ([10, 20, 30], [5, 15, 25, 35]),
  ]) {
    final ans = meanOf(a) - meanOf(b);
    out.add(make(
      'How much larger is the mean of ${a.join(', ')} than the mean of ${b.join(', ')}?',
      ans,
      [
        'The first mean is ${_f(meanOf(a))} and the second mean is ${_f(meanOf(b))}.',
        '${_f(meanOf(a))} $minus ${_f(meanOf(b))} = ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'Find both means, then subtract.',
    ));
  }
  // Applied story shape: mean of a fresh set in context.
  {
    final data = [12, 15, 18, 21, 24];
    final ans = meanOf(data);
    out.add(make(
      'A runner records daily distances of ${data.join(', ')} kilometres over five days. What is the mean daily distance, in kilometres?',
      ans,
      [
        'Add: ${data.join(' + ')} = ${data.reduce((a, b) => a + b)}.',
        'Divide by ${data.length}: ${data.reduce((a, b) => a + b)} ÷ ${data.length} = ${_f(ans)}.',
        'The mean is ${_f(ans)} kilometres.',
      ],
      'Mean is the total divided by how many values there are.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Normal distribution (multiple choice)
// ----------------------------------------------------------------
List<MathExercise> _normalMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, String ans, List<String> distractors,
      String reason) {
    n++;
    return _mc(
      'x12nd$n',
      Strand.data,
      'Normal distribution',
      q,
      ans,
      distractors,
      [
        'Use the empirical rule: about 68 percent within 1 standard deviation, 95 percent within 2, and 99.7 percent within 3, split evenly on the two sides of the mean.',
        reason,
      ],
      'Remember 68, 95, 99.7 and split at the mean.',
    );
  }

  // Applied context shape with fresh means and spreads.
  out.add(make(
    'Exam marks are normally distributed with mean 64 and standard deviation 8. About what percent of marks lie between 56 and 72?',
    '68 percent',
    ['95 percent', '34 percent', '99.7 percent'],
    'The interval 56 to 72 runs from 1 standard deviation below the mean to 1 above it.',
  ));
  out.add(make(
    'The masses of loaves are normally distributed with mean 500 grams and standard deviation 10 grams. About what percent of loaves have a mass between 480 grams and 520 grams?',
    '95 percent',
    ['68 percent', '34 percent', '99.7 percent'],
    'The interval 480 to 520 runs from 2 standard deviations below the mean to 2 above it.',
  ));
  out.add(make(
    'Daily high temperatures in July are normally distributed with mean 26 degrees and standard deviation 3 degrees. About what percent of days have a high between 23 degrees and 29 degrees?',
    '68 percent',
    ['95 percent', '16 percent', '99.7 percent'],
    'The interval 23 to 29 runs from 1 standard deviation below the mean to 1 above it.',
  ));
  out.add(make(
    'A machine fills bottles with a mean of 750 millilitres and a standard deviation of 5 millilitres, normally distributed. About what percent of bottles hold between 735 millilitres and 765 millilitres?',
    '99.7 percent',
    ['95 percent', '68 percent', '90 percent'],
    'The interval 735 to 765 runs from 3 standard deviations below the mean to 3 above it.',
  ));
  // One sided shape.
  out.add(make(
    'About what percent of a normal distribution lies more than 1 standard deviation below the mean?',
    '16 percent',
    ['34 percent', '2.5 percent', '84 percent'],
    'Half of the 32 percent outside 1 standard deviation sits below the mean.',
  ));
  out.add(make(
    'About what percent of a normal distribution lies below a value 2 standard deviations above the mean?',
    '97.5 percent',
    ['95 percent', '84 percent', '68 percent'],
    'Only 2.5 percent lies above that value, so 97.5 percent lies below it.',
  ));
  out.add(make(
    'About what percent of a normal distribution lies above a value 1 standard deviation below the mean?',
    '84 percent',
    ['68 percent', '97.5 percent', '50 percent'],
    'Only 16 percent lies below that value, so 84 percent lies above it.',
  ));
  out.add(make(
    'About what percent of a normal distribution lies more than 3 standard deviations above the mean?',
    '0.15 percent',
    ['2.5 percent', '16 percent', '0.3 percent'],
    'Only 0.3 percent lies outside 3 standard deviations, and half of that sits above the mean.',
  ));
  // Band between two positive deviations shape.
  out.add(make(
    'About what percent of a normal distribution lies between the mean and a value 2 standard deviations above the mean?',
    '47.5 percent',
    ['95 percent', '34 percent', '68 percent'],
    'Half of the 95 percent within 2 standard deviations sits above the mean.',
  ));
  out.add(make(
    'About what percent of a normal distribution lies between a value 1 standard deviation above the mean and a value 2 standard deviations above the mean?',
    '13.5 percent',
    ['34 percent', '47.5 percent', '16 percent'],
    'Between the mean and 2 above is 47.5 percent, and between the mean and 1 above is 34 percent, leaving 13.5 percent.',
  ));
  out.add(make(
    'About what percent of a normal distribution lies between a value 2 standard deviations below the mean and a value 1 standard deviation below the mean?',
    '13.5 percent',
    ['34 percent', '2.5 percent', '47.5 percent'],
    'The band mirrors the band between 1 and 2 standard deviations above the mean.',
  ));
  // Error spotting shape.
  out.add(make(
    'A student says about 68 percent of a normal distribution lies within 2 standard deviations of the mean. What percent really lies within 2 standard deviations?',
    '95 percent',
    ['68 percent', '99.7 percent', '34 percent'],
    'The 68 percent figure belongs to 1 standard deviation, not 2.',
  ));
  out.add(make(
    'A student says about 50 percent of a normal distribution lies within 1 standard deviation of the mean. What percent really lies within 1 standard deviation?',
    '68 percent',
    ['95 percent', '34 percent', '99.7 percent'],
    'The empirical rule gives 68 percent within 1 standard deviation.',
  ));
  // Value from a percent shape.
  out.add(make(
    'A normal distribution has mean 40 and standard deviation 6. About what percent of values lie between 28 and 52?',
    '95 percent',
    ['68 percent', '99.7 percent', '34 percent'],
    'The interval 28 to 52 runs from 2 standard deviations below the mean to 2 above it.',
  ));
  return out;
}

// ----------------------------------------------------------------
// Permutations and combinations
// ----------------------------------------------------------------
List<MathExercise> _permCombMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12pc$n', Strand.data, 'Permutations and combinations', q,
        ans, steps, hint,
        deltas: const [10, -10, 20, -20, 60, -60]);
  }

  // Story combination shape.
  for (final (n2, r, thing) in [
    (9, 4, 'a reading list of books'),
    (11, 3, 'a committee of students'),
    (13, 5, 'a starting lineup of players'),
    (8, 2, 'a pair of lab partners'),
  ]) {
    final ans = _nCr(n2, r).toDouble();
    out.add(make(
      'In how many ways can $thing of size $r be chosen from $n2 options, where order does not matter?',
      ans,
      [
        'Use combinations: $n2 C $r = $n2! ÷ ($r! × ${n2 - r}!).',
        '$n2 C $r = ${_f(ans)}.',
        'There are ${_f(ans)} ways.',
      ],
      'Order does not matter means combinations.',
    ));
  }
  // Story permutation shape.
  for (final (n2, r) in [(7, 3), (9, 4), (11, 2)]) {
    final ans = _nPr(n2, r).toDouble();
    out.add(make(
      'A contest gives $r ranked places among $n2 entrants, where each place is distinct. In how many ways can the $r ranked places be awarded?',
      ans,
      [
        'Ranked places make order matter, so use permutations: $n2 P $r = $n2! ÷ (${n2 - r})!.',
        '$n2 P $r = ${_f(ans)}.',
        'There are ${_f(ans)} ways.',
      ],
      'Ranked places mean permutations.',
    ));
  }
  // Comparison shape: permutations minus combinations.
  for (final (n2, r) in [(6, 3), (8, 2), (7, 4)]) {
    final ans = (_nPr(n2, r) - _nCr(n2, r)).toDouble();
    out.add(make(
      'How many more arrangements of $r chosen from $n2 are there when order matters than when order does not matter?',
      ans,
      [
        'With order: $n2 P $r = ${_f(_nPr(n2, r))}. Without order: $n2 C $r = ${_f(_nCr(n2, r))}.',
        '${_f(_nPr(n2, r))} $minus ${_f(_nCr(n2, r))} = ${_f(ans)}.',
        'There are ${_f(ans)} more.',
      ],
      'Compute the permutation count and the combination count, then subtract.',
    ));
  }
  // Repeated choice shape: codes with repetition allowed.
  for (final (choices, spots) in [(10, 4), (4, 3), (6, 3)]) {
    final ans = pow(choices, spots).toDouble();
    out.add(make(
      'A code uses $spots positions, and each position can be any of $choices symbols, with repeats allowed. How many different codes are there?',
      ans,
      [
        'Each position is a free choice, so multiply: $choices^$spots.',
        '$choices^$spots = ${_f(ans)}.',
        'There are ${_f(ans)} codes.',
      ],
      'Repeats allowed means every position keeps all its choices.',
    ));
  }
  // Missing value shape: P(n, 2) given, find n.
  {
    const nn = 8;
    final given = _nPr(nn, 2);
    out.add(make(
      'The number of ways to fill 2 ranked spots from n people is $given. What is n?',
      nn.toDouble(),
      [
        'P(n, 2) = n × (n $minus 1) = $given.',
        'Try whole values: $nn × ${nn - 1} = $given.',
        'n is ${_f(nn.toDouble())}.',
      ],
      'Two ranked spots give n times n minus 1.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Probability with counting
// ----------------------------------------------------------------
List<MathExercise> _probCountingMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12pr$n', Strand.data, 'Probability with counting', q, ans,
        steps, hint,
        deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2]);
  }

  // Fresh contexts, direct shape.
  for (final (fav, total, colour, place) in [
    (6, 20, 'blue', 'A jar'),
    (9, 20, 'green', 'A box'),
    (3, 20, 'yellow', 'A bin'),
    (7, 20, 'black', 'A drawer'),
  ]) {
    final ans = fav / total;
    out.add(make(
      '$place holds $total marbles and $fav of them are $colour. One marble is drawn at random. What is the probability it is $colour, as a decimal?',
      ans,
      [
        'Probability equals favourable outcomes over total outcomes.',
        'P($colour) = $fav ÷ $total = ${_f(ans)}.',
        'The probability is ${_f(ans)}.',
      ],
      'Count the favourable outcomes and the total outcomes.',
    ));
  }
  // Complement shape.
  for (final (fav, total) in [(3, 10), (7, 20), (2, 5), (11, 20)]) {
    final ans = (total - fav) / total;
    out.add(make(
      'A bag holds $total counters and $fav of them are red. One counter is drawn at random. What is the probability it is not red, as a decimal?',
      ans,
      [
        'The counters that are not red number $total $minus $fav = ${total - fav}.',
        'P(not red) = ${total - fav} ÷ $total = ${_f(ans)}.',
        'The probability is ${_f(ans)}.',
      ],
      'Count the outcomes that are not red.',
    ));
  }
  // Two chosen together shape, counted with combinations.
  for (final (fav, total) in [(3, 6), (4, 6), (5, 10)]) {
    final ans = _nCr(fav, 2) / _nCr(total, 2);
    final exact = (ans * 100).round() / 100 == ans;
    out.add(make(
      'A bag holds $total counters and $fav of them are red. Two counters are drawn at once. What is the probability both are red, as a decimal? Round your answer to two decimal places.',
      ans,
      [
        'Count pairs: red pairs = $fav C 2 = ${_f(_nCr(fav, 2))} and all pairs = $total C 2 = ${_f(_nCr(total, 2))}.',
        'P(both red) = ${_f(_nCr(fav, 2))} ÷ ${_f(_nCr(total, 2))} ${exact ? '=' : '≈'} ${_f(ans)}.',
        'The probability is ${_f(ans)}.',
      ],
      'Count favourable pairs and total pairs.',
    ));
  }
  // Missing total shape.
  for (final (fav, probText, total) in [(4, '0.2', 20), (6, '0.3', 20), (5, '0.25', 20)]) {
    final ans = total.toDouble();
    out.add(make(
      'A bag holds some counters and $fav of them are red. The probability of drawing a red counter is $probText. How many counters are in the bag?',
      ans,
      [
        'Probability = $fav ÷ total = $probText, so total = $fav ÷ $probText.',
        '$fav ÷ $probText = ${_f(ans)}.',
        'There are ${_f(ans)} counters.',
      ],
      'Rearrange the probability formula to solve for the total.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Sinking funds and loan payments
// ----------------------------------------------------------------
List<MathExercise> _sinkingMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12sl$n', Strand.financial,
        'Sinking funds and loan payments', q, ans, steps, hint,
        deltas: const [25, -25, 100, -100, 250, -250]);
  }

  double loanPmt(double pv, double r, int periods) {
    final g = pow(1 + r, periods).toDouble();
    return pv * r * g / (g - 1);
  }

  double sinkPmt(double fv, double r, int periods) {
    final g = pow(1 + r, periods).toDouble();
    return fv * r / (g - 1);
  }

  // Direct shape with fresh values, story contexts.
  for (final (amount, r, periods, sinking, thing) in [
    (25000.0, 0.04, 5, true, 'A school board sinking fund'),
    (18000.0, 0.06, 3, true, 'A town sinking fund'),
    (30000.0, 0.05, 4, false, 'An equipment loan'),
    (7500.0, 0.03, 6, false, 'A car loan'),
  ]) {
    final g = pow(1 + r, periods).toDouble();
    final ans = sinking
        ? sinkPmt(amount, r, periods)
        : loanPmt(amount, r, periods);
    out.add(make(
      sinking
          ? '$thing must reach \$${_f(amount)} in $periods periods at ${_f(r * 100)} percent per period. Using PMT = FV × i ÷ ((1 + i)^n $minus 1), what is the payment each period, to two decimal places, in dollars?'
          : '$thing of \$${_f(amount)} is repaid over $periods periods at ${_f(r * 100)} percent per period. Using PMT = PV × i(1 + i)^n ÷ ((1 + i)^n $minus 1), what is the payment each period, to two decimal places, in dollars?',
      ans,
      [
        'Here (1 + i)^n ≈ ${_f4(g)}.',
        sinking
            ? 'PMT = ${_f(amount)} × ${_f4(r)} ÷ ${_f4(g - 1)}.'
            : 'PMT = ${_f(amount)} × ${_f4(r)} × ${_f4(g)} ÷ ${_f4(g - 1)}.',
        'The payment is \$${_f(ans)}.',
      ],
      'Use the formula exactly as given.',
    ));
  }
  // Total paid shape: payment times periods.
  for (final (amount, r, periods) in [(10000.0, 0.05, 4), (9000.0, 0.04, 3), (20000.0, 0.06, 5)]) {
    final pmt = loanPmt(amount, r, periods);
    final ans = pmt * periods;
    out.add(make(
      'A loan of \$${_f(amount)} is repaid over $periods periods at ${_f(r * 100)} percent per period, with payment PMT = PV × i(1 + i)^n ÷ ((1 + i)^n $minus 1) each period. What is the total repaid over the whole loan, to two decimal places, in dollars?',
      ans,
      [
        'The payment each period is \$${_f(pmt)}.',
        'Total repaid ≈ ${_f(pmt)} × $periods ≈ ${_f(ans)}.',
        'The total repaid is \$${_f(ans)}.',
      ],
      'Find one payment, then multiply by the number of periods.',
    ));
  }
  // Interest paid shape: total minus principal.
  for (final (amount, r, periods) in [(8000.0, 0.05, 3), (15000.0, 0.04, 4), (5000.0, 0.06, 4)]) {
    final pmt = loanPmt(amount, r, periods);
    final total = pmt * periods;
    final ans = total - amount;
    out.add(make(
      'A loan of \$${_f(amount)} is repaid over $periods periods at ${_f(r * 100)} percent per period, with payment PMT = PV × i(1 + i)^n ÷ ((1 + i)^n $minus 1) each period. How much interest is paid in total, to two decimal places, in dollars?',
      ans,
      [
        'The payment each period is \$${_f(pmt)}, so the total repaid is about ${_f(pmt)} × $periods ≈ ${_f(total)}.',
        'Interest = ${_f(total)} $minus ${_f(amount)} ≈ ${_f(ans)}.',
        'The interest paid is \$${_f(ans)}.',
      ],
      'Interest is the total repaid minus the amount borrowed.',
    ));
  }
  // Missing future value shape: grow a sinking payment back up.
  for (final (pmt, r, periods) in [(1000.0, 0.05, 3), (500.0, 0.04, 4), (2000.0, 0.03, 5), (750.0, 0.06, 3)]) {
    final g = pow(1 + r, periods).toDouble();
    final ans = pmt * (g - 1) / r;
    out.add(make(
      'A sinking fund takes payments of \$${_f(pmt)} each period for $periods periods at ${_f(r * 100)} percent per period. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, what does the fund reach, to two decimal places, in dollars?',
      ans,
      [
        'Here (1 + i)^n ≈ ${_f4(g)}.',
        'FV = ${_f(pmt)} × ${_f4(g - 1)} ÷ ${_f4(r)} ≈ ${_f(ans)}.',
        'The fund reaches \$${_f(ans)}.',
      ],
      'Use the formula exactly as given.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Powers and scientific notation
// ----------------------------------------------------------------
List<MathExercise> _powersMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12pn$n', Strand.number, 'Powers and scientific notation', q,
        ans, steps, hint,
        deltas: const [1, -1, 2, -2, 100, -100]);
  }

  // Power evaluation shape with fresh values.
  for (final (base, exp) in [(2, 8), (3, 5), (4, 4), (10, 4)]) {
    var value = 1;
    for (var i = 0; i < exp; i++) {
      value *= base;
    }
    final ans = value.toDouble();
    out.add(make(
      'What is $base^$exp?',
      ans,
      [
        'Multiply the base by itself $exp times.',
        'The value is ${_f(ans)}.',
      ],
      'The exponent counts the multiplications.',
    ));
  }
  // Negative power of ten shape: small standard numbers.
  for (final (coef, power) in [(3.0, 2), (5.0, 3), (8.0, 1), (2.5, 2)]) {
    var value = coef;
    for (var i = 0; i < power; i++) {
      value /= 10;
    }
    final ans = value;
    final base = make(
      'Write ${_f(coef)} × 10^($minus$power) as a standard number.',
      ans,
      [
        'A negative power of 10 moves the decimal point $power places to the left.',
        'The number is ${_f4(ans)}.',
      ],
      'A negative power of 10 makes the number smaller.',
    );
    // Small values need up to four decimal places, which the
    // shared two decimal formatter cannot show, so the answer
    // text and options are rebuilt with the four decimal one.
    out.add(
      MathExercise(
        id: base.id,
        grade: base.grade,
        strand: base.strand,
        kind: base.kind,
        topic: base.topic,
        question: base.question,
        options: strOptions(_f4(ans), [
          _f4(ans * 10),
          _f4(ans / 10),
          _f4(ans + 0.1),
        ], base.id),
        answer: _f4(ans),
        answerValue: ans,
        steps: base.steps,
        hint: base.hint,
      ),
    );
  }
  // Missing coefficient shape: standard number back to scientific form.
  for (final (coef, power) in [(4.5, 4), (7.2, 3), (1.25, 5)]) {
    var value = coef;
    for (var i = 0; i < power; i++) {
      value *= 10;
    }
    final ans = coef;
    out.add(make(
      'The number ${_f(value)} is written as a coefficient times 10^$power. What is the coefficient?',
      ans,
      [
        'Move the decimal point $power places to the left in ${_f(value)}.',
        'The coefficient is ${_f(ans)}.',
      ],
      'The coefficient sits between 1 and 10.',
    ));
  }
  // Product of scientific notation numbers shape, answer in standard form.
  for (final (c1, p1, c2, p2) in [(2.0, 3, 3.0, 2), (4.0, 2, 5.0, 3), (1.5, 4, 2.0, 2)]) {
    final ans = c1 * pow(10, p1) * c2 * pow(10, p2).toDouble();
    out.add(make(
      'What is (${_f(c1)} × 10^$p1) × (${_f(c2)} × 10^$p2) as a standard number?',
      ans,
      [
        'Multiply the coefficients: ${_f(c1)} × ${_f(c2)} = ${_f(c1 * c2)}. Add the powers: 10^${p1 + p2}.',
        'So the product is ${_f(c1 * c2)} × 10^${p1 + p2} = ${_f(ans)}.',
        'The number is ${_f(ans)}.',
      ],
      'Multiply the coefficients and add the exponents.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Amplitude period and phase shift
// ----------------------------------------------------------------
List<MathExercise> _ampPeriodMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12ap$n', Strand.spatial, 'Amplitude period and phase shift',
        q, ans, steps, hint,
        deltas: const [1, -1, 10, -10, 30, -30]);
  }

  // Cosine model shape, rotating asks.
  const asks = ['amplitude', 'period in degrees', 'phase shift in degrees', 'midline value'];
  for (final (a, b, d, k) in [(9, 3, 2, 7), (2, 8, 6, 4), (11, 4, 3, 9), (5, 12, 8, 6)]) {
    final which = (n) % 4;
    final values = [a.toDouble(), 360.0 / b, d.toDouble(), k.toDouble()];
    final ans = values[which];
    out.add(make(
      'For y = ${_si(a)} cos($b(x $minus ${_si(d)})) ${_term(k)}, with x in degrees, what is the ${asks[which]}?',
      ans,
      [
        'In y = A cos(B(x $minus d)) + k, the amplitude is A, the period is 360 over B, the phase shift is d, and the midline is y = k.',
        'Here A = ${_si(a)}, B = ${_si(b)}, d = ${_si(d)}, and k = ${_si(k)}.',
        'The ${asks[which]} is ${_f(ans)}.',
      ],
      'Cosine uses the same four features as sine.',
    ));
  }
  // Maximum and minimum shape: read features off the extremes.
  for (final (maxV, minV, askAmp) in [(14, 2, true), (20, 4, false), (9, -3, true), (16, 0, false)]) {
    final ans = askAmp ? (maxV - minV) / 2 : (maxV + minV) / 2;
    out.add(make(
      askAmp
          ? 'A sinusoidal graph reaches a maximum of ${_si(maxV)} and a minimum of ${_si(minV)}. What is its amplitude?'
          : 'A sinusoidal graph reaches a maximum of ${_si(maxV)} and a minimum of ${_si(minV)}. What is its midline value?',
      ans,
      [
        askAmp
            ? 'Amplitude is half the gap between maximum and minimum.'
            : 'The midline is halfway between maximum and minimum.',
        askAmp
            ? '(${_si(maxV)} $minus ${_si(minV)}) ÷ 2 = ${_f(ans)}.'
            : '(${_si(maxV)} + ${_si(minV)}) ÷ 2 = ${_f(ans)}.',
        askAmp ? 'The amplitude is ${_f(ans)}.' : 'The midline value is ${_f(ans)}.',
      ],
      'Maximum and minimum together fix both the amplitude and the midline.',
    ));
  }
  // Factored phase shift shape: y = A sin(Bx + C) + k, shift is C over B.
  for (final (a, b, c, k) in [(3, 2, 40, 1), (4, 4, 60, 0), (2, 3, 90, 5)]) {
    final ans = (c / b).toDouble();
    out.add(make(
      'For y = ${_si(a)} sin(${b}x + ${_si(c)}) ${_term(k)}, with x in degrees, what is the phase shift in degrees?',
      ans,
      [
        'Factor the angle: ${b}x + ${_si(c)} = $b(x + ${_f(c / b)}), so the graph shifts by ${_si(c)} ÷ ${_si(b)}.',
        'The phase shift is ${_f(ans)} degrees.',
        'The phase shift in degrees is ${_f(ans)}.',
      ],
      'Divide the added angle by the coefficient of x.',
    ));
  }
  // Comparison shape: gap between two amplitudes.
  for (final (a1, a2) in [(12, 5), (9, 15)]) {
    final ans = (a1 - a2).abs().toDouble();
    out.add(make(
      'How much larger is the amplitude of y = ${_si(a1)} sin(x) than the amplitude of y = ${_si(a2)} sin(x)?',
      ans,
      [
        'The amplitudes are ${_si(a1)} and ${_si(a2)}.',
        'The gap is ${_f(ans)}.',
        'It is ${_f(ans)} larger.',
      ],
      'The amplitude is the coefficient in front of the sine.',
    ));
  }
  // Period in a time model shape.
  {
    const b = 30;
    final ans = 360.0 / b;
    out.add(make(
      'A tide height is modelled by h(t) = 2 sin(${b}t) + 5, with t in hours and the angle in degrees. What is the period, in hours?',
      ans,
      [
        'The period is 360 over the coefficient of t.',
        '360 ÷ $b = ${_f(ans)}.',
        'The period is ${_f(ans)} hours.',
      ],
      'Period is 360 divided by the angle coefficient.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Exact trig values at special angles
// ----------------------------------------------------------------
List<MathExercise> _specialAnglesMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12sa$n', Strand.spatial,
        'Exact trig values at special angles', q, ans, steps, hint,
        deltas: const [0.1, -0.1, 0.5, -0.5, 0.13, -0.13]);
  }

  // Tangent shape.
  for (final deg in [30.0, 45.0, 60.0, 0.0]) {
    final ans = tan(_rad(deg));
    out.add(make(
      'What is tan ${_f(deg)} degrees, to two decimal places?',
      ans,
      [
        '${_f(deg)} degrees is a special angle worth knowing exactly.',
        'tan ${_f(deg)}° = ${_f(ans)} to two decimal places.',
        'The value is ${_f(ans)}.',
      ],
      'Tangent is sine divided by cosine.',
    ));
  }
  // Combined value shape: sine plus cosine at paired special angles.
  for (final (deg1, deg2) in [(30.0, 60.0), (60.0, 30.0), (45.0, 45.0)]) {
    final ans = sin(_rad(deg1)) + cos(_rad(deg2));
    out.add(make(
      'What is sin ${_f(deg1)} degrees plus cos ${_f(deg2)} degrees, to two decimal places?',
      ans,
      [
        'sin ${_f(deg1)}° = ${_f(sin(_rad(deg1)))} and cos ${_f(deg2)}° = ${_f(cos(_rad(deg2)))} to two decimal places.',
        'Add the two exact values, then round the total to two decimal places.',
        'The value is ${_f(ans)}.',
      ],
      'Evaluate each special angle value, then add.',
    ));
  }
  // Missing angle shape: invert a known sine or cosine value.
  for (final (name, valueText, deg) in [
    ('sin', '0.5', 30.0),
    ('cos', '0.5', 60.0),
    ('sin', '1', 90.0),
    ('tan', '1', 45.0),
  ]) {
    final ans = deg;
    out.add(make(
      'An acute angle has $name equal to $valueText. What is the angle, in degrees?',
      ans,
      [
        'Check the special angles: the one whose $name value is $valueText is ${_f(deg)} degrees.',
        '$name ${_f(deg)}° = $valueText.',
        'The angle is ${_f(ans)} degrees.',
      ],
      'Run through the special angles and their known values.',
    ));
  }
  // Error spotting shape.
  for (final (name, deg, claim) in [('cos', 30.0, '0.5'), ('sin', 60.0, '0.5'), ('tan', 45.0, '0.58')]) {
    final ans = name == 'cos'
        ? cos(_rad(deg))
        : name == 'sin'
            ? sin(_rad(deg))
            : tan(_rad(deg));
    out.add(make(
      'A student says $name ${_f(deg)} degrees equals $claim. What is $name ${_f(deg)} degrees really, to two decimal places?',
      ans,
      [
        '${_f(deg)} degrees is a special angle from the 30 60 90 or 45 45 90 triangle.',
        '$name ${_f(deg)}° = ${_f(ans)} to two decimal places.',
        'The value is ${_f(ans)}.',
      ],
      'Picture the special triangle for this angle.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Radians and degrees
// ----------------------------------------------------------------
List<MathExercise> _radiansMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint,
      {List<double> deltas = const [0.5, -0.5, 1, -1, 0.25, -0.25]}) {
    n++;
    return _ex('x12rd$n', Strand.spatial, 'Radians and degrees', q, ans,
        steps, hint,
        deltas: deltas);
  }

  // Degrees to radians shape with fresh angles.
  for (final deg in [75.0, 200.0, 240.0, 330.0]) {
    final ans = deg * pi / 180;
    out.add(make(
      'Convert ${_f(deg)} degrees to radians, to two decimal places.',
      ans,
      [
        'Multiply by pi over 180.',
        '${_f(deg)} × pi ÷ 180 = ${_f(ans)}.',
        'The angle is ${_f(ans)} radians.',
      ],
      'A full turn is 2 pi radians and also 360 degrees.',
    ));
  }
  // Radians to degrees shape, angle stated as a part of pi.
  for (final (partText, fracNum, fracDen) in [
    ('pi over 4', 1, 4),
    ('pi over 3', 1, 3),
    ('pi over 6', 1, 6),
    ('3 pi over 4', 3, 4),
    ('5 pi over 6', 5, 6),
  ]) {
    final ans = 180.0 * fracNum / fracDen;
    out.add(make(
      'Convert $partText radians to degrees.',
      ans,
      [
        'Pi radians is 180 degrees, so multiply the fraction of pi by 180.',
        'The angle is ${_f(ans)} degrees.',
        'The angle in degrees is ${_f(ans)}.',
      ],
      'Replace pi with 180 degrees.',
      deltas: const [10, -10, 15, -15, 30, -30],
    ));
  }
  // Arc length shape: length = radius times angle in radians.
  for (final (radius, theta) in [(10.0, 1.5), (6.0, 2.0), (8.0, 0.75), (12.0, 1.25)]) {
    final ans = radius * theta;
    out.add(make(
      'A circle has radius ${_f(radius)}. An arc spans ${_f(theta)} radians. What is the arc length?',
      ans,
      [
        'Arc length = radius × angle in radians.',
        '${_f(radius)} × ${_f(theta)} = ${_f(ans)}.',
        'The arc length is ${_f(ans)}.',
      ],
      'The radian definition makes arc length a simple product.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  // Error spotting shape.
  {
    const deg = 90.0;
    final ans = deg * pi / 180;
    out.add(make(
      'A student converts ${_f(deg)} degrees to 3.14 radians. What is the angle really, in radians, to two decimal places?',
      ans,
      [
        'Multiply by pi over 180, not by pi over 90.',
        '${_f(deg)} × pi ÷ 180 = ${_f(ans)}.',
        'The angle is ${_f(ans)} radians.',
      ],
      '180 degrees is pi radians, so 90 degrees is half of that.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Sinusoidal models
// ----------------------------------------------------------------
List<MathExercise> _sinusoidMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12sm$n', Strand.spatial, 'Sinusoidal models', q, ans, steps,
        hint,
        deltas: const [1, -1, 0.5, -0.5, 2, -2]);
  }

  // Evaluation shape in a tide context with fresh values.
  for (final (a, ang, d, t) in [
    (2.0, 90.0, 6.0, 1.0),
    (3.0, 30.0, 4.0, 2.0),
    (1.5, 60.0, 3.0, 3.0),
  ]) {
    final b = ang / t;
    final ans = a * sin(_rad(ang)) + d;
    out.add(make(
      'A tide height in metres is h(t) = ${_f(a)} sin(${_f(b)}t) + ${_f(d)}, with the angle in degrees. What is the height at t = ${_f(t)}, to two decimal places, in metres?',
      ans,
      [
        'The angle is ${_f(b)} × ${_f(t)} = ${_f(ang)} degrees.',
        'h = ${_f(a)} × ${_f4(sin(_rad(ang)))} + ${_f(d)}.',
        'The height is ${_f(ans)} metres.',
      ],
      'Work out the angle first, then the sine.',
    ));
  }
  // Maximum and minimum shape from a model.
  for (final (a, d, askMax) in [(4.0, 10.0, true), (6.0, 15.0, false), (2.5, 8.0, true), (5.0, 20.0, false)]) {
    final ans = askMax ? d + a : d - a;
    out.add(make(
      askMax
          ? 'A Ferris wheel seat height in metres is h(t) = ${_f(a)} sin(30t) + ${_f(d)}, with the angle in degrees. What is the greatest height the seat reaches, in metres?'
          : 'A Ferris wheel seat height in metres is h(t) = ${_f(a)} sin(30t) + ${_f(d)}, with the angle in degrees. What is the lowest height the seat reaches, in metres?',
      ans,
      [
        'Sine ranges from $minus 1 to 1, so the height ranges from the midline minus the amplitude to the midline plus the amplitude.',
        askMax
            ? '${_f(d)} + ${_f(a)} = ${_f(ans)}.'
            : '${_f(d)} $minus ${_f(a)} = ${_f(ans)}.',
        askMax
            ? 'The greatest height is ${_f(ans)} metres.'
            : 'The lowest height is ${_f(ans)} metres.',
      ],
      'The extremes sit one amplitude away from the midline.',
    ));
  }
  // First maximum time shape: the angle must reach 90 degrees.
  for (final b in [15.0, 45.0, 10.0, 18.0]) {
    final ans = 90.0 / b;
    out.add(make(
      'A seat height in metres is h(t) = 5 sin(${_f(b)}t) + 12, with the angle in degrees. At what first positive time t does the seat reach its greatest height?',
      ans,
      [
        'Sine first reaches its maximum when the angle is 90 degrees.',
        'Set ${_f(b)}t = 90, so t = 90 ÷ ${_f(b)} = ${_f(ans)}.',
        'The first maximum is at t = ${_f(ans)}.',
      ],
      'Sine peaks when its angle is 90 degrees.',
    ));
  }
  // Midline and amplitude reading shape in context.
  for (final (a, d, askAmp) in [(7.0, 13.0, true), (3.5, 9.0, false), (9.0, 22.0, true)]) {
    final ans = askAmp ? a : d;
    out.add(make(
      askAmp
          ? 'A buoy bobs with height in metres h(t) = ${_f(a)} sin(20t) + ${_f(d)}, with the angle in degrees. What is the amplitude of the motion, in metres?'
          : 'A buoy bobs with height in metres h(t) = ${_f(a)} sin(20t) + ${_f(d)}, with the angle in degrees. What is the midline height of the motion, in metres?',
      ans,
      [
        'In h(t) = A sin(Bt) + D, the amplitude is A and the midline is D.',
        'Here A = ${_f(a)} and D = ${_f(d)}.',
        askAmp
            ? 'The amplitude is ${_f(ans)} metres.'
            : 'The midline height is ${_f(ans)} metres.',
      ],
      'Match the numbers in the model with their roles.',
    ));
  }
  return out;
}

// ----------------------------------------------------------------
// Vectors and components
// ----------------------------------------------------------------
List<MathExercise> _vectorsMore() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    return _ex('x12vec$n', Strand.spatial, 'Vectors and components', q, ans,
        steps, hint,
        deltas: const [1, -1, 2, -2, 5, -5]);
  }

  // Component from magnitude and angle shape.
  for (final (mag, deg, askX) in [
    (10.0, 60.0, true),
    (20.0, 30.0, false),
    (8.0, 45.0, true),
    (12.0, 60.0, false),
  ]) {
    final ans = askX ? mag * cos(_rad(deg)) : mag * sin(_rad(deg));
    out.add(make(
      askX
          ? 'A vector has magnitude ${_f(mag)} at ${_f(deg)} degrees above the horizontal. What is its horizontal component, to two decimal places?'
          : 'A vector has magnitude ${_f(mag)} at ${_f(deg)} degrees above the horizontal. What is its vertical component, to two decimal places?',
      ans,
      [
        askX
            ? 'The horizontal component is the magnitude times the cosine of the angle.'
            : 'The vertical component is the magnitude times the sine of the angle.',
        askX
            ? '${_f(mag)} × ${_f4(cos(_rad(deg)))} = ${_f(ans)}.'
            : '${_f(mag)} × ${_f4(sin(_rad(deg)))} = ${_f(ans)}.',
        askX
            ? 'The horizontal component is ${_f(ans)}.'
            : 'The vertical component is ${_f(ans)}.',
      ],
      'Cosine goes with the horizontal side, sine with the vertical side.',
    ));
  }
  // Resultant magnitude shape: add components, then Pythagoras.
  for (final (x1, y1, x2, y2) in [(2, 3, 4, 5), (5, 1, 7, 7), (1, 8, 5, 4), (6, 2, 6, 6)]) {
    final sx = x1 + x2;
    final sy = y1 + y2;
    final ans = sqrt((sx * sx + sy * sy).toDouble());
    out.add(make(
      'Vectors (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)}) are added. What is the magnitude of the resultant? Round your answer to two decimal places.',
      ans,
      [
        'Add the components: (${_si(sx)}, ${_si(sy)}).',
        'Magnitude² = ${sx * sx} + ${sy * sy} = ${sx * sx + sy * sy}.',
        'The magnitude is ${_f(ans)}.',
      ],
      'Add components first, then use Pythagoras.',
    ));
  }
  // Missing component shape from a Pythagorean triple.
  for (final (mag, known, askX) in [(13, 5, true), (17, 8, false), (25, 7, true), (15, 9, false)]) {
    final other = sqrt((mag * mag - known * known).toDouble());
    final ans = other;
    out.add(make(
      askX
          ? 'A vector has magnitude ${_si(mag)} and vertical component ${_si(known)}. What is its horizontal component?'
          : 'A vector has magnitude ${_si(mag)} and horizontal component ${_si(known)}. What is its vertical component?',
      ans,
      [
        'Pythagoras: the missing component squared = ${mag * mag} $minus ${known * known} = ${mag * mag - known * known}.',
        'Take the square root of ${mag * mag - known * known}.',
        askX
            ? 'The horizontal component is ${_f(ans)}.'
            : 'The vertical component is ${_f(ans)}.',
      ],
      'The magnitude is the hypotenuse of the component triangle.',
    ));
  }
  // Direction angle shape.
  for (final (x, y) in [(3, 4), (6, 8), (5, 12)]) {
    final ans = atan2(y.toDouble(), x.toDouble()) * 180 / pi;
    out.add(make(
      'A vector has components (${_si(x)}, ${_si(y)}). What is its direction angle above the horizontal, in degrees, to two decimal places?',
      ans,
      [
        'The tangent of the direction angle is the vertical component over the horizontal component: ${_si(y)} ÷ ${_si(x)}.',
        'The inverse tangent of ${_f(y / x)} is ${_f(ans)} degrees.',
        'The direction angle is ${_f(ans)} degrees.',
      ],
      'Use inverse tangent of vertical over horizontal.',
    ));
  }
  return out;
}
