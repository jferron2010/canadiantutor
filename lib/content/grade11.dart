// Grade 11 content, Ontario MCR3U, MCF3M, and MBF3C.
// Functions, quadratics, exponentials, trigonometry, sequences,
// and financial mathematics. All user facing text avoids dashes.
// Answers are computed in code from the operands.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade11Drills => [
      ..._evalFunction(),
      ..._domainRange(),
      ..._transformations(),
      ..._inverse(),
      ..._completeSquare(),
      ..._maxMin(),
      ..._discriminant(),
      ..._exponentLaws(),
      ..._powersRoots(),
      ..._growthDecay(),
      ..._compoundInterest(),
      ..._trigBeyond90(),
      ..._sineCosineLaws11(),
      ..._periodic(),
      ..._arithmetic(),
      ..._geometric(),
      ..._annuity(),
      ..._mortgage(),
      ..._examFunctions(),
    ];

const Set<String> grade11McTopics = {
  '11|Domain and range',
  '11|Discriminant and number of roots',
};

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
    grade: GradeLevel.eleven,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: ans,
    options: numOptions(ans, deltas, id),
    steps: steps,
    hint: hint,
  );
}

List<MathExercise> _evalFunction() {
  // f(x) = a x squared + b x + c evaluated at x.
  const items = [
    (2, 3, 1, 4),
    (1, -5, 6, 3),
    (3, 0, -2, 2),
    (-1, 4, 5, 1),
    (2, -1, 0, 5),
    (1, 2, -8, -3),
    (4, -3, 2, 3),
    (1, 0, 7, 6),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, c, x) = items[i];
        final ans = (a * x * x + b * x + c).toDouble();
        return _ex(
          'g11ev${i + 1}',
          Strand.algebra,
          'Evaluating functions',
          'For f(x) = ${_si(a)}x² ${_term(b)}x ${_term(c)}, what is f(${_si(x)})?',
          ans,
          [
            'Put ${_si(x)} in place of x everywhere.',
            'f(${_si(x)}) = ${_si(a * x * x)} ${_term(b * x)} ${_term(c)}.',
            'f(${_si(x)}) = ${_f(ans)}.',
          ],
          'Substitute the value, then follow the order of operations.',
        );
      }(),
  ];
}

List<MathExercise> _domainRange() {
  const items = [
    (
      'What is the domain of f(x) = √(x $minus 4)?',
      'x is 4 or more',
      ['All real numbers', 'x is 0 or more', 'x is more than 4 only'],
    ),
    (
      'What is the domain of f(x) = 1 ÷ (x $minus 3)?',
      'All real numbers except 3',
      ['All real numbers', 'All real numbers except 0', 'x is 3 or more'],
    ),
    (
      'What is the range of f(x) = x² + 2?',
      'y is 2 or more',
      ['All real numbers', 'y is 0 or more', 'y is 2 or less'],
    ),
    (
      'What is the domain of f(x) = 5x $minus 7?',
      'All real numbers',
      ['x is 7 or more', 'All real numbers except 5', 'x is 0 or more'],
    ),
    (
      'What is the range of f(x) = $minus x² + 9?',
      'y is 9 or less',
      ['All real numbers', 'y is 9 or more', 'y is 0 or less'],
    ),
    (
      'What is the domain of f(x) = √(x + 6)?',
      'x is $minus 6 or more',
      ['All real numbers', 'x is 6 or more', 'x is more than 0'],
    ),
    (
      'What is the range of f(x) = |x| $minus 3?',
      'y is $minus 3 or more',
      ['All real numbers', 'y is 3 or more', 'y is $minus 3 or less'],
    ),
    (
      'What is the domain of f(x) = 2 ÷ (x + 5)?',
      'All real numbers except $minus 5',
      ['All real numbers', 'All real numbers except 5', 'x is $minus 5 or more'],
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g11dr${i + 1}',
        grade: GradeLevel.eleven,
        strand: Strand.algebra,
        topic: 'Domain and range',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g11dr${i + 1}'),
        steps: [
          'The domain is every x value the function accepts: square roots need the inside to be zero or more, and fractions cannot have a zero bottom.',
          'The range is every y value the function can produce.',
          'The correct choice is: ${items[i].$2}.',
        ],
        hint: 'Watch for square roots and fraction bottoms.',
      ),
  ];
}

List<MathExercise> _transformations() {
  // Point (x, y) on f. g(x) = f(x minus h) + k moves the point right h and up k.
  const items = [
    (2, 5, 3, 4, true),
    (1, 7, -2, 3, false),
    (4, 0, 5, -1, true),
    (3, 9, 2, 6, false),
    (0, 4, 7, 2, true),
    (6, 1, -3, 5, false),
    (5, 8, 4, -2, true),
    (2, 2, 1, 9, false),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x, y, h, k, askX) = items[i];
        final ans = (askX ? x + h : y + k).toDouble();
        return _ex(
          'g11tf${i + 1}',
          Strand.algebra,
          'Transformations of functions',
          'The point (${_si(x)}, ${_si(y)}) is on the graph of f. The graph of g(x) = f(x ${_term(-h)}) ${_term(k)} is f shifted right by ${_si(h)} and up by ${_si(k)}. What is the ${askX ? 'x' : 'y'} coordinate of the matching point on g?',
          ans,
          [
            'A shift right by ${_si(h)} adds ${_si(h)} to every x coordinate. A shift up by ${_si(k)} adds ${_si(k)} to every y coordinate.',
            'The point moves to (${_si(x + h)}, ${_si(y + k)}).',
            'The ${askX ? 'x' : 'y'} coordinate is ${_f(ans)}.',
          ],
          'Shifts move every point by the same amounts.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _inverse() {
  // f(x) = a x + b; answer is the input that gives output y0.
  const items = [(2, 3, 15), (3, -4, 20), (5, 2, 32), (4, 7, 27), (2, -6, 10), (6, 1, 25), (3, 8, 29), (7, -3, 39)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, y0) = items[i];
        final ans = ((y0 - b) / a).toDouble();
        return _ex(
          'g11inv${i + 1}',
          Strand.algebra,
          'Inverse functions',
          'For f(x) = ${a}x ${_term(b)}, the inverse function undoes f. What is the inverse of f applied to $y0?',
          ans,
          [
            'The inverse solves ${a}x ${_term(b)} = $y0 for x.',
            '${a}x = $y0 ${_term(-b)} = ${y0 - b}.',
            'x = ${y0 - b} ÷ $a = ${_f(ans)}, so the inverse applied to $y0 is ${_f(ans)}.',
          ],
          'Swap the roles of input and output, then solve.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _completeSquare() {
  // x squared + b x + c with b even; vertex x is negative b over 2, min value c minus (b/2) squared.
  const items = [(6, 5), (-8, 3), (4, -7), (10, 1), (-2, 9), (12, -4), (-6, 2), (8, 6)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (b, c) = items[i];
        final half = b ~/ 2;
        final askVertex = i.isEven;
        final ans = (askVertex ? -half : c - half * half).toDouble();
        return _ex(
          'g11cs${i + 1}',
          Strand.algebra,
          'Completing the square',
          askVertex
              ? 'Completing the square on f(x) = x² ${_term(b)}x ${_term(c)} gives vertex form. What is the x coordinate of the vertex?'
              : 'Completing the square on f(x) = x² ${_term(b)}x ${_term(c)} gives vertex form. What is the minimum value of f?',
          ans,
          [
            'Half of ${_si(b)} is ${_si(half)}, and ${_si(half)}² = ${half * half}.',
            'f(x) = (x ${_term(half)})² ${_term(c - half * half)}.',
            askVertex
                ? 'The vertex is at x = ${_si(-half)}, so the x coordinate is ${_f(ans)}.'
                : 'The minimum value is the constant in vertex form: ${_f(ans)}.',
          ],
          'Take half of the middle coefficient and square it.',
        );
      }(),
  ];
}

List<MathExercise> _maxMin() {
  // f(x) = s x squared + b x + c, s is plus or minus 1, vertex value computed.
  const items = [(-1, 6, 5), (1, -4, 3), (-1, 10, -9), (1, 2, -8), (-1, -8, 7), (1, -6, 11), (-1, 4, 12), (1, 8, 9)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (s, b, c) = items[i];
        final vx = -b / (2 * s);
        final ans = s * vx * vx + b * vx + c;
        final word = s < 0 ? 'maximum' : 'minimum';
        return _ex(
          'g11mm${i + 1}',
          Strand.algebra,
          'Maximum and minimum values',
          'What is the $word value of f(x) = ${s < 0 ? '${minus}x²' : 'x²'} ${_term(b)}x ${_term(c)}?',
          ans,
          [
            'The vertex is at x = negative b over 2a = ${_f(vx)}.',
            'f(${_f(vx)}) = ${_f(ans)}.',
            'The $word value is ${_f(ans)}.',
          ],
          'The extreme value sits at the vertex.',
        );
      }(),
  ];
}

List<MathExercise> _discriminant() {
  // (a, b, c); discriminant sign decides the count of real roots.
  const items = [
    (1, 5, 6, 'Two different real roots'),
    (1, 2, 1, 'One repeated real root'),
    (1, 1, 5, 'No real roots'),
    (2, -7, 3, 'Two different real roots'),
    (1, 4, 4, 'One repeated real root'),
    (3, 2, 4, 'No real roots'),
    (1, -9, 14, 'Two different real roots'),
    (5, 0, 2, 'No real roots'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, c, label) = items[i];
        final disc = b * b - 4 * a * c;
        return drill(
          id: 'g11di${i + 1}',
          grade: GradeLevel.eleven,
          strand: Strand.algebra,
          topic: 'Discriminant and number of roots',
          question:
              'For ${a}x² ${_term(b)}x ${_term(c)} = 0, how many real roots does the equation have?',
          answerValue: 0,
          answerText: label,
          options: strOptions(
            label,
            ['Two different real roots', 'One repeated real root', 'No real roots', 'Four real roots'],
            'g11di${i + 1}',
          ),
          steps: [
            'The discriminant is b² $minus 4ac = ${b * b} $minus ${4 * a * c} = ${_si(disc)}.',
            disc > 0
                ? 'A positive discriminant means two different real roots.'
                : disc == 0
                    ? 'A discriminant of zero means one repeated real root.'
                    : 'A negative discriminant means no real roots.',
            'The correct choice is: $label.',
          ],
          hint: 'Compute b squared minus 4ac and look at its sign.',
        );
      }(),
  ];
}

List<MathExercise> _exponentLaws() {
  // (base, m, n, p): value of base^m times base^n divided by base^p.
  const items = [(2, 3, 4, 2), (3, 2, 2, 1), (5, 2, 1, 0), (2, 5, 3, 4), (10, 2, 3, 4), (4, 2, 1, 1), (3, 4, 1, 2), (2, 1, 6, 3)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, m, n, p) = items[i];
        final exp = m + n - p;
        final ans = pow(base, exp).toDouble();
        return _ex(
          'g11el${i + 1}',
          Strand.number,
          'Exponent laws',
          'What is the value of $base^$m × $base^$n ÷ $base^$p?',
          ans,
          [
            'Multiplying powers with the same base adds the exponents, and dividing subtracts them.',
            'The single exponent is $m + $n $minus $p = $exp.',
            '$base^$exp = ${_f(ans)}, so the value is ${_f(ans)}.',
          ],
          'Add exponents when multiplying, subtract when dividing.',
          deltas: const [8, -8, 16, -16, 100, -100],
        );
      }(),
  ];
}

List<MathExercise> _powersRoots() {
  // (text, value) with exact whole number answers.
  const items = [
    ('the square root of 81', 9.0),
    ('the cube root of 27', 3.0),
    ('32 to the power 1/5', 2.0),
    ('16 to the power 1/2', 4.0),
    ('8 to the power 2/3', 4.0),
    ('the cube root of 125', 5.0),
    ('27 to the power 1/3', 3.0),
    ('1000 to the power 1/3', 10.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (text, ans) = items[i];
        return _ex(
          'g11pr${i + 1}',
          Strand.number,
          'Evaluating powers and roots',
          'What is $text?',
          ans,
          [
            'A power of 1 over n means the nth root, and a power of m over n means the nth root raised to m.',
            'Working it out gives ${_f(ans)}.',
            'The value is ${_f(ans)}.',
          ],
          'Fraction exponents are roots in disguise.',
          deltas: const [1, -1, 2, -2, 5, -5],
        );
      }(),
  ];
}

List<MathExercise> _growthDecay() {
  // (start, percent rate, years, grows)
  const items = [
    (500.0, 4.0, 3, true),
    (1200.0, 10.0, 2, true),
    (800.0, 5.0, 2, false),
    (2000.0, 3.0, 4, true),
    (640.0, 25.0, 2, false),
    (100.0, 20.0, 3, true),
    (450.0, 2.0, 5, true),
    (900.0, 10.0, 3, false),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (start, pct, years, grows) = items[i];
        final factor = grows ? 1 + pct / 100 : 1 - pct / 100;
        final ans = start * pow(factor, years);
        return _ex(
          'g11gd${i + 1}',
          Strand.number,
          'Exponential growth and decay',
          'An amount starts at ${_f(start)} and ${grows ? 'grows' : 'shrinks'} by ${_f(pct)} percent each year. What is it after $years years, to two decimal places?',
          ans,
          [
            'Each year multiplies the amount by ${_f(factor)}.',
            'After $years years the amount is ${_f(start)} × ${_f(factor)}^$years.',
            'That equals ${_f(ans)}.',
            'The amount after $years years is ${_f(ans)}.',
          ],
          'Repeated percent change is multiplication by a fixed factor.',
          deltas: const [10, -10, 50, -50, 100, -100],
        );
      }(),
  ];
}

List<MathExercise> _compoundInterest() {
  // (principal, rate per period, periods)
  const items = [
    (1000.0, 0.05, 3),
    (2500.0, 0.04, 2),
    (800.0, 0.06, 4),
    (5000.0, 0.03, 5),
    (1500.0, 0.025, 6),
    (2000.0, 0.045, 3),
    (750.0, 0.08, 2),
    (3200.0, 0.02, 8),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, r, n) = items[i];
        final ans = p * pow(1 + r, n);
        return _ex(
          'g11ci${i + 1}',
          Strand.financial,
          'Compound interest',
          'An investment of \$${_f(p)} earns interest at a rate of ${_f(r * 100)} percent per period, compounded each period. What is it worth after $n periods, to two decimal places, in dollars?',
          ans,
          [
            'Use A = P(1 + r)^n with P = ${_f(p)}, r = ${_f4(r)}, and n = $n.',
            'A = ${_f(p)} × ${_f4(1 + r)}^$n.',
            'A = ${_f(ans)}, so the investment is worth \$${_f(ans)}.',
          ],
          'Compound interest is exponential growth applied to money.',
          deltas: const [25, -25, 100, -100, 250, -250],
        );
      }(),
  ];
}

List<MathExercise> _trigBeyond90() {
  // (angle degrees, function name)
  const items = [
    (120.0, 'sin'),
    (135.0, 'cos'),
    (150.0, 'sin'),
    (100.0, 'cos'),
    (160.0, 'sin'),
    (110.0, 'cos'),
    (170.0, 'sin'),
    (95.0, 'cos'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (ang, name) = items[i];
        final ref = 180 - ang;
        final raw = name == 'sin' ? sin(_rad(ang)) : cos(_rad(ang));
        final ans = raw;
        return _ex(
          'g11tb${i + 1}',
          Strand.spatial,
          'Trig ratios for obtuse angles',
          'What is $name ${_f(ang)} degrees, to two decimal places?',
          ans,
          [
            'The reference angle is 180 $minus ${_f(ang)} = ${_f(ref)} degrees.',
            name == 'sin'
                ? 'Sine is positive in the second quadrant, and sin ${_f(ref)}° = ${_f4(sin(_rad(ref)))}.'
                : 'Cosine is negative in the second quadrant, and cos ${_f(ref)}° = ${_f4(cos(_rad(ref)))}, so the value picks up a minus sign.',
            '$name ${_f(ang)}° = ${_f(ans)}.',
          ],
          'Use the reference angle, then decide the sign by quadrant.',
          deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2],
        );
      }(),
  ];
}

List<MathExercise> _sineCosineLaws11() {
  const items = [
    (14.0, 40.0, 65.0),
    (10.0, 55.0, 70.0),
    (18.0, 35.0, 80.0),
    (9.0, 48.0, 62.0),
    (22.0, 44.0, 59.0),
    (13.0, 52.0, 74.0),
    (16.0, 38.0, 67.0),
    (11.0, 57.0, 49.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, angA, angB) = items[i];
        final ans = a * sin(_rad(angB)) / sin(_rad(angA));
        return _ex(
          'g11scl${i + 1}',
          Strand.spatial,
          'Sine and cosine laws',
          'In a non right triangle, side a = ${_f(a)} is opposite a ${_f(angA)} degree angle. Angle B is ${_f(angB)} degrees. Find side b, to two decimal places.',
          ans,
          [
            'By the sine law, b = a × sin B ÷ sin A.',
            'b = ${_f(a)} × ${_f4(sin(_rad(angB)))} ÷ ${_f4(sin(_rad(angA)))}.',
            'Side b is ${_f(ans)}.',
          ],
          'The sine law pairs each side with its opposite angle.',
          deltas: const [1, -1, 0.5, -0.5, 2, -2],
        );
      }(),
  ];
}

List<MathExercise> _periodic() {
  // (B in y = sin(Bx) degrees, or value question data)
  const items = [(2, 0), (3, 0), (4, 0), (6, 0), (1, 0), (5, 0), (8, 0), (10, 0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (b, _) = items[i];
        final ans = 360.0 / b;
        return _ex(
          'g11per${i + 1}',
          Strand.spatial,
          'Periodic behaviour',
          'The function y = sin(${b}x), with x in degrees, repeats in cycles. What is its period, in degrees?',
          ans,
          [
            'The period is 360 divided by the number multiplying x.',
            'Period = 360 ÷ $b = ${_f(ans)}.',
            'The period is ${_f(ans)} degrees.',
          ],
          'A bigger multiplier means a shorter period.',
          deltas: const [10, -10, 30, -30, 60, -60],
        );
      }(),
  ];
}

List<MathExercise> _arithmetic() {
  // (first term, difference, n)
  const items = [(3, 4, 10), (7, -2, 12), (5, 6, 8), (20, 3, 15), (2, 9, 7), (11, -5, 9), (4, 7, 20), (15, 1, 25)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, d, n) = items[i];
        final askSum = i.isOdd;
        final nth = a + (n - 1) * d;
        final ans = (askSum ? n * (a + nth) / 2 : nth).toDouble();
        return _ex(
          'g11ar${i + 1}',
          Strand.number,
          'Arithmetic sequences and series',
          askSum
              ? 'An arithmetic sequence starts at ${_si(a)} with common difference ${_si(d)}. What is the sum of the first $n terms?'
              : 'An arithmetic sequence starts at ${_si(a)} with common difference ${_si(d)}. What is the ${ordinal(n)} term?',
          ans,
          [
            'The ${ordinal(n)} term is a + (n $minus 1)d = ${_si(a)} + ${n - 1} × ${_si(d)} = ${_si(nth)}.',
            if (askSum) 'The sum is n over 2 times the first plus the last term: $n ÷ 2 × (${_si(a)} + ${_si(nth)}) = ${_f(ans)}.',
            askSum ? 'The sum is ${_f(ans)}.' : 'The ${ordinal(n)} term is ${_f(ans)}.',
          ],
          'Use t sub n equals a plus n minus 1 times d.',
          deltas: const [5, -5, 10, -10, 20, -20],
        );
      }(),
  ];
}

List<MathExercise> _geometric() {
  // (first term, ratio, n)
  const items = [(2, 3, 5), (5, 2, 6), (3, -2, 4), (100, 0, 1), (7, 3, 4), (4, 5, 3), (9, 2, 5), (6, -3, 3)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, r, n) = items[i];
        if (i == 3) {
          // Simple doubling count instead of a zero ratio.
          final ans = 100 * pow(2, 5).toDouble();
          return _ex(
            'g11geo${i + 1}',
            Strand.number,
            'Geometric sequences and series',
            'A geometric sequence starts at 100 and doubles each term. What is the 6th term?',
            ans,
            [
              'Each term multiplies by 2, so the 6th term is 100 × 2^5.',
              '100 × 32 = ${_f(ans)}.',
              'The 6th term is ${_f(ans)}.',
            ],
            'Multiply by the ratio once for each step.',
            deltas: const [100, -100, 200, -200, 400, -400],
          );
        }
        final askSum = i.isOdd;
        final nth = a * pow(r, n - 1);
        final sum = a * (pow(r, n) - 1) / (r - 1);
        final ans = (askSum ? sum : nth).toDouble();
        return _ex(
          'g11geo${i + 1}',
          Strand.number,
          'Geometric sequences and series',
          askSum
              ? 'A geometric sequence starts at ${_si(a)} with common ratio ${_si(r)}. What is the sum of the first $n terms?'
              : 'A geometric sequence starts at ${_si(a)} with common ratio ${_si(r)}. What is the ${ordinal(n)} term?',
          ans,
          [
            'The ${ordinal(n)} term is a times r to the power ${n - 1}: ${_si(a)} × ${_si(r)}^${n - 1} = ${_f(nth)}.',
            if (askSum) 'The sum formula gives a(r^n $minus 1) ÷ (r $minus 1) = ${_f(sum)}.',
            askSum ? 'The sum is ${_f(ans)}.' : 'The ${ordinal(n)} term is ${_f(ans)}.',
          ],
          'Geometric means multiply by the same ratio each step.',
          deltas: const [10, -10, 25, -25, 50, -50],
        );
      }(),
  ];
}

List<MathExercise> _annuity() {
  // (payment, rate per period, periods); FV = PMT ((1+i)^n minus 1) / i
  const items = [(100.0, 0.05, 4), (200.0, 0.04, 5), (50.0, 0.06, 3), (150.0, 0.03, 6), (250.0, 0.05, 4), (80.0, 0.045, 5), (120.0, 0.025, 8), (300.0, 0.02, 10)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (pmt, r, n) = items[i];
        final ans = pmt * (pow(1 + r, n) - 1) / r;
        return _ex(
          'g11an${i + 1}',
          Strand.financial,
          'Annuities and future value',
          'Deposits of \$${_f(pmt)} are made at the end of each period for $n periods at ${_f(r * 100)} percent per period. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, what is the future value, to two decimal places, in dollars?',
          ans,
          [
            'Put PMT = ${_f(pmt)}, i = ${_f4(r)}, and n = $n into the formula.',
            'FV = ${_f(pmt)} × (${_f4(pow(1 + r, n))} $minus 1) ÷ ${_f(r)}.',
            'The future value is \$${_f(ans)}.',
          ],
          'Each deposit grows for the periods after it is made.',
          deltas: const [25, -25, 100, -100, 250, -250],
        );
      }(),
  ];
}

List<MathExercise> _mortgage() {
  // (principal, monthly rate, payments); M = P i (1+i)^n / ((1+i)^n minus 1)
  const items = [(200000.0, 0.004, 12), (150000.0, 0.005, 24), (300000.0, 0.0035, 12), (120000.0, 0.0045, 36), (250000.0, 0.005, 12), (180000.0, 0.003, 24), (90000.0, 0.006, 12), (400000.0, 0.0042, 24)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, r, n) = items[i];
        final growth = pow(1 + r, n).toDouble();
        final ans = p * r * growth / (growth - 1);
        return _ex(
          'g11mo${i + 1}',
          Strand.financial,
          'Mortgage payments',
          'A mortgage of \$${fmtInt(p.toInt())} has a monthly rate of ${_f(r * 100)} percent and $n monthly payments. Using M = P × i(1 + i)^n ÷ ((1 + i)^n $minus 1), what is the monthly payment, to two decimal places, in dollars?',
          ans,
          [
            'Here (1 + i)^n = ${_f4(growth)}.',
            'M = ${_f(p)} × ${_f4(r)} × ${_f4(growth)} ÷ ${_f4(growth - 1)}.',
            'The monthly payment is \$${_f(ans)}.',
          ],
          'Use the formula exactly as given, one piece at a time.',
          deltas: const [25, -25, 100, -100, 250, -250],
        );
      }(),
  ];
}

List<MathExercise> _examFunctions() {
  const items = [(2, 1, 3), (3, -2, 5), (1, 4, 2), (5, 0, 6), (4, 3, 1), (2, -5, 4), (6, 2, 3), (3, 7, 2)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, x) = items[i];
        switch (i % 4) {
          case 0:
            final ans = (a * x * x + b).toDouble();
            return _ex(
              'g11ef${i + 1}',
              Strand.algebra,
              'Exam readiness: functions',
              'For f(x) = ${a}x² ${_term(b)}, what is f(${_si(x)})?',
              ans,
              [
                'Substitute ${_si(x)} for x.',
                'f(${_si(x)}) = ${a * x * x} ${_term(b)} = ${_f(ans)}.',
                'f(${_si(x)}) is ${_f(ans)}.',
              ],
              'Exponents come before multiplication.',
            );
          case 1:
            final y0 = a * x + b;
            final ans = x.toDouble();
            return _ex(
              'g11ef${i + 1}',
              Strand.algebra,
              'Exam readiness: functions',
              'For f(x) = ${a}x ${_term(b)}, the inverse of f sends $y0 to what number?',
              ans,
              [
                'The inverse undoes f, and f(${_si(x)}) = $y0.',
                'So the inverse sends $y0 back to ${_si(x)}.',
                'The answer is ${_f(ans)}.',
              ],
              'Find the input that produces the given output.',
            );
          case 2:
            final ans = (a * a - 4 * b).toDouble();
            return _ex(
              'g11ef${i + 1}',
              Strand.algebra,
              'Exam readiness: functions',
              'What is the discriminant of x² ${_term(a)}x ${_term(b)} = 0?',
              ans,
              [
                'The discriminant is b² $minus 4ac with a = 1, b = ${_si(a)}, and c = ${_si(b)}.',
                'Discriminant = ${a * a} $minus ${4 * b} = ${_f(ans)}.',
                'The discriminant is ${_f(ans)}.',
              ],
              'Discriminant equals b squared minus 4ac.',
            );
          default:
            final ans = a.toDouble();
            return _ex(
              'g11ef${i + 1}',
              Strand.algebra,
              'Exam readiness: functions',
              'The function f(x) = 1 ÷ (x $minus ${_si(a)}) is undefined at one x value. What is that value?',
              ans,
              [
                'A fraction is undefined when its bottom is zero.',
                'x $minus ${_si(a)} = 0 gives x = ${_si(a)}.',
                'The function is undefined at x = ${_f(ans)}.',
              ],
              'Set the bottom of the fraction equal to zero.',
            );
        }
      }(),
  ];
}

List<MathExercise> get grade11WordProblems => [
      ..._wpGrowth11(),
      ..._wpSequences11(),
      ..._wpFinance11(),
      ..._wpFunctions11(),
    ];

List<MathExercise> _wpGrowth11() {
  const items = [(2500.0, 6.0, 3, true), (4000.0, 15.0, 2, false), (750.0, 8.0, 4, true)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (start, pct, years, grows) = items[i];
        final factor = grows ? 1 + pct / 100 : 1 - pct / 100;
        final ans = start * pow(factor, years);
        return wordProblem(
          id: 'g11w${i + 1}',
          grade: GradeLevel.eleven,
          strand: Strand.number,
          topic: 'Exponential growth and decay',
          question:
              'A town has ${_f(start)} residents. The population ${grows ? 'grows' : 'shrinks'} by ${_f(pct)} percent each year. How many residents are there after $years years, to two decimal places?',
          answerValue: ans,
          steps: [
            'The yearly multiplier is ${_f(factor)}.',
            'Population = ${_f(start)} × ${_f(factor)}^$years = ${_f(ans)}.',
            'There are ${_f(ans)} residents.',
          ],
          hint: 'Build the yearly multiplier first.',
        );
      }(),
  ];
}

List<MathExercise> _wpSequences11() {
  const items = [(12, 8, 15), (6, 5, 20), (9, 11, 12)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, d, n) = items[i];
        final ans = (n * (2 * a + (n - 1) * d) / 2).toDouble();
        return wordProblem(
          id: 'g11w${i + 4}',
          grade: GradeLevel.eleven,
          strand: Strand.number,
          topic: 'Arithmetic sequences and series',
          question:
              'A theatre has $a seats in the first row, and each row after has $d more seats than the row before. How many seats are there in total in the first $n rows?',
          answerValue: ans,
          steps: [
            'The last row has ${_si(a)} + ${n - 1} × $d = ${_si(a + (n - 1) * d)} seats.',
            'The total is $n ÷ 2 × (${_si(a)} + ${_si(a + (n - 1) * d)}) = ${_f(ans)}.',
            'There are ${_f(ans)} seats in total.',
          ],
          hint: 'Find the last row first, then use the sum formula.',
        );
      }(),
  ];
}

List<MathExercise> _wpFinance11() {
  const items = [(200.0, 0.04, 5), (100.0, 0.05, 6)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (pmt, r, n) = items[i];
        final ans = pmt * (pow(1 + r, n) - 1) / r;
        return wordProblem(
          id: 'g11w${i + 7}',
          grade: GradeLevel.eleven,
          strand: Strand.financial,
          topic: 'Annuities and future value',
          question:
              'Priya deposits \$${_f(pmt)} at the end of each year for $n years into an account paying ${_f(r * 100)} percent per year. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, how much is in the account at the end, to two decimal places, in dollars?',
          answerValue: ans,
          steps: [
            'Put PMT = ${_f(pmt)}, i = ${_f4(r)}, and n = $n into the formula.',
            'FV = ${_f(pmt)} × (${_f4(pow(1 + r, n))} $minus 1) ÷ ${_f(r)} = ${_f(ans)}.',
            'The account holds \$${_f(ans)}.',
          ],
          hint: 'Use the annuity formula as given.',
        );
      }(),
  ];
}

List<MathExercise> _wpFunctions11() {
  const items = [(45.0, 12.0, 6), (60.0, 9.5, 8)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (fixed, perKm, km) = items[i];
        final ans = fixed + perKm * km;
        return wordProblem(
          id: 'g11w${i + 9}',
          grade: GradeLevel.eleven,
          strand: Strand.algebra,
          topic: 'Evaluating functions',
          question:
              'A delivery service charges C(d) = ${_f(fixed)} + ${_f(perKm)}d dollars for a trip of d kilometres. What is the charge for a trip of ${_f(km)} kilometres, in dollars?',
          answerValue: ans,
          steps: [
            'Put d = ${_f(km)} into the cost function.',
            'C(${_f(km)}) = ${_f(fixed)} + ${_f(perKm)} × ${_f(km)} = ${_f(fixed)} + ${_f(perKm * km)}.',
            'The charge is \$${_f(ans)}.',
          ],
          hint: 'Substitute the distance into the function.',
        );
      }(),
  ];
}
