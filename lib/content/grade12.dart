// Grade 12 content, Ontario MHF4U, MCV4U, and MDM4U.
// Polynomial and rational functions, exponentials and logarithms,
// trigonometric functions, combinatorics and probability, data,
// vectors, and introductory calculus. All user facing text avoids
// dashes. Answers are computed in code from the operands.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade12Drills => [
      ..._evalPoly(),
      ..._endBehaviour(),
      ..._factorTheorem(),
      ..._avgRate(),
      ..._logEval(),
      ..._logLaws(),
      ..._solveExp(),
      ..._logApps(),
      ..._radians(),
      ..._specialAngles(),
      ..._ampPeriod(),
      ..._sinusoidModel(),
      ..._permComb(),
      ..._probCounting(),
      ..._expectedValue(),
      ..._meanSd(),
      ..._normalDist(),
      ..._vectors(),
      ..._derivatives(),
      ..._sinkingLoan(),
      ..._examAdvanced(),
    ];

const Set<String> grade12McTopics = {
  '12|End behaviour of polynomials',
  '12|Normal distribution',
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

int _fact(int n) {
  var out = 1;
  for (var k = 2; k <= n; k++) {
    out *= k;
  }
  return out;
}

int _nCr(int n, int r) => _fact(n) ~/ (_fact(r) * _fact(n - r));
int _nPr(int n, int r) => _fact(n) ~/ _fact(n - r);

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

List<MathExercise> _evalPoly() {
  // f(x) = a x cubed + b x squared + c x + d at x.
  const items = [
    (1, 2, 0, 3, 2),
    (2, -1, 4, 0, 3),
    (1, 0, -5, 2, 1),
    (3, 1, 2, -4, 2),
    (1, -3, 3, 5, 4),
    (2, 2, -6, 1, 2),
    (1, 4, 1, 0, 3),
    (4, 0, 2, -7, 1),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, c, d, x) = items[i];
        final ans = (a * x * x * x + b * x * x + c * x + d).toDouble();
        return _ex(
          'g12ep${i + 1}',
          Strand.algebra,
          'Evaluating polynomials',
          'For f(x) = ${a}x³ ${_term(b)}x² ${_term(c)}x ${_term(d)}, what is f(${_si(x)})?',
          ans,
          [
            'Put ${_si(x)} in place of x. Powers first: ${_si(x)}² = ${x * x} and ${_si(x)}³ = ${x * x * x}.',
            'f(${_si(x)}) = ${a * x * x * x} ${_term(b * x * x)} ${_term(c * x)} ${_term(d)}.',
            'f(${_si(x)}) = ${_f(ans)}.',
          ],
          'Compute the powers before multiplying.',
        );
      }(),
  ];
}

List<MathExercise> _endBehaviour() {
  const items = [
    (
      'What is the end behaviour of f(x) = 2x³ $minus 5x + 1?',
      'As x grows large positive, y grows large positive; as x grows large negative, y grows large negative',
      [
        'As x grows large positive, y grows large negative; as x grows large negative, y grows large positive',
        'Both ends grow large positive',
        'Both ends grow large negative',
      ],
    ),
    (
      'What is the end behaviour of f(x) = $minus x⁴ + 3x²?',
      'Both ends grow large negative',
      ['Both ends grow large positive', 'The left end grows large positive and the right end grows large negative', 'The graph levels off at y = 0'],
    ),
    (
      'What is the end behaviour of f(x) = x⁴ $minus 2x³ + x?',
      'Both ends grow large positive',
      ['Both ends grow large negative', 'The left end grows large negative and the right end grows large positive', 'The graph levels off at y = 0'],
    ),
    (
      'What is the end behaviour of f(x) = $minus 3x⁵ + x²?',
      'As x grows large positive, y grows large negative; as x grows large negative, y grows large positive',
      [
        'As x grows large positive, y grows large positive; as x grows large negative, y grows large negative',
        'Both ends grow large positive',
        'Both ends grow large negative',
      ],
    ),
    (
      'A polynomial has even degree and a positive leading coefficient. What happens at both ends?',
      'Both ends grow large positive',
      ['Both ends grow large negative', 'The ends go in opposite directions', 'The graph crosses the x axis at both ends'],
    ),
    (
      'A polynomial has odd degree and a negative leading coefficient. What happens as x grows large positive?',
      'y grows large negative',
      ['y grows large positive', 'y approaches 3', 'y grows large positive then stops'],
    ),
    (
      'What decides the end behaviour of a polynomial?',
      'The degree and the sign of the leading coefficient',
      ['The constant term', 'The number of x intercepts', 'The middle coefficient'],
    ),
    (
      'What is the end behaviour of f(x) = 5x² $minus 8x + 4?',
      'Both ends grow large positive',
      ['Both ends grow large negative', 'The ends go in opposite directions', 'The graph levels off at y = 4'],
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g12eb${i + 1}',
        grade: GradeLevel.twelve,
        strand: Strand.algebra,
        topic: 'End behaviour of polynomials',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g12eb${i + 1}'),
        steps: [
          'End behaviour is decided by the term with the highest power.',
          'Even degree keeps both ends in the same direction, odd degree sends them in opposite directions, and the sign of the leading coefficient sets which way is up.',
          'The correct choice is: ${items[i].$2}.',
        ],
        hint: 'Look only at the highest power term.',
      ),
  ];
}

List<MathExercise> _factorTheorem() {
  // Remainder when f is divided by (x minus a) equals f(a). f(x) = p x squared + q x + r.
  const items = [
    (1, 3, 2, 2),
    (2, -1, 5, 3),
    (1, 0, -4, 1),
    (3, 2, 1, 2),
    (1, -5, 6, 4),
    (2, 4, -3, 1),
    (1, 7, 0, 3),
    (4, -2, 8, 2),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, q, r, a) = items[i];
        final ans = (p * a * a + q * a + r).toDouble();
        return _ex(
          'g12ft${i + 1}',
          Strand.algebra,
          'The factor theorem',
          'What is the remainder when f(x) = ${p}x² ${_term(q)}x ${_term(r)} is divided by (x $minus ${_si(a)})?',
          ans,
          [
            'The remainder theorem says the remainder equals f(${_si(a)}).',
            'f(${_si(a)}) = ${p * a * a} ${_term(q * a)} ${_term(r)}.',
            'The remainder is ${_f(ans)}.',
          ],
          'Evaluate the polynomial at the root of the divisor.',
        );
      }(),
  ];
}

List<MathExercise> _avgRate() {
  // f(x) = a x squared + b x + c, average rate from x1 to x2.
  const items = [
    (1, 0, 0, 1, 3),
    (2, 1, 0, 0, 2),
    (1, -4, 5, 2, 4),
    (3, 0, 2, 1, 2),
    (1, 2, -3, 0, 5),
    (2, -3, 1, 1, 4),
    (1, 0, 7, 3, 6),
    (4, 1, 0, 0, 1),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, c, x1, x2) = items[i];
        double fv(int x) => (a * x * x + b * x + c).toDouble();
        final ans = (fv(x2) - fv(x1)) / (x2 - x1);
        return _ex(
          'g12ar${i + 1}',
          Strand.algebra,
          'Rates of change and derivatives',
          'For f(x) = ${a}x² ${_term(b)}x ${_term(c)}, what is the average rate of change from x = ${_si(x1)} to x = ${_si(x2)}?',
          ans,
          [
            'Evaluate at both ends: f(${_si(x1)}) = ${_f(fv(x1))} and f(${_si(x2)}) = ${_f(fv(x2))}.',
            'Average rate = (${_f(fv(x2))} $minus ${_f(fv(x1))}) ÷ (${_si(x2)} $minus ${_si(x1)}).',
            'The average rate of change is ${_f(ans)}.',
          ],
          'It is the slope of the line joining the two points.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _logEval() {
  // (base, value) where value is an exact power of the base.
  const items = [(2, 32), (3, 27), (10, 1000), (5, 125), (2, 64), (4, 16), (9, 81), (7, 49)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, value) = items[i];
        final ans = (log(value) / log(base)).roundToDouble();
        return _ex(
          'g12le${i + 1}',
          Strand.algebra,
          'Evaluating logarithms',
          'What is log base $base of $value?',
          ans,
          [
            'Ask: $base raised to what power gives $value?',
            '$base^${_f(ans)} = $value.',
            'So log base $base of $value is ${_f(ans)}.',
          ],
          'A logarithm is an exponent in disguise.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _logLaws() {
  // log base b of x plus log base b of y equals log base b of xy, an exact power.
  const items = [(2, 4, 8), (3, 3, 9), (10, 100, 10), (5, 5, 25), (2, 16, 4), (4, 4, 16), (9, 9, 9), (6, 6, 36)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, x, y) = items[i];
        final ans = (log(x * y) / log(base)).roundToDouble();
        return _ex(
          'g12ll${i + 1}',
          Strand.algebra,
          'Logarithm laws',
          'What is log base $base of $x plus log base $base of $y?',
          ans,
          [
            'Adding logarithms with the same base means multiplying the values: log base $base of ${x * y}.',
            '$base^${_f(ans)} = ${x * y}.',
            'The sum is ${_f(ans)}.',
          ],
          'The product law turns addition of logs into one log of a product.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _solveExp() {
  // (base, shift, exponent): base^(x + shift) = base^exponent.
  const items = [(2, 0, 6), (3, 1, 4), (5, 0, 3), (2, 2, 7), (10, 0, 4), (4, 1, 3), (3, -1, 5), (7, 0, 2)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, shift, exp) = items[i];
        final target = pow(base, exp).toInt();
        final ans = (exp - shift).toDouble();
        return _ex(
          'g12se${i + 1}',
          Strand.algebra,
          'Solving exponential equations',
          'Solve $base^(x ${_term(shift)}) = $target.',
          ans,
          [
            'Write the right side as a power of $base: $target = $base^$exp.',
            'With equal bases, the exponents are equal: x ${_term(shift)} = $exp.',
            'x = ${_f(ans)}.',
          ],
          'Get both sides to the same base.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _logApps() {
  // pH: concentration 10 to the negative p; Richter: intensity 10 to the k times a base quake.
  const items = [(3, 0), (5, 0), (7, 0), (2, 0), (6, 0), (4, 0), (1, 0), (8, 0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, _) = items[i];
        if (i.isEven) {
          final ans = p.toDouble();
          return _ex(
            'g12la${i + 1}',
            Strand.algebra,
            'Logarithm applications',
            'A solution has hydrogen ion concentration 10^($minus$p) moles per litre. Using pH = $minus log of the concentration, what is the pH?',
            ans,
            [
              'pH = $minus log(10^($minus$p)).',
              'The log base 10 of 10^($minus$p) is ${_si(-p)}, and negating gives ${_f(ans)}.',
              'The pH is ${_f(ans)}.',
            ],
            'Log base 10 undoes the power of 10.',
            deltas: const [1, -1, 2, -2, 0.5, -0.5],
          );
        }
        return _ex(
          'g12la${i + 1}',
          Strand.algebra,
          'Logarithm applications',
          'An earthquake measures $p on the Richter scale, where each whole step means 10 times the intensity. How many times more intense is it than a magnitude 0 quake?',
          pow(10, p).toDouble(),
          [
            'Each step multiplies intensity by 10, so $p steps multiply by 10^$p.',
            '10^$p = ${_f(pow(10, p))}.',
            'It is ${_f(pow(10, p))} times more intense.',
          ],
          'Count the multiplications of 10.',
          deltas: const [10, -10, 100, -100, 1000, -1000],
        );
      }(),
  ];
}

List<MathExercise> _radians() {
  const items = [180.0, 90.0, 45.0, 60.0, 120.0, 30.0, 270.0, 150.0];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final deg = items[i];
        final ans = deg * pi / 180;
        return _ex(
          'g12rad${i + 1}',
          Strand.spatial,
          'Radians and degrees',
          'Convert ${_f(deg)} degrees to radians, to two decimal places.',
          ans,
          [
            'Multiply by pi over 180.',
            '${_f(deg)} × pi ÷ 180 = ${_f(ans)}.',
            'The angle is ${_f(ans)} radians.',
          ],
          'A full turn is 2 pi radians and also 360 degrees.',
          deltas: const [0.5, -0.5, 1, -1, 0.25, -0.25],
        );
      }(),
  ];
}

List<MathExercise> _specialAngles() {
  // (function, degrees)
  const items = [
    ('sin', 30.0),
    ('cos', 60.0),
    ('sin', 90.0),
    ('cos', 0.0),
    ('sin', 45.0),
    ('cos', 45.0),
    ('sin', 60.0),
    ('cos', 30.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (name, deg) = items[i];
        final ans = name == 'sin' ? sin(_rad(deg)) : cos(_rad(deg));
        return _ex(
          'g12sa${i + 1}',
          Strand.spatial,
          'Exact trig values at special angles',
          'What is $name ${_f(deg)} degrees, to two decimal places?',
          ans,
          [
            '${_f(deg)} degrees is a special angle worth knowing exactly.',
            '$name ${_f(deg)}° = ${_f(ans)} to two decimal places.',
            'The value is ${_f(ans)}.',
          ],
          'Picture the 30 60 90 or 45 45 90 triangle.',
          deltas: const [0.1, -0.1, 0.5, -0.5, 0.13, -0.13],
        );
      }(),
  ];
}

List<MathExercise> _ampPeriod() {
  // y = A sin(B(x minus d)) + k; ask amplitude, period, phase shift, or midline in rotation.
  const items = [
    (3, 2, 1, 4),
    (5, 1, 2, 0),
    (2, 4, 3, 6),
    (4, 3, 0, 2),
    (6, 2, 5, 1),
    (1, 6, 2, 3),
    (7, 5, 4, 8),
    (8, 10, 1, 5),
  ];
  const asks = ['amplitude', 'period in degrees', 'phase shift in degrees', 'midline value'];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, d, k) = items[i];
        final which = i % 4;
        final values = [a.toDouble(), 360.0 / b, d.toDouble(), k.toDouble()];
        final ans = values[which];
        return _ex(
          'g12ap${i + 1}',
          Strand.spatial,
          'Amplitude period and phase shift',
          'For y = ${_si(a)} sin($b(x $minus ${_si(d)})) ${_term(k)}, with x in degrees, what is the ${asks[which]}?',
          ans,
          [
            'In y = A sin(B(x $minus d)) + k, the amplitude is A, the period is 360 over B, the phase shift is d, and the midline is y = k.',
            'Here A = ${_si(a)}, B = ${_si(b)}, d = ${_si(d)}, and k = ${_si(k)}.',
            'The ${asks[which]} is ${_f(ans)}.',
          ],
          'Match each letter of the model with its meaning.',
          deltas: const [1, -1, 10, -10, 30, -30],
        );
      }(),
  ];
}

List<MathExercise> _sinusoidModel() {
  // height = A sin(B t) + D where B t hits a special angle.
  const items = [
    (4.0, 30.0, 10.0, 1.0),
    (5.0, 90.0, 12.0, 1.0),
    (3.0, 60.0, 8.0, 2.0),
    (6.0, 30.0, 20.0, 3.0),
    (2.0, 45.0, 5.0, 4.0),
    (8.0, 90.0, 15.0, 0.5),
    (5.0, 60.0, 9.0, 2.0),
    (7.0, 45.0, 11.0, 1.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, ang, d, t) = items[i];
        final b = ang / t;
        final ans = a * sin(_rad(ang)) + d;
        return _ex(
          'g12sm${i + 1}',
          Strand.spatial,
          'Sinusoidal models',
          'A Ferris wheel seat height in metres is h(t) = ${_f(a)} sin(${_f(b)}t) + ${_f(d)}, with the angle in degrees. What is the height at t = ${_f(t)}, to two decimal places, in metres?',
          ans,
          [
            'The angle is ${_f(b)} × ${_f(t)} = ${_f(ang)} degrees.',
            'h = ${_f(a)} × ${_f4(sin(_rad(ang)))} + ${_f(d)}.',
            'The height is ${_f(ans)} metres.',
          ],
          'Work out the angle first, then the sine.',
          deltas: const [1, -1, 0.5, -0.5, 2, -2],
        );
      }(),
  ];
}

List<MathExercise> _permComb() {
  // (n, r, permutations?)
  const items = [(5, 3, true), (6, 2, false), (8, 3, false), (7, 4, true), (9, 2, true), (10, 3, false), (6, 6, true), (12, 4, false)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (n, r, perm) = items[i];
        final ans = (perm ? _nPr(n, r) : _nCr(n, r)).toDouble();
        return _ex(
          'g12pc${i + 1}',
          Strand.data,
          'Permutations and combinations',
          perm
              ? 'In how many ways can $r ranked spots be filled from $n people, where order matters?'
              : 'In how many ways can a group of $r be chosen from $n people, where order does not matter?',
          ans,
          [
            perm
                ? 'Use permutations: $n P $r = $n! ÷ (${n - r})!.'
                : 'Use combinations: $n C $r = $n! ÷ ($r! × ${n - r}!).',
            perm
                ? '$n P $r = ${_f(ans)}.'
                : '$n C $r = ${_f(ans)}.',
            'There are ${_f(ans)} ways.',
          ],
          'Order matters means permutations; order does not matter means combinations.',
          deltas: const [10, -10, 20, -20, 60, -60],
        );
      }(),
  ];
}

List<MathExercise> _probCounting() {
  // (favourable, total) chosen so the probability is exact at two decimals.
  const items = [(3, 12), (2, 5), (5, 10), (1, 4), (7, 10), (4, 20), (3, 5), (9, 10)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (fav, total) = items[i];
        final ans = fav / total;
        return _ex(
          'g12pr${i + 1}',
          Strand.data,
          'Probability with counting',
          'A bag holds $total counters and $fav of them are red. One counter is drawn at random. What is the probability it is red, as a decimal?',
          ans,
          [
            'Probability equals favourable outcomes over total outcomes.',
            'P(red) = $fav ÷ $total = ${_f(ans)}.',
            'The probability is ${_f(ans)}.',
          ],
          'Count the favourable outcomes and the total outcomes.',
          deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2],
        );
      }(),
  ];
}

List<MathExercise> _expectedValue() {
  // (prize1, prob1, prize2, prob2) with the rest probability on prize 0.
  const items = [
    (10.0, 0.2, 4.0, 0.5),
    (20.0, 0.1, 5.0, 0.4),
    (50.0, 0.05, 10.0, 0.25),
    (8.0, 0.25, 2.0, 0.5),
    (100.0, 0.02, 20.0, 0.1),
    (6.0, 0.5, 3.0, 0.3),
    (30.0, 0.2, 12.0, 0.25),
    (15.0, 0.4, 5.0, 0.2),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (v1, p1, v2, p2) = items[i];
        final ans = v1 * p1 + v2 * p2;
        return _ex(
          'g12ev${i + 1}',
          Strand.data,
          'Expected value',
          'A game pays \$${_f(v1)} with probability ${_f(p1)}, pays \$${_f(v2)} with probability ${_f(p2)}, and pays nothing otherwise. What is the expected payout, in dollars?',
          ans,
          [
            'Multiply each prize by its probability and add.',
            'Expected value = ${_f(v1)} × ${_f(p1)} + ${_f(v2)} × ${_f(p2)} = ${_f(v1 * p1)} + ${_f(v2 * p2)}.',
            'The expected payout is \$${_f(ans)}.',
          ],
          'Expected value is a probability weighted average.',
          deltas: const [0.5, -0.5, 1, -1, 2, -2],
        );
      }(),
  ];
}

List<MathExercise> _meanSd() {
  const sets = [
    [2, 4, 4, 4, 5, 5, 7, 9],
    [1, 3, 5, 7, 9],
    [10, 12, 14, 16, 18],
    [3, 3, 6, 6, 7],
    [5, 5, 5, 10, 10],
    [2, 6, 10, 14, 18],
    [4, 8, 8, 10, 10],
    [1, 2, 3, 4, 5, 6, 7, 8],
  ];
  return [
    for (var i = 0; i < sets.length; i++)
      () {
        final data = sets[i];
        final mean = data.reduce((a, b) => a + b) / data.length;
        var sq = 0.0;
        for (final v in data) {
          sq += (v - mean) * (v - mean);
        }
        final sd = sqrt(sq / data.length);
        final askMean = i.isEven;
        final ans = askMean ? mean : sd;
        return _ex(
          'g12ms${i + 1}',
          Strand.data,
          'Mean and standard deviation',
          'For the data set ${data.join(', ')}, what is the ${askMean ? 'mean' : 'population standard deviation, to two decimal places'}?',
          ans,
          [
            'The mean is ${data.reduce((a, b) => a + b)} ÷ ${data.length} = ${_f(mean)}.',
            if (!askMean) 'Square each gap from the mean, average the squares to get ${_f(sq / data.length)}, then take the square root.',
            askMean ? 'The mean is ${_f(ans)}.' : 'The standard deviation is ${_f(ans)}.',
          ],
          askMean ? 'Add the values and divide by how many there are.' : 'Standard deviation measures the typical distance from the mean.',
          deltas: const [0.5, -0.5, 1, -1, 2, -2],
        );
      }(),
  ];
}

List<MathExercise> _normalDist() {
  const items = [
    (
      'Test scores are normally distributed. About what percent of scores lie within 1 standard deviation of the mean?',
      '68 percent',
      ['95 percent', '99.7 percent', '50 percent'],
    ),
    (
      'Heights are normally distributed. About what percent of people are within 2 standard deviations of the mean height?',
      '95 percent',
      ['68 percent', '99.7 percent', '34 percent'],
    ),
    (
      'A normal distribution has mean 70. One standard deviation is 5. About what percent of values lie between 70 and 75?',
      '34 percent',
      ['68 percent', '95 percent', '16 percent'],
    ),
    (
      'About what percent of a normal distribution lies more than 2 standard deviations above the mean?',
      '2.5 percent',
      ['5 percent', '16 percent', '34 percent'],
    ),
    (
      'About what percent of a normal distribution lies within 3 standard deviations of the mean?',
      '99.7 percent',
      ['95 percent', '68 percent', '90 percent'],
    ),
    (
      'A normal distribution has mean 100 and standard deviation 15. About what percent of values lie between 85 and 115?',
      '68 percent',
      ['95 percent', '34 percent', '99.7 percent'],
    ),
    (
      'About what percent of a normal distribution lies below a value 1 standard deviation above the mean?',
      '84 percent',
      ['68 percent', '50 percent', '97.5 percent'],
    ),
    (
      'A normal distribution has mean 50 and standard deviation 4. About what percent of values lie between 42 and 58?',
      '95 percent',
      ['68 percent', '34 percent', '99.7 percent'],
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g12nd${i + 1}',
        grade: GradeLevel.twelve,
        strand: Strand.data,
        topic: 'Normal distribution',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g12nd${i + 1}'),
        steps: [
          'Use the empirical rule: about 68 percent within 1 standard deviation, 95 percent within 2, and 99.7 percent within 3, split evenly on the two sides of the mean.',
          'Applying that rule to this question gives the answer.',
          'The correct choice is: ${items[i].$2}.',
        ],
        hint: 'Remember 68, 95, 99.7 and split at the mean.',
      ),
  ];
}

List<MathExercise> _vectors() {
  // (x component, y component) for magnitude; (magnitude, angle) for component in rotation.
  const items = [(3, 4), (6, 8), (5, 12), (8, 15), (9, 12), (12, 16), (7, 24), (20, 21)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x, y) = items[i];
        final ans = sqrt((x * x + y * y).toDouble());
        return _ex(
          'g12vec${i + 1}',
          Strand.spatial,
          'Vectors and components',
          'A vector has components (${_si(x)}, ${_si(y)}). What is its magnitude?',
          ans,
          [
            'Magnitude comes from Pythagoras: square both components and add.',
            'Magnitude² = ${x * x} + ${y * y} = ${x * x + y * y}.',
            'The magnitude is ${_f(ans)}.',
          ],
          'Treat the components as the sides of a right triangle.',
          deltas: const [1, -1, 2, -2, 5, -5],
        );
      }(),
  ];
}

List<MathExercise> _derivatives() {
  // f(x) = a x cubed + b x squared + c x + d; derivative at x0.
  const items = [
    (1, 2, 3, 0, 2),
    (2, 0, 5, 1, 1),
    (1, -3, 4, 2, 3),
    (3, 1, 0, 0, 1),
    (1, 0, -6, 5, 2),
    (2, 4, 1, 3, 2),
    (1, 5, 2, 0, 4),
    (4, -2, 7, 1, 1),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, c, d, x0) = items[i];
        final ans = (3 * a * x0 * x0 + 2 * b * x0 + c).toDouble();
        return _ex(
          'g12der${i + 1}',
          Strand.algebra,
          'Rates of change and derivatives',
          'For f(x) = ${a}x³ ${_term(b)}x² ${_term(c)}x ${_term(d)}, what is the value of the derivative at x = ${_si(x0)}?',
          ans,
          [
            'Differentiate term by term: the derivative is ${3 * a}x² ${_term(2 * b)}x ${_term(c)}.',
            'Put x = ${_si(x0)} in: ${3 * a * x0 * x0} ${_term(2 * b * x0)} ${_term(c)}.',
            'The derivative at x = ${_si(x0)} is ${_f(ans)}.',
          ],
          'Bring each exponent down and reduce it by one.',
        );
      }(),
  ];
}

List<MathExercise> _sinkingLoan() {
  // (future value, rate, periods, sinking?) PMT = FV i / ((1+i)^n minus 1); loan: PV i (1+i)^n / ((1+i)^n minus 1)
  const items = [
    (10000.0, 0.05, 4, true),
    (5000.0, 0.04, 3, true),
    (20000.0, 0.03, 5, true),
    (8000.0, 0.06, 4, true),
    (12000.0, 0.05, 3, false),
    (6000.0, 0.04, 5, false),
    (15000.0, 0.025, 4, false),
    (9000.0, 0.045, 6, false),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (amount, r, n, sinking) = items[i];
        final growth = pow(1 + r, n).toDouble();
        final ans = sinking ? amount * r / (growth - 1) : amount * r * growth / (growth - 1);
        return _ex(
          'g12sl${i + 1}',
          Strand.financial,
          'Sinking funds and loan payments',
          sinking
              ? 'A sinking fund must reach \$${_f(amount)} in $n periods at ${_f(r * 100)} percent per period. Using PMT = FV × i ÷ ((1 + i)^n $minus 1), what is the payment each period, to two decimal places, in dollars?'
              : 'A loan of \$${_f(amount)} is repaid over $n periods at ${_f(r * 100)} percent per period. Using PMT = PV × i(1 + i)^n ÷ ((1 + i)^n $minus 1), what is the payment each period, to two decimal places, in dollars?',
          ans,
          [
            'Here (1 + i)^n = ${_f4(growth)}.',
            sinking
                ? 'PMT = ${_f(amount)} × ${_f4(r)} ÷ ${_f4(growth - 1)}.'
                : 'PMT = ${_f(amount)} × ${_f4(r)} × ${_f4(growth)} ÷ ${_f4(growth - 1)}.',
            'The payment is \$${_f(ans)}.',
          ],
          'Use the formula exactly as given.',
          deltas: const [25, -25, 100, -100, 250, -250],
        );
      }(),
  ];
}

List<MathExercise> _examAdvanced() {
  const items = [(2, 8), (3, 9), (5, 25), (2, 4), (10, 100), (4, 64), (3, 27), (6, 36)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, value) = items[i];
        switch (i % 4) {
          case 0:
            final ans = (log(value) / log(base)).roundToDouble();
            return _ex(
              'g12ea${i + 1}',
              Strand.algebra,
              'Exam readiness: advanced functions',
              'What is log base $base of $value?',
              ans,
              [
                '$base raised to the power ${_f(ans)} equals $value.',
                'So log base $base of $value is ${_f(ans)}.',
                'The answer is ${_f(ans)}.',
              ],
              'A logarithm answers: what exponent?',
            );
          case 1:
            return _ex(
              'g12ea${i + 1}',
              Strand.algebra,
              'Exam readiness: advanced functions',
              'For f(x) = ${base}x² + 1, what is the average rate of change from x = 0 to x = $value?',
              (base * value).toDouble(),
              [
                'f(0) = 1 and f($value) = ${base * value * value + 1}.',
                'Average rate = (${base * value * value + 1} $minus 1) ÷ $value = ${base * value}.',
                'The average rate of change is ${_f(base * value)}.',
              ],
              'Divide the change in y by the change in x.',
            );
          case 2:
            final deg = value * 9.0;
            final ans = deg * pi / 180;
            return _ex(
              'g12ea${i + 1}',
              Strand.algebra,
              'Exam readiness: advanced functions',
              'Convert ${_f(deg)} degrees to radians, to two decimal places.',
              ans,
              [
                'Multiply by pi over 180.',
                '${_f(deg)} × pi ÷ 180 = ${_f(ans)}.',
                'The angle is ${_f(ans)} radians.',
              ],
              '180 degrees is pi radians.',
              deltas: const [0.5, -0.5, 1, -1, 0.25, -0.25],
            );
          default:
            final ans = (2 * value + base).toDouble();
            return _ex(
              'g12ea${i + 1}',
              Strand.algebra,
              'Exam readiness: advanced functions',
              'For f(x) = x² + ${base}x, what is the derivative at x = $value?',
              ans,
              [
                'The derivative is 2x + ${_si(base)}.',
                'At x = $value that is ${2 * value} + ${_si(base)} = ${_f(ans)}.',
                'The derivative is ${_f(ans)}.',
              ],
              'Differentiate, then substitute.',
            );
        }
      }(),
  ];
}

List<MathExercise> get grade12WordProblems => [
      ..._wpCounting12(),
      ..._wpData12(),
      ..._wpTrigVector12(),
      ..._wpLog12(),
    ];

List<MathExercise> _wpCounting12() {
  const items = [(8, 3), (10, 4), (7, 2)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (n, r) = items[i];
        final ans = _nCr(n, r).toDouble();
        return wordProblem(
          id: 'g12w${i + 1}',
          grade: GradeLevel.twelve,
          strand: Strand.data,
          topic: 'Permutations and combinations',
          question:
              'A coach must choose $r players from a squad of $n to form a practice group. Order does not matter. How many different groups are possible?',
          answerValue: ans,
          steps: [
            'Use combinations: $n C $r = $n! ÷ ($r! × ${n - r}!).',
            '$n C $r = ${_f(ans)}.',
            'There are ${_f(ans)} different groups.',
          ],
          hint: 'Choosing a group is a combination.',
        );
      }(),
  ];
}

List<MathExercise> _wpData12() {
  const items = [(10.0, 0.3, 4.0, 0.5), (25.0, 0.2, 5.0, 0.6)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (v1, p1, v2, p2) = items[i];
        final ans = v1 * p1 + v2 * p2;
        return wordProblem(
          id: 'g12w${i + 4}',
          grade: GradeLevel.twelve,
          strand: Strand.data,
          topic: 'Expected value',
          question:
              'A raffle ticket wins \$${_f(v1)} with probability ${_f(p1)}, wins \$${_f(v2)} with probability ${_f(p2)}, and wins nothing otherwise. What is the expected winnings per ticket, in dollars?',
          answerValue: ans,
          steps: [
            'Multiply each prize by its probability and add the results.',
            'Expected value = ${_f(v1 * p1)} + ${_f(v2 * p2)} = ${_f(ans)}.',
            'The expected winnings are \$${_f(ans)} per ticket.',
          ],
          hint: 'Weight each prize by its probability.',
        );
      }(),
  ];
}

List<MathExercise> _wpTrigVector12() {
  const items = [(30.0, 40.0), (9.0, 12.0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (east, north) = items[i];
        final ans = sqrt(east * east + north * north);
        return wordProblem(
          id: 'g12w${i + 6}',
          grade: GradeLevel.twelve,
          strand: Strand.spatial,
          topic: 'Vectors and components',
          question:
              'A boat sails ${_f(east)} kilometres east and then ${_f(north)} kilometres north. What is the magnitude of its displacement from the start, in kilometres?',
          answerValue: ans,
          steps: [
            'The displacement has components (${_f(east)}, ${_f(north)}).',
            'Magnitude² = ${_f(east * east)} + ${_f(north * north)} = ${_f(east * east + north * north)}.',
            'The magnitude is ${_f(ans)} kilometres.',
          ],
          hint: 'Use Pythagoras on the components.',
        );
      }(),
  ];
}

List<MathExercise> _wpLog12() {
  const items = [(4, 2), (6, 3)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, doublings) = items[i];
        if (i == 0) {
          return wordProblem(
            id: 'g12w${i + 8}',
            grade: GradeLevel.twelve,
            strand: Strand.algebra,
            topic: 'Logarithm applications',
            question:
                'Lemon juice has a hydrogen ion concentration of 10^($minus$p) moles per litre. Using pH = $minus log of the concentration, what is its pH?',
            answerValue: p.toDouble(),
            steps: [
              'pH = $minus log(10^($minus$p)).',
              'The log undoes the power, giving ${_si(-p)}, and negating gives ${_f(p)}.',
              'The pH is ${_f(p)}.',
            ],
            hint: 'Log base 10 of a power of 10 is the exponent.',
          );
        }
        final ans = pow(2, doublings).toDouble();
        return wordProblem(
          id: 'g12w${i + 8}',
          grade: GradeLevel.twelve,
          strand: Strand.algebra,
          topic: 'Logarithm applications',
          question:
              'A bacteria colony doubles every hour. Starting from 500 bacteria, how many are there after $doublings hours?',
          answerValue: 500 * ans,
          steps: [
            'After $doublings hours the count is multiplied by 2^$doublings = ${_f(ans)}.',
            '500 × ${_f(ans)} = ${_f(500 * ans)}.',
            'There are ${_f(500 * ans)} bacteria.',
          ],
          hint: 'Each hour multiplies the count by 2.',
        );
      }(),
  ];
}
