// Grade 10 content, Ontario MPM2D and MFM2P.
// Quadratics, analytic geometry, trigonometry, and systems.
// All user facing text avoids dashes. Answers are computed in
// code from the operands, never typed twice.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade10Drills => [
      ..._expandBinomials(),
      ..._factorRoots(),
      ..._solveSquare(),
      ..._vertexFactored(),
      ..._interceptsFactored(),
      ..._quadraticFormula(),
      ..._midpoint(),
      ..._distance(),
      ..._slope(),
      ..._lineIntercept(),
      ..._circleRadius(),
      ..._trigRatios(),
      ..._sineLaw(),
      ..._cosineLaw(),
      ..._elevation(),
      ..._systems(),
      ..._linearQuadratic(),
      ..._examQuadratics(),
      ..._examTrig(),
    ];

const Set<String> grade10McTopics = {
  '10|Linear and quadratic relations',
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
    grade: GradeLevel.ten,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: ans,
    options: numOptions(ans, deltas, id),
    steps: steps,
    hint: hint,
  );
}

List<MathExercise> _expandBinomials() {
  const items = [
    (3, 2, 5),
    (2, 4, 1),
    (4, -3, 2),
    (5, 1, -6),
    (1, -2, -5),
    (6, 3, 3),
    (2, -4, -1),
    (7, 5, -2),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x, a, b) = items[i];
        final ans = ((x + a) * (x + b)).toDouble();
        return _ex(
          'g10exp${i + 1}',
          Strand.algebra,
          'Expanding binomials',
          'When x = $x, what is the value of (x ${_term(a)})(x ${_term(b)})?',
          ans,
          [
            'Put $x in place of x in each bracket.',
            'The brackets become (${_si(x + a)}) and (${_si(x + b)}).',
            '${_si(x + a)} × ${_si(x + b)} = ${_f(ans)}, so the value is ${_f(ans)}.',
          ],
          'Work out each bracket first, then multiply.',
        );
      }(),
  ];
}

List<MathExercise> _factorRoots() {
  const items = [(2, 3), (4, 1), (-3, 5), (6, -2), (-4, -1), (7, 3), (-6, 2), (5, 5 - 9)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, q) = items[i];
        final b = p + q;
        final c = p * q;
        final r1 = -p;
        final r2 = -q;
        final larger = max(r1, r2).toDouble();
        return _ex(
          'g10fac${i + 1}',
          Strand.algebra,
          'Factoring simple trinomials',
          'The trinomial x² ${_term(b)}x ${_term(c)} factors into two brackets. When it is set equal to zero, what is the larger solution for x?',
          larger,
          [
            'Find two numbers that multiply to ${_si(c)} and add to ${_si(b)}: ${_si(p)} and ${_si(q)}.',
            'So x² ${_term(b)}x ${_term(c)} = (x ${_term(p)})(x ${_term(q)}).',
            'Setting each bracket to zero gives x = ${_si(r1)} or x = ${_si(r2)}.',
            'The larger solution is ${_f(larger)}.',
          ],
          'Look for two numbers that multiply to the last term and add to the middle number.',
        );
      }(),
  ];
}

List<MathExercise> _solveSquare() {
  const items = [9, 16, 25, 36, 49, 64, 81, 121];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final k = items[i];
        final ans = sqrt(k.toDouble());
        return _ex(
          'g10sq${i + 1}',
          Strand.algebra,
          'Solving x squared equals k',
          'Solve x² = $k. Give the positive solution.',
          ans,
          [
            'Take the square root of both sides.',
            'x = √$k, and √$k = ${_f(ans)}.',
            'The positive solution is ${_f(ans)}.',
          ],
          'Square rooting undoes squaring.',
        );
      }(),
  ];
}

List<MathExercise> _vertexFactored() {
  const items = [(1, 5), (2, 8), (-3, 3), (0, 6), (-4, 2), (3, 7), (-6, 0), (4, 10)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, q) = items[i];
        final r1 = -p;
        final r2 = -q;
        final ans = (r1 + r2) / 2;
        return _ex(
          'g10vtx${i + 1}',
          Strand.algebra,
          'Vertex from factored form',
          'For f(x) = (x ${_term(p)})(x ${_term(q)}), what is the x coordinate of the vertex?',
          ans,
          [
            'The zeros are where each bracket equals zero: x = ${_si(r1)} and x = ${_si(r2)}.',
            'The vertex sits halfway between the zeros.',
            '(${_si(r1)} + ${_si(r2)}) ÷ 2 = ${_f(ans)}, so the x coordinate of the vertex is ${_f(ans)}.',
          ],
          'The axis of symmetry is the midpoint of the two zeros.',
        );
      }(),
  ];
}

List<MathExercise> _interceptsFactored() {
  const items = [(2, 4), (3, -5), (-2, 6), (1, 9), (-3, -4), (5, 2), (7, -1), (-6, 3)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, q) = items[i];
        final ans = (p * q).toDouble();
        return _ex(
          'g10int${i + 1}',
          Strand.algebra,
          'Intercepts from factored form',
          'For f(x) = (x ${_term(p)})(x ${_term(q)}), what is the y intercept?',
          ans,
          [
            'The y intercept is the value of f(0).',
            'f(0) = (0 ${_term(p)})(0 ${_term(q)}) = (${_si(p)})(${_si(q)}).',
            '(${_si(p)}) × (${_si(q)}) = ${_f(ans)}, so the y intercept is ${_f(ans)}.',
          ],
          'Put x = 0 into the function.',
        );
      }(),
  ];
}

List<MathExercise> _quadraticFormula() {
  // (b, c) chosen so b squared minus 4c is a perfect square.
  const items = [(5, 6), (3, -4), (-7, 10), (1, -12), (8, 15), (-4, -5), (6, 8), (2, -24)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (b, c) = items[i];
        final disc = b * b - 4 * c;
        final root = sqrt(disc.toDouble());
        final ans = (-b + root) / 2;
        return _ex(
          'g10qf${i + 1}',
          Strand.algebra,
          'The quadratic formula',
          'Use the quadratic formula to solve x² ${_term(b)}x ${_term(c)} = 0. Give the larger solution.',
          ans,
          [
            'Here a = 1, b = ${_si(b)}, and c = ${_si(c)}.',
            'The discriminant is b² $minus 4ac = ${b * b} $minus (${_si(4 * c)}) = $disc.',
            '√$disc = ${_f(root)}.',
            'x = (${_si(-b)} + ${_f(root)}) ÷ 2 = ${_f(ans)}, so the larger solution is ${_f(ans)}.',
          ],
          'Substitute into x equals negative b plus or minus the square root of the discriminant, all over 2a.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _midpoint() {
  const items = [
    (0, 0, 4, 6, true),
    (2, 3, 8, 7, false),
    (-2, 4, 6, 4, true),
    (1, -3, 5, 5, false),
    (3, 2, 9, 10, true),
    (-4, -2, 2, 8, false),
    (5, 1, 11, 7, true),
    (0, 6, 6, 12, false),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x1, y1, x2, y2, askX) = items[i];
        final mx = (x1 + x2) / 2;
        final my = (y1 + y2) / 2;
        final ans = askX ? mx : my;
        return _ex(
          'g10mid${i + 1}',
          Strand.spatial,
          'Midpoint of a line segment',
          'What is the ${askX ? 'x' : 'y'} coordinate of the midpoint of the segment joining (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)})?',
          ans,
          [
            'Average the two ${askX ? 'x' : 'y'} coordinates.',
            '(${_si(askX ? x1 : y1)} + ${_si(askX ? x2 : y2)}) ÷ 2 = ${_f(ans)}.',
            'The ${askX ? 'x' : 'y'} coordinate of the midpoint is ${_f(ans)}.',
          ],
          'A midpoint is the average of the matching coordinates.',
        );
      }(),
  ];
}

List<MathExercise> _distance() {
  const items = [
    (0, 0, 3, 4),
    (1, 1, 7, 9),
    (2, 0, 7, 12),
    (0, 3, 8, 18),
    (-3, 0, 6, 12),
    (1, 2, 13, 18),
    (0, 0, 7, 24),
    (2, 5, 22, 26),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x1, y1, x2, y2) = items[i];
        final dx = x2 - x1;
        final dy = y2 - y1;
        final ans = sqrt((dx * dx + dy * dy).toDouble());
        return _ex(
          'g10dis${i + 1}',
          Strand.spatial,
          'Distance between two points',
          'What is the distance between (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)})?',
          ans,
          [
            'The horizontal change is ${_si(dx)} and the vertical change is ${_si(dy)}.',
            'By Pythagoras, distance² = ${dx * dx} + ${dy * dy} = ${dx * dx + dy * dy}.',
            'Distance = √${dx * dx + dy * dy} = ${_f(ans)}, so the distance is ${_f(ans)}.',
          ],
          'Use Pythagoras on the horizontal and vertical changes.',
        );
      }(),
  ];
}

List<MathExercise> _slope() {
  const items = [
    (0, 0, 2, 6),
    (1, 2, 4, 11),
    (0, 5, 3, -4),
    (2, 1, 6, 9),
    (3, 8, 5, 2),
    (1, 1, 5, 13),
    (4, 0, 7, 6),
    (0, 9, 4, 1),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x1, y1, x2, y2) = items[i];
        final ans = ((y2 - y1) / (x2 - x1)).toDouble();
        return _ex(
          'g10slo${i + 1}',
          Strand.spatial,
          'Slope of a line',
          'What is the slope of the line through (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)})?',
          ans,
          [
            'Slope is rise over run: change in y divided by change in x.',
            'Change in y is ${_si(y2 - y1)} and change in x is ${_si(x2 - x1)}.',
            '${_si(y2 - y1)} ÷ ${_si(x2 - x1)} = ${_f(ans)}, so the slope is ${_f(ans)}.',
          ],
          'Slope equals rise divided by run.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _lineIntercept() {
  const items = [(2, 1, 5), (3, 2, 4), (-1, 3, 7), (4, 0, 6), (2, 5, 3), (-2, 2, 9), (5, 1, 2), (1, 4, 8)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (m, x1, y1) = items[i];
        final ans = (y1 - m * x1).toDouble();
        return _ex(
          'g10lin${i + 1}',
          Strand.spatial,
          'Equation of a line',
          'A line has slope ${_si(m)} and passes through (${_si(x1)}, ${_si(y1)}). In y = mx + b, what is the value of b?',
          ans,
          [
            'Put the slope and the point into y = mx + b.',
            '${_si(y1)} = ${_si(m)} × ${_si(x1)} + b, so ${_si(y1)} = ${_si(m * x1)} + b.',
            'b = ${_si(y1)} $minus ${_si(m * x1)} = ${_f(ans)}, so b is ${_f(ans)}.',
          ],
          'Substitute the point into y = mx + b and solve for b.',
        );
      }(),
  ];
}

List<MathExercise> _circleRadius() {
  const items = [(3, 4), (6, 8), (5, 12), (8, 15), (9, 12), (12, 16), (7, 24), (20, 21)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x, y) = items[i];
        final r2 = x * x + y * y;
        final ans = sqrt(r2.toDouble());
        return _ex(
          'g10cir${i + 1}',
          Strand.spatial,
          'Equation of a circle',
          'A circle centred at the origin passes through (${_si(x)}, ${_si(y)}). Its equation is x² + y² = r². What is r?',
          ans,
          [
            'The radius is the distance from the origin to the point.',
            'r² = ${x * x} + ${y * y} = $r2.',
            'r = √$r2 = ${_f(ans)}, so r is ${_f(ans)}.',
          ],
          'The radius is the distance from the centre to the point.',
        );
      }(),
  ];
}

List<MathExercise> _trigRatios() {
  // (opposite, adjacent, hypotenuse, ratio name, numerator side, denominator side)
  const items = [
    (3, 4, 5, 'sin', 3, 5),
    (3, 4, 5, 'cos', 4, 5),
    (3, 4, 5, 'tan', 3, 4),
    (6, 8, 10, 'sin', 6, 10),
    (5, 12, 13, 'cos', 12, 13),
    (8, 15, 17, 'tan', 8, 15),
    (9, 12, 15, 'sin', 9, 15),
    (7, 24, 25, 'cos', 24, 25),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (opp, adj, hyp, name, num, den) = items[i];
        final ans = num / den;
        final def = name == 'sin'
            ? 'sine is opposite over hypotenuse'
            : name == 'cos'
                ? 'cosine is adjacent over hypotenuse'
                : 'tangent is opposite over adjacent';
        return _ex(
          'g10tr${i + 1}',
          Strand.spatial,
          'Sine cosine and tangent ratios',
          'In a right triangle, the side opposite angle A is $opp, the side adjacent to angle A is $adj, and the hypotenuse is $hyp. What is $name A, to two decimal places?',
          ans,
          [
            'Recall that $def.',
            '$name A = $num ÷ $den.',
            '$num ÷ $den = ${_f(ans)}, so $name A is ${_f(ans)}.',
          ],
          'Remember SOH CAH TOA.',
          deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2],
        );
      }(),
  ];
}

double _rad(double deg) => deg * pi / 180;

List<MathExercise> _sineLaw() {
  // (side a, angle A degrees, angle B degrees); answer is side b.
  const items = [
    (10.0, 30.0, 45.0),
    (8.0, 45.0, 60.0),
    (12.0, 60.0, 30.0),
    (6.0, 30.0, 90.0),
    (15.0, 90.0, 45.0),
    (9.0, 45.0, 45.0),
    (20.0, 60.0, 75.0),
    (7.0, 35.0, 55.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, angA, angB) = items[i];
        final ans = a * sin(_rad(angB)) / sin(_rad(angA));
        return _ex(
          'g10sl${i + 1}',
          Strand.spatial,
          'The sine law',
          'In a triangle, side a = ${_f(a)} is opposite a ${_f(angA)} degree angle, and angle B is ${_f(angB)} degrees. Use the sine law to find side b, to two decimal places.',
          ans,
          [
            'The sine law says b over sin B equals a over sin A.',
            'b = ${_f(a)} × sin ${_f(angB)}° ÷ sin ${_f(angA)}°.',
            'b = ${_f(a)} × ${_f4(sin(_rad(angB)))} ÷ ${_f4(sin(_rad(angA)))} = ${_f(ans)}, so side b is ${_f(ans)}.',
          ],
          'Match each side with the angle opposite it.',
          deltas: const [1, -1, 0.5, -0.5, 2, -2],
        );
      }(),
  ];
}

List<MathExercise> _cosineLaw() {
  // (side b, side c, included angle A degrees); answer is side a.
  const items = [
    (5.0, 7.0, 60.0),
    (6.0, 8.0, 90.0),
    (9.0, 4.0, 120.0),
    (10.0, 10.0, 60.0),
    (7.0, 5.0, 45.0),
    (12.0, 5.0, 90.0),
    (8.0, 6.0, 30.0),
    (11.0, 7.0, 100.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (b, c, angA) = items[i];
        final a2 = b * b + c * c - 2 * b * c * cos(_rad(angA));
        final ans = sqrt(a2);
        return _ex(
          'g10cl${i + 1}',
          Strand.spatial,
          'The cosine law',
          'In a triangle, sides b = ${_f(b)} and c = ${_f(c)} meet at an angle of ${_f(angA)} degrees. Use the cosine law to find the side opposite that angle, to two decimal places.',
          ans,
          [
            'The cosine law says a² = b² + c² $minus 2bc cos A.',
            'a² = ${_f(b * b)} + ${_f(c * c)} $minus ${_f(2 * b * c)} × ${_f4(cos(_rad(angA)))} = ${_f4(a2)}.',
            'a = √${_f4(a2)} = ${_f(ans)}, so the side is ${_f(ans)}.',
          ],
          'Use the cosine law when you know two sides and the angle between them.',
          deltas: const [1, -1, 0.5, -0.5, 2, -2],
        );
      }(),
  ];
}

List<MathExercise> _elevation() {
  const items = [(20.0, 30.0), (50.0, 45.0), (30.0, 60.0), (15.0, 40.0), (80.0, 25.0), (12.0, 55.0), (45.0, 35.0), (60.0, 50.0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (dist, ang) = items[i];
        final ans = dist * tan(_rad(ang));
        return _ex(
          'g10el${i + 1}',
          Strand.spatial,
          'Angles of elevation',
          'From a point ${_f(dist)} metres from the base of a tower, the angle of elevation to the top is ${_f(ang)} degrees. How tall is the tower, to two decimal places, in metres?',
          ans,
          [
            'Tangent links the height with the distance: tan ${_f(ang)}° = height ÷ ${_f(dist)}.',
            'Height = ${_f(dist)} × tan ${_f(ang)}°.',
            'Height = ${_f(dist)} × ${_f4(tan(_rad(ang)))} = ${_f(ans)}, so the tower is ${_f(ans)} metres tall.',
          ],
          'Draw the right triangle, then use tangent.',
          deltas: const [1, -1, 2, -2, 5, -5],
        );
      }(),
  ];
}

List<MathExercise> _systems() {
  // Solutions (x, y); system is x + y = s and x minus y = d.
  const items = [(5, 3), (7, 2), (4, 6), (9, 1), (6, 6), (3, 8), (10, 4), (8, 5)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x, y) = items[i];
        final s = x + y;
        final d = x - y;
        final askX = i.isEven;
        final ans = (askX ? x : y).toDouble();
        return _ex(
          'g10sys${i + 1}',
          Strand.algebra,
          'Systems of equations',
          'Solve the system x + y = $s and x $minus y = ${_si(d)}. What is ${askX ? 'x' : 'y'}?',
          ans,
          [
            'Add the two equations to eliminate ${askX ? 'y' : 'x'}.',
            askX
                ? 'Adding gives 2x = ${s + d}, so x = ${_si(x)}.'
                : 'Subtracting the second equation from the first gives 2y = ${s - d}, so y = ${_si(y)}.',
            'Checking: ${_si(x)} + ${_si(y)} = $s and ${_si(x)} $minus ${_si(y)} = ${_si(d)}.',
            'So ${askX ? 'x' : 'y'} is ${_f(ans)}.',
          ],
          'Adding the equations can eliminate one variable.',
          deltas: const [1, -1, 2, -2, 3, -3],
        );
      }(),
  ];
}

List<MathExercise> _linearQuadratic() {
  const items = [
    (
      'Which relation is quadratic?',
      'y = x² + 3x',
      ['y = 2x + 5', 'y = 4x', 'y = 10 $minus x'],
    ),
    (
      'A table has first differences that are all equal. What kind of relation is it?',
      'Linear',
      ['Quadratic', 'Exponential', 'Neither linear nor quadratic'],
    ),
    (
      'Which graph is a parabola?',
      'The graph of y = x² $minus 4',
      ['The graph of y = 3x + 1', 'The graph of y = 7', 'The graph of y = x'],
    ),
    (
      'Second differences of a table are constant and not zero. What kind of relation is it?',
      'Quadratic',
      ['Linear', 'Neither linear nor quadratic', 'Constant'],
    ),
    (
      'Which relation is linear?',
      'y = 5x $minus 2',
      ['y = x² + 1', 'y = 2x²', 'y = x² $minus x'],
    ),
    (
      'What is the shape of the graph of a quadratic relation?',
      'A parabola',
      ['A straight line', 'A circle', 'A V shape with straight sides'],
    ),
    (
      'Which equation has degree 2?',
      'y = 3x² + x $minus 5',
      ['y = 3x + 5', 'y = x $minus 5', 'y = 8'],
    ),
    (
      'A quadratic relation opens downward. What does that tell you about its graph?',
      'It has a maximum point',
      ['It has a minimum point', 'It is a straight line', 'It has no vertex'],
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g10lq${i + 1}',
        grade: GradeLevel.ten,
        strand: Strand.algebra,
        topic: 'Linear and quadratic relations',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g10lq${i + 1}'),
        steps: [
          'Linear relations have a constant rate of change and graph as straight lines.',
          'Quadratic relations involve x², graph as parabolas, and have constant second differences.',
          'The correct choice is: ${items[i].$2}.',
        ],
        hint: 'Look for x squared or for how the differences behave.',
      ),
  ];
}

List<MathExercise> _examQuadratics() {
  // Mixed review, computed in rotation.
  const bs = [6, -4, 10, 2, -8, 12, 4, -6];
  const cs = [5, 3, 9, -7, 7, 11, -5, 8];
  return [
    for (var i = 0; i < bs.length; i++)
      () {
        final b = bs[i];
        final c = cs[i];
        switch (i % 4) {
          case 0:
            final ans = (c - (b ~/ 2) * (b ~/ 2)).toDouble();
            return _ex(
              'g10eq${i + 1}',
              Strand.algebra,
              'Exam readiness: quadratics',
              'What is the minimum value of f(x) = x² ${_term(b)}x ${_term(c)}?',
              ans,
              [
                'The vertex is at x = ${_si(-b ~/ 2)}.',
                'f(${_si(-b ~/ 2)}) = ${(-b ~/ 2) * (-b ~/ 2)} ${_term(b * (-b ~/ 2))} ${_term(c)} = ${_f(ans)}.',
                'The minimum value is ${_f(ans)}.',
              ],
              'Find the vertex first, then evaluate.',
            );
          case 1:
            final ans = (-b).toDouble();
            return _ex(
              'g10eq${i + 1}',
              Strand.algebra,
              'Exam readiness: quadratics',
              'For f(x) = x² ${_term(b)}x ${_term(c)}, the two zeros add to what number?',
              ans,
              [
                'For x² + bx + c, the zeros add to negative b.',
                'Here b = ${_si(b)}, so the zeros add to ${_f(ans)}.',
                'The sum of the zeros is ${_f(ans)}.',
              ],
              'The sum of the zeros is the opposite of the middle coefficient.',
            );
          case 2:
            final t = i + 2;
            final ans = (t * t + b * t + c).toDouble();
            return _ex(
              'g10eq${i + 1}',
              Strand.algebra,
              'Exam readiness: quadratics',
              'What is f($t) for f(x) = x² ${_term(b)}x ${_term(c)}?',
              ans,
              [
                'Put $t in place of x.',
                'f($t) = ${t * t} ${_term(b * t)} ${_term(c)}.',
                'f($t) = ${_f(ans)}.',
              ],
              'Substitute carefully and watch the signs.',
            );
          default:
            final ans = c.toDouble();
            return _ex(
              'g10eq${i + 1}',
              Strand.algebra,
              'Exam readiness: quadratics',
              'What is the y intercept of f(x) = x² ${_term(b)}x ${_term(c)}?',
              ans,
              [
                'The y intercept is f(0).',
                'f(0) = 0 ${_term(0)} ${_term(c)} = ${_f(ans)}.',
                'The y intercept is ${_f(ans)}.',
              ],
              'Set x equal to zero.',
            );
        }
      }(),
  ];
}

List<MathExercise> _examTrig() {
  const items = [
    (20.0, 35.0),
    (9.0, 42.0),
    (14.0, 58.0),
    (25.0, 47.0),
    (11.0, 63.0),
    (30.0, 28.0),
    (8.0, 71.0),
    (16.0, 39.0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, ang) = items[i];
        if (i.isEven) {
          final ans = base * tan(_rad(ang));
          return _ex(
            'g10et${i + 1}',
            Strand.spatial,
            'Exam readiness: trigonometry',
            'A cliff is viewed from a boat ${_f(base)} metres from its base at an angle of elevation of ${_f(ang)} degrees. How tall is the cliff, to two decimal places, in metres?',
            ans,
            [
              'Use tangent: height = ${_f(base)} × tan ${_f(ang)}°.',
              'Height = ${_f(base)} × ${_f4(tan(_rad(ang)))} = ${_f(ans)}.',
              'The cliff is ${_f(ans)} metres tall.',
            ],
            'Tangent connects the opposite side with the adjacent side.',
            deltas: const [1, -1, 2, -2, 5, -5],
          );
        }
        final ans = base / cos(_rad(ang));
        return _ex(
          'g10et${i + 1}',
          Strand.spatial,
          'Exam readiness: trigonometry',
          'A ramp reaches a platform. The horizontal distance is ${_f(base)} metres and the ramp makes an angle of ${_f(ang)} degrees with the ground. How long is the ramp, to two decimal places, in metres?',
          ans,
          [
            'Use cosine: cos ${_f(ang)}° = ${_f(base)} ÷ ramp length.',
            'Ramp length = ${_f(base)} ÷ ${_f4(cos(_rad(ang)))} = ${_f(ans)}.',
            'The ramp is ${_f(ans)} metres long.',
          ],
          'Cosine connects the adjacent side with the hypotenuse.',
          deltas: const [1, -1, 2, -2, 5, -5],
        );
      }(),
  ];
}

List<MathExercise> get grade10WordProblems => [
      ..._wpElevation(),
      ..._wpSystemsMoney(),
      ..._wpBall(),
      ..._wpDistanceStory(),
    ];

List<MathExercise> _wpElevation() {
  const items = [(35.0, 42.0), (60.0, 38.0), (25.0, 51.0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (dist, ang) = items[i];
        final ans = dist * tan(_rad(ang));
        return wordProblem(
          id: 'g10w${i + 1}',
          grade: GradeLevel.ten,
          strand: Strand.spatial,
          topic: 'Angles of elevation',
          question:
              'A surveyor stands ${_f(dist)} metres from the base of a building and measures an angle of elevation of ${_f(ang)} degrees to the roof. How tall is the building, to two decimal places, in metres?',
          answerValue: ans,
          steps: [
            'Model the situation as a right triangle with adjacent side ${_f(dist)}.',
            'Height = ${_f(dist)} × tan ${_f(ang)}° = ${_f(dist)} × ${_f4(tan(_rad(ang)))}.',
            'The building is ${_f(ans)} metres tall.',
          ],
          hint: 'Use tangent with the distance as the adjacent side.',
        );
      }(),
  ];
}

List<MathExercise> _wpSystemsMoney() {
  // (adult price, child price, total people, adult count)
  const items = [(12, 7, 20, 11), (15, 9, 30, 18), (10, 6, 25, 14)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (pa, pc, total, adults) = items[i];
        final children = total - adults;
        final cost = pa * adults + pc * children;
        final ans = adults.toDouble();
        return wordProblem(
          id: 'g10w${i + 4}',
          grade: GradeLevel.ten,
          strand: Strand.algebra,
          topic: 'Systems of equations',
          question:
              'A theatre sells $total tickets for one show. Adult tickets cost \$$pa and child tickets cost \$$pc. The total taken in is \$$cost. How many adult tickets were sold?',
          answerValue: ans,
          steps: [
            'Let a be adult tickets and c be child tickets. Then a + c = $total and ${pa}a + ${pc}c = $cost.',
            'From the first equation, c = $total $minus a. Substituting gives ${pa}a + ${pc * total} $minus ${pc}a = $cost.',
            '${pa - pc}a = ${cost - pc * total}, so a = ${_f(ans)}.',
            'The number of adult tickets sold is ${_f(ans)}.',
          ],
          hint: 'Write one equation for the ticket count and one for the money.',
        );
      }(),
  ];
}

List<MathExercise> _wpBall() {
  const items = [(1, 20, 5), (2, 30, 10), (3, 25, 0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (t, v, h0) = items[i];
        final ans = (-5 * t * t + v * t + h0).toDouble();
        return wordProblem(
          id: 'g10w${i + 7}',
          grade: GradeLevel.ten,
          strand: Strand.algebra,
          topic: 'Exam readiness: quadratics',
          question:
              'A ball is thrown upward. Its height in metres after t seconds is h = ${minus}5t² + ${v}t ${_term(h0)}. What is its height after $t seconds, in metres?',
          answerValue: ans,
          steps: [
            'Put t = $t into the height equation.',
            'h = ${minus}5 × ${t * t} + ${v * t} ${_term(h0)} = ${_si(-5 * t * t)} + ${v * t} ${_term(h0)}.',
            'The height is ${_f(ans)} metres.',
          ],
          hint: 'Substitute the time into the equation.',
        );
      }(),
  ];
}

List<MathExercise> _wpDistanceStory() {
  const items = [(6, 8), (9, 12), (5, 12)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (east, north) = items[i];
        final ans = sqrt((east * east + north * north).toDouble());
        return wordProblem(
          id: 'g10w${i + 10}',
          grade: GradeLevel.ten,
          strand: Strand.spatial,
          topic: 'Distance between two points',
          question:
              'A hiker walks $east kilometres east and then $north kilometres north. How far is she from her starting point, in kilometres?',
          answerValue: ans,
          steps: [
            'The two legs form the sides of a right triangle.',
            'Distance² = ${east * east} + ${north * north} = ${east * east + north * north}.',
            'Distance = √${east * east + north * north} = ${_f(ans)}, so she is ${_f(ans)} kilometres from the start.',
          ],
          hint: 'Use Pythagoras.',
        );
      }(),
  ];
}
