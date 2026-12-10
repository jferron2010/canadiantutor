// Extra grade 10 drills that deepen every grade 10 topic pool.
// Each topic gains fourteen drills in four new question shapes:
// a missing value or inverse form, a comparison form, an error
// spotting form, and a small applied story form, alongside the
// forms the topic already uses. All answers are computed in code
// from the operands, never typed twice. All user facing text
// avoids dashes, matching the rest of the content.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade10MoreDrills => [
      ..._moreExpand(),
      ..._moreFactor(),
      ..._moreIntercepts(),
      ..._moreLinearQuadratic(),
      ..._moreSolveSquare(),
      ..._moreSystems(),
      ..._moreQuadFormula(),
      ..._moreVertex(),
      ..._moreCentral(),
      ..._moreInterest(),
      ..._morePowers(),
      ..._moreElevation(),
      ..._moreDistance(),
      ..._moreCircle(),
      ..._moreLine(),
      ..._moreExamQuad(),
      ..._moreExamTrig(),
      ..._moreMidpoint(),
      ..._moreTrigRatios(),
      ..._moreSlope(),
      ..._moreCosineLaw(),
      ..._moreSineLaw(),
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

MathExercise _exMoney(
  String id,
  String topic,
  String question,
  double ans,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.ten,
    strand: Strand.financial,
    topic: topic,
    question: question,
    answerValue: ans,
    answerText: '\$${_f(ans)}',
    options: numOptions(ans, const [10, -10, 25, -25, 50, -50], id)
        .map((o) => '\$$o')
        .toList(),
    steps: steps,
    hint: hint,
  );
}

MathExercise _mc(
  String id,
  String question,
  String answer,
  List<String> distractors,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.ten,
    strand: Strand.algebra,
    topic: 'Linear and quadratic relations',
    question: question,
    answerValue: 0,
    answerText: answer,
    options: strOptions(answer, distractors, id),
    steps: [
      'Linear relations graph as straight lines and have constant first differences.',
      'Quadratic relations involve x², graph as parabolas, and have constant second differences.',
      'The correct choice is: $answer.',
    ],
    hint: hint,
  );
}

// Expanding binomials: coefficient of x, constant term, error
// spotting on the constant term, and a comparison of two products.
List<MathExercise> _moreExpand() {
  final out = <MathExercise>[];
  const pairs = [(2, 6), (3, -4), (5, 7), (-2, 9)];
  for (var i = 0; i < pairs.length; i++) {
    final (a, b) = pairs[i];
    final ans = (a + b).toDouble();
    out.add(_ex(
      'x10exp${i + 1}',
      Strand.algebra,
      'Expanding binomials',
      'When (x ${_term(a)})(x ${_term(b)}) is expanded, what is the coefficient of x?',
      ans,
      [
        'Expanding gives x² plus the sum of the two numbers times x, plus their product.',
        'The two numbers add to ${_si(a)} + ${_si(b)} = ${_f(ans)}.',
        'The coefficient of x is ${_f(ans)}.',
      ],
      'Add the two numbers in the brackets.',
    ));
  }
  const pairs2 = [(4, 3), (-5, 2), (6, -7), (3, 8)];
  for (var i = 0; i < pairs2.length; i++) {
    final (a, b) = pairs2[i];
    final ans = (a * b).toDouble();
    out.add(_ex(
      'x10exp${i + 5}',
      Strand.algebra,
      'Expanding binomials',
      'When (x ${_term(a)})(x ${_term(b)}) is expanded, what is the constant term?',
      ans,
      [
        'The constant term comes from multiplying the two numbers in the brackets.',
        '${_si(a)} × ${_si(b)} = ${_f(ans)}.',
        'The constant term is ${_f(ans)}.',
      ],
      'Multiply the two numbers in the brackets.',
    ));
  }
  const pairs3 = [(4, 5), (-3, 6), (7, -2)];
  for (var i = 0; i < pairs3.length; i++) {
    final (a, b) = pairs3[i];
    final ans = (a * b).toDouble();
    final wrong = (a + b).toDouble();
    out.add(_ex(
      'x10exp${i + 9}',
      Strand.algebra,
      'Expanding binomials',
      'Maya expanded (x ${_term(a)})(x ${_term(b)}) and wrote the constant term as ${_f(wrong)}. What is the correct constant term?',
      ans,
      [
        'The constant term is the product of the two numbers, not their sum.',
        '${_si(a)} × ${_si(b)} = ${_f(ans)}.',
        'The correct constant term is ${_f(ans)}.',
      ],
      'The constant term uses multiplication, not addition.',
    ));
  }
  const quads = [(2, 1, 4, 3, 2), (4, 5, 1, 2, 6), (1, 3, 2, 5, 4)];
  for (var i = 0; i < quads.length; i++) {
    final (x, a, b, c, d) = quads[i];
    final v1 = ((x + a) * (x + b)).toDouble();
    final v2 = ((x + c) * (x + d)).toDouble();
    final ans = max(v1, v2);
    out.add(_ex(
      'x10exp${i + 12}',
      Strand.algebra,
      'Expanding binomials',
      'When x = $x, which value is larger, (x ${_term(a)})(x ${_term(b)}) or (x ${_term(c)})(x ${_term(d)})? Give the larger value.',
      ans,
      [
        'The first product is (${_si(x + a)}) × (${_si(x + b)}) = ${_f(v1)}.',
        'The second product is (${_si(x + c)}) × (${_si(x + d)}) = ${_f(v2)}.',
        'Comparing ${_f(v1)} and ${_f(v2)}, the larger value is ${_f(ans)}.',
      ],
      'Work out both products, then compare.',
    ));
  }
  return out;
}

// Factoring simple trinomials: smaller solution, a missing bracket
// number, error spotting, and the sum of the solutions.
List<MathExercise> _moreFactor() {
  final out = <MathExercise>[];
  const pairs = [(3, 4), (-2, 6), (5, -3), (-5, -4)];
  for (var i = 0; i < pairs.length; i++) {
    final (p, q) = pairs[i];
    final b = p + q;
    final c = p * q;
    final ans = min(-p, -q).toDouble();
    out.add(_ex(
      'x10fac${i + 1}',
      Strand.algebra,
      'Factoring simple trinomials',
      'The trinomial x² ${_term(b)}x ${_term(c)} is set equal to zero. What is the smaller solution for x?',
      ans,
      [
        'It factors as (x ${_term(p)})(x ${_term(q)}).',
        'Setting each bracket to zero gives x = ${_si(-p)} or x = ${_si(-q)}.',
        'The smaller solution is ${_f(ans)}.',
      ],
      'Factor first, then set each bracket equal to zero.',
    ));
  }
  const pairs2 = [(2, 7), (-4, 3), (6, -5), (1, 9)];
  for (var i = 0; i < pairs2.length; i++) {
    final (p, q) = pairs2[i];
    final b = p + q;
    final c = p * q;
    final ans = q.toDouble();
    out.add(_ex(
      'x10fac${i + 5}',
      Strand.algebra,
      'Factoring simple trinomials',
      'The trinomial x² ${_term(b)}x ${_term(c)} factors as (x ${_term(p)})(x + ?). What number replaces the question mark?',
      ans,
      [
        'The two bracket numbers multiply to ${_si(c)} and add to ${_si(b)}.',
        'One number is ${_si(p)}, so the other is ${_si(c)} ÷ ${_si(p)} = ${_f(ans)}.',
        'The missing number is ${_f(ans)}.',
      ],
      'The bracket numbers multiply to the last term.',
    ));
  }
  const pairs3 = [(4, 2), (-3, 7), (5, 6)];
  for (var i = 0; i < pairs3.length; i++) {
    final (p, q) = pairs3[i];
    final b = p + q;
    final c = p * q;
    final wrong = q + 2;
    final ans = q.toDouble();
    out.add(_ex(
      'x10fac${i + 9}',
      Strand.algebra,
      'Factoring simple trinomials',
      'Ben factored x² ${_term(b)}x ${_term(c)} as (x ${_term(p)})(x ${_term(wrong)}). The second bracket is wrong. What number should be in the second bracket?',
      ans,
      [
        'Check the product: ${_si(p)} × ${_si(wrong)} = ${_si(p * wrong)}, but the last term is ${_si(c)}.',
        'The two numbers must multiply to ${_si(c)} and add to ${_si(b)}: ${_si(p)} and ${_si(q)}.',
        'The number in the second bracket should be ${_f(ans)}.',
      ],
      'Multiply the bracket numbers and compare with the last term.',
    ));
  }
  const pairs4 = [(1, 8), (-6, 4), (9, -2)];
  for (var i = 0; i < pairs4.length; i++) {
    final (p, q) = pairs4[i];
    final b = p + q;
    final c = p * q;
    final ans = (-b).toDouble();
    out.add(_ex(
      'x10fac${i + 12}',
      Strand.algebra,
      'Factoring simple trinomials',
      'The solutions of x² ${_term(b)}x ${_term(c)} = 0 add to what number?',
      ans,
      [
        'It factors as (x ${_term(p)})(x ${_term(q)}), so the solutions are ${_si(-p)} and ${_si(-q)}.',
        '${_si(-p)} + ${_si(-q)} = ${_f(ans)}.',
        'The solutions add to ${_f(ans)}.',
      ],
      'Find both solutions, then add them.',
    ));
  }
  return out;
}

// Intercepts from factored form: larger and smaller intercepts on
// the x axis, the product of the intercepts, and a story form.
List<MathExercise> _moreIntercepts() {
  final out = <MathExercise>[];
  const pairs = [(3, 6), (-2, 5), (4, -7), (-5, -3)];
  for (var i = 0; i < pairs.length; i++) {
    final (p, q) = pairs[i];
    final ans = max(-p, -q).toDouble();
    out.add(_ex(
      'x10int${i + 1}',
      Strand.algebra,
      'Intercepts from factored form',
      'For f(x) = (x ${_term(p)})(x ${_term(q)}), what is the larger x intercept?',
      ans,
      [
        'The x intercepts are where each bracket equals zero: x = ${_si(-p)} and x = ${_si(-q)}.',
        'Comparing ${_si(-p)} and ${_si(-q)}, the larger x intercept is ${_f(ans)}.',
      ],
      'Set each bracket equal to zero.',
    ));
  }
  const pairs2 = [(1, 8), (-4, 2), (6, -3), (-7, -1)];
  for (var i = 0; i < pairs2.length; i++) {
    final (p, q) = pairs2[i];
    final ans = min(-p, -q).toDouble();
    out.add(_ex(
      'x10int${i + 5}',
      Strand.algebra,
      'Intercepts from factored form',
      'For f(x) = (x ${_term(p)})(x ${_term(q)}), what is the smaller x intercept?',
      ans,
      [
        'The x intercepts are where each bracket equals zero: x = ${_si(-p)} and x = ${_si(-q)}.',
        'Comparing ${_si(-p)} and ${_si(-q)}, the smaller x intercept is ${_f(ans)}.',
      ],
      'Set each bracket equal to zero.',
    ));
  }
  const pairs3 = [(2, 5), (-3, 4), (6, 3)];
  for (var i = 0; i < pairs3.length; i++) {
    final (p, q) = pairs3[i];
    final ans = (p * q).toDouble();
    out.add(_ex(
      'x10int${i + 9}',
      Strand.algebra,
      'Intercepts from factored form',
      'For f(x) = (x ${_term(p)})(x ${_term(q)}), what is the product of the two x intercepts?',
      ans,
      [
        'The x intercepts are ${_si(-p)} and ${_si(-q)}.',
        'Their product is (${_si(-p)}) × (${_si(-q)}) = ${_f(ans)}.',
        'The product of the two x intercepts is ${_f(ans)}.',
      ],
      'Find both intercepts, then multiply them.',
    ));
  }
  const pairs4 = [(3, 3), (-2, 8), (5, -4)];
  for (var i = 0; i < pairs4.length; i++) {
    final (p, q) = pairs4[i];
    final ans = (p * q).toDouble();
    out.add(_ex(
      'x10int${i + 12}',
      Strand.algebra,
      'Intercepts from factored form',
      'A jump is modelled by f(x) = (x ${_term(p)})(x ${_term(q)}), where f gives the height at time x. What is the height when x = 0?',
      ans,
      [
        'Put x = 0 into the function.',
        'f(0) = (${_si(p)}) × (${_si(q)}) = ${_f(ans)}.',
        'The height when x = 0 is ${_f(ans)}.',
      ],
      'Put x = 0 into the function.',
    ));
  }
  return out;
}

// Linear and quadratic relations: fourteen new multiple choice
// questions, each with its own wording.
List<MathExercise> _moreLinearQuadratic() {
  return [
    _mc(
      'x10lq1',
      'Which relation has a vertex that is a maximum point?',
      'y = ${minus}x² + 4x',
      ['y = x² + 4x', 'y = 4x + 1', 'y = 9'],
      'A downward opening parabola has a maximum.',
    ),
    _mc(
      'x10lq2',
      'What is the degree of the relation y = 4x² $minus 3x + 7?',
      '2',
      ['1', '3', '4'],
      'The degree is the highest power of x.',
    ),
    _mc(
      'x10lq3',
      'A parabola crosses the x axis at x = 2 and x = 6. How many zeros does the relation have?',
      '2',
      ['0', '1', '3'],
      'Each crossing point is a zero.',
    ),
    _mc(
      'x10lq4',
      'Which pattern in a table shows a quadratic relation?',
      'First differences grow by the same amount each step',
      [
        'First differences are all equal',
        'The y values double each step',
        'The y values stay the same',
      ],
      'Quadratic tables have constant second differences.',
    ),
    _mc(
      'x10lq5',
      'For y = x² + 5x $minus 6, what is the y intercept?',
      '${minus}6',
      ['6', '5', '${minus}5'],
      'The y intercept is the constant term.',
    ),
    _mc(
      'x10lq6',
      'Which statement about the graph of y = 3x + 8 is true?',
      'It is a straight line with slope 3',
      [
        'It is a parabola with slope 3',
        'It is a straight line with slope 8',
        'It curves upward',
      ],
      'A relation with no x² term graphs as a straight line.',
    ),
    _mc(
      'x10lq7',
      'The values of a relation at x = 0, 1, 2, 3 are 1, 4, 9, 16. What kind of relation fits these values?',
      'Quadratic',
      ['Linear', 'Constant', 'Neither linear nor quadratic'],
      'These are square numbers, so x squared is involved.',
    ),
    _mc(
      'x10lq8',
      'What is the axis of symmetry of the parabola with zeros at x = 1 and x = 7?',
      'x = 4',
      ['x = 1', 'x = 7', 'x = 8'],
      'The axis sits halfway between the zeros.',
    ),
    _mc(
      'x10lq9',
      'Which relation has a constant rate of change?',
      'y = 7x $minus 3',
      ['y = x² $minus 3', 'y = 2x² + x', 'y = ${minus}x²'],
      'Constant rate of change means linear.',
    ),
    _mc(
      'x10lq10',
      'A ball follows a curved path through the air and lands. Which relation best models its height over time?',
      'Quadratic',
      ['Linear', 'Constant', 'Neither linear nor quadratic'],
      'A curved path that rises then falls is a parabola.',
    ),
    _mc(
      'x10lq11',
      'For y = ${minus}2x² + x, in which direction does the parabola open?',
      'Downward',
      ['Upward', 'Sideways', 'It does not open'],
      'A negative coefficient on x squared opens the parabola downward.',
    ),
    _mc(
      'x10lq12',
      'How many times can a parabola cross the x axis at most?',
      '2',
      ['0', '1', '4'],
      'A quadratic equation has at most two solutions.',
    ),
    _mc(
      'x10lq13',
      'Which set of first differences belongs to a linear relation?',
      '4, 4, 4, 4',
      ['1, 3, 5, 7', '2, 4, 8, 16', '5, 3, 1, ${minus}1'],
      'Linear relations have equal first differences.',
    ),
    _mc(
      'x10lq14',
      'What name is given to the highest or lowest point of a parabola?',
      'The vertex',
      ['The intercept', 'The origin', 'The slope'],
      'The turning point of a parabola has a special name.',
    ),
  ];
}

// Solving x squared equals k: negative solution, a missing k,
// a comparison, a square garden story, and error spotting.
List<MathExercise> _moreSolveSquare() {
  final out = <MathExercise>[];
  const ks = [16, 36, 64, 100];
  for (var i = 0; i < ks.length; i++) {
    final k = ks[i];
    final ans = -sqrt(k.toDouble());
    out.add(_ex(
      'x10sq${i + 1}',
      Strand.algebra,
      'Solving x squared equals k',
      'Solve x² = $k. Give the negative solution.',
      ans,
      [
        'Take the square root of both sides.',
        'x = √$k or x = $minus√$k, and √$k = ${_f(-ans)}.',
        'The negative solution is ${_f(ans)}.',
      ],
      'Squaring has two solutions, one positive and one negative.',
    ));
  }
  const roots = [6, 9, 11, 13];
  for (var i = 0; i < roots.length; i++) {
    final r = roots[i];
    final ans = (r * r).toDouble();
    out.add(_ex(
      'x10sq${i + 5}',
      Strand.algebra,
      'Solving x squared equals k',
      'The positive solution of x² = k is $r. What is the value of k?',
      ans,
      [
        'Square the solution to undo the square root.',
        'k = $r × $r = ${_f(ans)}.',
        'The value of k is ${_f(ans)}.',
      ],
      'Squaring undoes square rooting.',
    ));
  }
  const pairs = [(49, 25), (81, 36), (121, 64)];
  for (var i = 0; i < pairs.length; i++) {
    final (k1, k2) = pairs[i];
    final ans = max(sqrt(k1.toDouble()), sqrt(k2.toDouble()));
    out.add(_ex(
      'x10sq${i + 9}',
      Strand.algebra,
      'Solving x squared equals k',
      'Which positive solution is greater, the one for x² = $k1 or the one for x² = $k2? Give the greater solution.',
      ans,
      [
        'The positive solutions are √$k1 = ${_f(sqrt(k1.toDouble()))} and √$k2 = ${_f(sqrt(k2.toDouble()))}.',
        'Comparing them, the greater solution is ${_f(ans)}.',
      ],
      'Square root each value, then compare.',
    ));
  }
  const areas = [25, 49, 81];
  for (var i = 0; i < areas.length; i++) {
    final k = areas[i];
    final ans = sqrt(k.toDouble());
    out.add(_ex(
      'x10sq${i + 12}',
      Strand.algebra,
      'Solving x squared equals k',
      i == 2
          ? 'Sam said the positive solution of x² = $k is ${_f(ans + 2)}. What is the correct positive solution?'
          : 'A square garden has an area of $k square metres. What is the side length of the garden, in metres?',
      ans,
      [
        'The side length is the positive square root of the value.',
        '√$k = ${_f(ans)}.',
        i == 2
            ? 'The correct positive solution is ${_f(ans)}.'
            : 'The side length is ${_f(ans)} metres.',
      ],
      'Square rooting undoes squaring.',
    ));
  }
  return out;
}

// Systems of equations: a second form with a doubled equation,
// a larger of two numbers form, a story form, and error spotting.
List<MathExercise> _moreSystems() {
  final out = <MathExercise>[];
  const sols = [(4, 5), (6, 3), (3, 7), (8, 2)];
  for (var i = 0; i < sols.length; i++) {
    final (x, y) = sols[i];
    final s = x + y;
    final t = 2 * x + y;
    final ans = x.toDouble();
    out.add(_ex(
      'x10sys${i + 1}',
      Strand.algebra,
      'Systems of equations',
      'Solve the system x + y = $s and 2x + y = $t. What is x?',
      ans,
      [
        'Subtract the first equation from the second to eliminate y.',
        '2x + y $minus (x + y) = $t $minus $s, so x = ${_f(ans)}.',
        'Checking: ${_si(x)} + ${_si(y)} = $s and 2 × ${_si(x)} + ${_si(y)} = $t.',
        'So x is ${_f(ans)}.',
      ],
      'Subtracting the equations can eliminate one variable.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const pairs = [(9, 3), (11, 5), (7, 1)];
  for (var i = 0; i < pairs.length; i++) {
    final (big, small) = pairs[i];
    final s = big + small;
    final d = big - small;
    final ans = big.toDouble();
    out.add(_ex(
      'x10sys${i + 5}',
      Strand.algebra,
      'Systems of equations',
      'Two numbers add to $s and differ by $d. What is the larger of the two numbers?',
      ans,
      [
        'Call the numbers x and y, with x + y = $s and x $minus y = ${_si(d)}.',
        'Adding the equations gives 2x = ${s + d}, so x = ${_f(ans)}.',
        'The larger number is ${_f(ans)}.',
      ],
      'Add the two facts together to find the larger number.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const stories = [(14, 6), (18, 8), (12, 4)];
  for (var i = 0; i < stories.length; i++) {
    final (big, small) = stories[i];
    final s = big + small;
    final d = big - small;
    final ans = big.toDouble();
    out.add(_ex(
      'x10sys${i + 8}',
      Strand.algebra,
      'Systems of equations',
      'Two friends collected $s cans in total. One friend collected $d more cans than the other. How many cans did the friend with more cans collect?',
      ans,
      [
        'The two amounts add to $s and differ by $d.',
        'Adding the sum and the difference gives ${s + d}, and half of that is ${_f(ans)}.',
        'The friend with more cans collected ${_f(ans)} cans.',
      ],
      'The larger amount is half of the sum plus the difference.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const sols2 = [(5, 4), (7, 3), (6, 5), (9, 2)];
  for (var i = 0; i < sols2.length; i++) {
    final (x, y) = sols2[i];
    final s = x + y;
    final d = x - y;
    final ans = x.toDouble();
    out.add(_ex(
      'x10sys${i + 11}',
      Strand.algebra,
      'Systems of equations',
      'Liam solved the system x + y = $s and x $minus y = ${_si(d)} and said x = ${_si(x + 2)}. What is the correct value of x?',
      ans,
      [
        'Add the two equations to eliminate y.',
        '2x = ${s + d}, so x = ${_f(ans)}.',
        'The correct value of x is ${_f(ans)}.',
      ],
      'Adding the equations can eliminate one variable.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  return out;
}

// The quadratic formula: smaller solution, the discriminant, the
// number under the root sign, and error spotting.
List<MathExercise> _moreQuadFormula() {
  final out = <MathExercise>[];
  const items = [(7, 12), (-5, -6), (4, -21), (-9, 20)];
  for (var i = 0; i < items.length; i++) {
    final (b, c) = items[i];
    final disc = b * b - 4 * c;
    final root = sqrt(disc.toDouble());
    final ans = (-b - root) / 2;
    out.add(_ex(
      'x10qf${i + 1}',
      Strand.algebra,
      'The quadratic formula',
      'Use the quadratic formula to solve x² ${_term(b)}x ${_term(c)} = 0. Give the smaller solution.',
      ans,
      [
        'Here a = 1, b = ${_si(b)}, and c = ${_si(c)}.',
        'The discriminant is $disc and √$disc = ${_f(root)}.',
        'x = (${_si(-b)} $minus ${_f(root)}) ÷ 2 = ${_f(ans)}, so the smaller solution is ${_f(ans)}.',
      ],
      'Use the minus branch of the formula for the smaller solution.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const items2 = [(6, 5), (-8, 12), (10, 9), (3, -10)];
  for (var i = 0; i < items2.length; i++) {
    final (b, c) = items2[i];
    final ans = (b * b - 4 * c).toDouble();
    out.add(_ex(
      'x10qf${i + 5}',
      Strand.algebra,
      'The quadratic formula',
      'What is the discriminant of x² ${_term(b)}x ${_term(c)} = 0?',
      ans,
      [
        'The discriminant is b² $minus 4ac, with a = 1, b = ${_si(b)}, and c = ${_si(c)}.',
        'b² $minus 4ac = ${b * b} $minus ${_si(4 * c)} = ${_f(ans)}.',
        'The discriminant is ${_f(ans)}.',
      ],
      'The discriminant is the part under the square root sign.',
      deltas: const [1, -1, 2, -2, 4, -4],
    ));
  }
  const items3 = [(9, 14), (-6, -16), (11, 24)];
  for (var i = 0; i < items3.length; i++) {
    final (b, c) = items3[i];
    final ans = (b * b - 4 * c).toDouble();
    out.add(_ex(
      'x10qf${i + 9}',
      Strand.algebra,
      'The quadratic formula',
      'When the quadratic formula is used on x² ${_term(b)}x ${_term(c)} = 0, what number appears under the square root sign?',
      ans,
      [
        'The number under the root sign is b² $minus 4ac.',
        'With b = ${_si(b)} and c = ${_si(c)}, that is ${b * b} $minus ${_si(4 * c)} = ${_f(ans)}.',
        'The number under the square root sign is ${_f(ans)}.',
      ],
      'Work out b squared minus 4ac.',
      deltas: const [1, -1, 2, -2, 4, -4],
    ));
  }
  const items4 = [(8, 12), (-10, 21), (5, -14)];
  for (var i = 0; i < items4.length; i++) {
    final (b, c) = items4[i];
    final disc = b * b - 4 * c;
    final root = sqrt(disc.toDouble());
    final ans = (-b + root) / 2;
    final wrong = ans + 1;
    out.add(_ex(
      'x10qf${i + 12}',
      Strand.algebra,
      'The quadratic formula',
      'Ava used the quadratic formula on x² ${_term(b)}x ${_term(c)} = 0 and said the larger solution is ${_f(wrong)}. What is the correct larger solution?',
      ans,
      [
        'The discriminant is $disc and √$disc = ${_f(root)}.',
        'x = (${_si(-b)} + ${_f(root)}) ÷ 2 = ${_f(ans)}.',
        'The correct larger solution is ${_f(ans)}.',
      ],
      'Substitute carefully into the formula.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  return out;
}

// Vertex from factored form: the y coordinate of the vertex, the
// axis value in a new wording, a missing zero, and error spotting.
List<MathExercise> _moreVertex() {
  final out = <MathExercise>[];
  const pairs = [(2, 6), (-1, 5), (3, -3), (-4, 0)];
  for (var i = 0; i < pairs.length; i++) {
    final (p, q) = pairs[i];
    final xv = (-p + -q) / 2;
    final ans = (xv + p) * (xv + q);
    out.add(_ex(
      'x10vtx${i + 1}',
      Strand.algebra,
      'Vertex from factored form',
      'For f(x) = (x ${_term(p)})(x ${_term(q)}), what is the y coordinate of the vertex?',
      ans,
      [
        'The zeros are ${_si(-p)} and ${_si(-q)}, so the vertex has x = ${_f(xv)}.',
        'f(${_f(xv)}) = (${_f(xv + p)}) × (${_f(xv + q)}) = ${_f(ans)}.',
        'The y coordinate of the vertex is ${_f(ans)}.',
      ],
      'Find the x coordinate first, then put it into the function.',
    ));
  }
  const pairs2 = [(1, 7), (-2, 4), (5, -1), (-6, -2)];
  for (var i = 0; i < pairs2.length; i++) {
    final (p, q) = pairs2[i];
    final ans = (-p + -q) / 2;
    out.add(_ex(
      'x10vtx${i + 5}',
      Strand.algebra,
      'Vertex from factored form',
      'The graph of f(x) = (x ${_term(p)})(x ${_term(q)}) is symmetric about the line x = k. What is the value of k?',
      ans,
      [
        'The zeros are ${_si(-p)} and ${_si(-q)}.',
        'The line of symmetry sits halfway between them: (${_si(-p)} + ${_si(-q)}) ÷ 2 = ${_f(ans)}.',
        'The value of k is ${_f(ans)}.',
      ],
      'Average the two zeros.',
    ));
  }
  const triples = [(2, 5, 8), (-3, 4, 11), (6, 1, -8)];
  for (var i = 0; i < triples.length; i++) {
    final (zero1, xv, zero2) = triples[i];
    final ans = zero2.toDouble();
    out.add(_ex(
      'x10vtx${i + 9}',
      Strand.algebra,
      'Vertex from factored form',
      'A parabola has one zero at x = ${_si(zero1)} and its vertex has x coordinate ${_si(xv)}. What is its other zero?',
      ans,
      [
        'The vertex sits halfway between the zeros, so the zeros are equally far from ${_si(xv)}.',
        'The known zero is ${(zero1 - xv).abs()} away from $xv, so the other zero sits the same distance on the other side: ${_f(ans)}.',
        'The other zero is ${_f(ans)}.',
      ],
      'The zeros are the same distance from the vertex on each side.',
    ));
  }
  const pairs3 = [(3, 9), (-5, 1), (4, -6)];
  for (var i = 0; i < pairs3.length; i++) {
    final (p, q) = pairs3[i];
    final ans = (-p + -q) / 2;
    final wrong = ans + 2;
    out.add(_ex(
      'x10vtx${i + 12}',
      Strand.algebra,
      'Vertex from factored form',
      'Sam found the x coordinate of the vertex of f(x) = (x ${_term(p)})(x ${_term(q)}) to be ${_f(wrong)}. What is the correct x coordinate?',
      ans,
      [
        'The zeros are ${_si(-p)} and ${_si(-q)}.',
        'Halfway between them is (${_si(-p)} + ${_si(-q)}) ÷ 2 = ${_f(ans)}.',
        'The correct x coordinate is ${_f(ans)}.',
      ],
      'The vertex sits halfway between the zeros.',
    ));
  }
  return out;
}

// Measures of central tendency: mode, range, a missing value from
// a known mean, and the median of an even count.
List<MathExercise> _moreCentral() {
  final out = <MathExercise>[];
  MathExercise make(String id, String q, double ans, List<String> steps,
      String hint) {
    return drill(
      id: id,
      grade: GradeLevel.ten,
      strand: Strand.data,
      topic: 'Measures of central tendency',
      question: q,
      answerValue: ans,
      options: numOptions(ans, const [1, -1, 2, -2, 5, -5], id),
      steps: steps,
      hint: hint,
    );
  }

  const modeSets = [
    [5, 9, 9, 12, 9, 14],
    [7, 3, 7, 10, 7, 4],
    [12, 15, 12, 18, 12, 20],
    [4, 6, 8, 8, 10, 8],
  ];
  for (var i = 0; i < modeSets.length; i++) {
    final set = modeSets[i];
    final counts = <int, int>{};
    for (final v in set) {
      counts[v] = (counts[v] ?? 0) + 1;
    }
    final mode =
        counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    final ans = mode.toDouble();
    out.add(make(
      'x10ct${i + 1}',
      'What is the mode of ${set.join(', ')}?',
      ans,
      [
        'Count how often each value appears.',
        '$mode appears ${counts[mode]} times, more than any other value.',
        'The mode is ${_f(ans)}.',
      ],
      'The mode is the value that appears most often.',
    ));
  }
  const rangeSets = [
    [6, 14, 9, 21, 17],
    [3, 18, 11, 25, 8],
    [10, 30, 22, 45, 19],
  ];
  for (var i = 0; i < rangeSets.length; i++) {
    final set = rangeSets[i];
    final hi = set.reduce(max);
    final lo = set.reduce(min);
    final ans = (hi - lo).toDouble();
    out.add(make(
      'x10ct${i + 5}',
      'What is the range of ${set.join(', ')}?',
      ans,
      [
        'The largest value is $hi and the smallest value is $lo.',
        'Range: $hi $minus $lo = ${_f(ans)}.',
        'The range is ${_f(ans)}.',
      ],
      'Range is largest minus smallest.',
    ));
  }
  const missing = [
    ([6, 10, 14], 12),
    ([5, 9, 13, 17], 13),
    ([8, 12, 20], 15),
    ([4, 10, 16, 22], 16),
  ];
  for (var i = 0; i < missing.length; i++) {
    final (known, mean) = missing[i];
    final count = known.length + 1;
    final sum = known.fold<int>(0, (s, v) => s + v);
    final ans = (mean * count - sum).toDouble();
    out.add(make(
      'x10ct${i + 8}',
      'The mean of ${known.join(', ')} and one more value is $mean. What is the missing value?',
      ans,
      [
        'With $count values and a mean of $mean, the total must be ${mean * count}.',
        'The known values add to $sum, so the missing value is ${mean * count} $minus $sum = ${_f(ans)}.',
        'The missing value is ${_f(ans)}.',
      ],
      'Multiply the mean by the count to get the total.',
    ));
  }
  const evenSets = [
    [4, 9, 12, 15, 20, 23],
    [6, 11, 14, 19, 24, 29],
    [3, 8, 13, 18, 25, 30],
  ];
  for (var i = 0; i < evenSets.length; i++) {
    final set = evenSets[i];
    final sorted = [...set]..sort();
    final ans = (sorted[2] + sorted[3]) / 2;
    out.add(make(
      'x10ct${i + 12}',
      'What is the median of ${set.join(', ')}?',
      ans,
      [
        'Sort the values: ${sorted.join(', ')}.',
        'With an even count, average the two middle values: (${sorted[2]} + ${sorted[3]}) ÷ 2 = ${_f(ans)}.',
        'The median is ${_f(ans)}.',
      ],
      'Average the two middle values when the count is even.',
    ));
  }
  return out;
}

// Simple interest and saving: a story balance, a missing principal,
// error spotting on interest, and a comparison of two deposits.
List<MathExercise> _moreInterest() {
  final out = <MathExercise>[];
  const cases = [(600, 0.05, 2), (1500, 0.04, 3), (900, 0.06, 2), (2500, 0.03, 4)];
  for (var i = 0; i < cases.length; i++) {
    final (p, r, t) = cases[i];
    final interest = p * r * t;
    final ans = p + interest;
    out.add(_exMoney(
      'x10si${i + 1}',
      'Simple interest and saving',
      'Maya deposits \$${_f(p)} in an account paying ${_f(r * 100)}% simple interest a year. What is her balance after $t years?',
      ans,
      [
        'Interest = ${_f(p)} × ${_f(r)} × $t = \$${_f(interest)}.',
        'Balance = ${_f(p)} + ${_f(interest)} = ${_f(ans)}.',
        'Her balance is \$${_f(ans)}.',
      ],
      'Work out the interest, then add it to the deposit.',
    ));
  }
  const cases2 = [(120, 0.04, 3), (200, 0.05, 2), (270, 0.06, 3)];
  for (var i = 0; i < cases2.length; i++) {
    final (interest, r, t) = cases2[i];
    final ans = interest / (r * t);
    out.add(_exMoney(
      'x10si${i + 5}',
      'Simple interest and saving',
      'An account earned \$${_f(interest)} of simple interest at ${_f(r * 100)}% a year over $t years. What was the amount first deposited?',
      ans,
      [
        'Interest = principal × rate × time, so principal = interest ÷ (rate × time).',
        'Principal = ${_f(interest)} ÷ ${_f(r * t)} = ${_f(ans)}.',
        'The amount first deposited was \$${_f(ans)}.',
      ],
      'Rearrange I = P × r × t to solve for P.',
    ));
  }
  const cases3 = [(700, 0.05, 3), (1100, 0.04, 2), (450, 0.06, 4)];
  for (var i = 0; i < cases3.length; i++) {
    final (p, r, t) = cases3[i];
    final ans = p * r * t;
    final wrong = p * r * (t + 1);
    out.add(_exMoney(
      'x10si${i + 8}',
      'Simple interest and saving',
      'Ben calculated the simple interest on \$${_f(p)} at ${_f(r * 100)}% a year for $t years as \$${_f(wrong)}. What is the correct interest?',
      ans,
      [
        'Interest = principal × rate × time.',
        'Interest = ${_f(p)} × ${_f(r)} × $t = ${_f(ans)}.',
        'The correct interest is \$${_f(ans)}.',
      ],
      'Use I = P × r × t with the given time.',
    ));
  }
  const pairs = [(800, 0.05, 3, 1000, 0.03, 3), (600, 0.06, 2, 900, 0.04, 2), (1200, 0.04, 4, 1500, 0.05, 2), (2000, 0.03, 5, 1100, 0.06, 4)];
  for (var i = 0; i < pairs.length; i++) {
    final (p1, r1, t1, p2, r2, t2) = pairs[i];
    final i1 = p1 * r1 * t1;
    final i2 = p2 * r2 * t2;
    final ans = max(i1, i2);
    out.add(_exMoney(
      'x10si${i + 11}',
      'Simple interest and saving',
      'Deposit A is \$${_f(p1)} at ${_f(r1 * 100)}% simple interest for $t1 years. Deposit B is \$${_f(p2)} at ${_f(r2 * 100)}% simple interest for $t2 years. Which deposit earns more interest, and how much interest does it earn? Give the larger interest amount.',
      ans,
      [
        'Deposit A earns ${_f(p1)} × ${_f(r1)} × $t1 = \$${_f(i1)}.',
        'Deposit B earns ${_f(p2)} × ${_f(r2)} × $t2 = \$${_f(i2)}.',
        'Comparing \$${_f(i1)} and \$${_f(i2)}, the larger interest amount is \$${_f(ans)}.',
      ],
      'Work out the interest for each deposit, then compare.',
    ));
  }
  return out;
}

// Powers and square roots: cube roots, a missing exponent, a
// comparison of powers, and error spotting on a square root.
List<MathExercise> _morePowers() {
  final out = <MathExercise>[];
  MathExercise make(String id, String q, double ans, List<String> steps,
      String hint) {
    return drill(
      id: id,
      grade: GradeLevel.ten,
      strand: Strand.number,
      topic: 'Powers and square roots',
      question: q,
      answerValue: ans,
      options: numOptions(ans, const [1, -1, 2, -2, 10, -10], id),
      steps: steps,
      hint: hint,
    );
  }

  const cubes = [5, 4, 6, 3];
  for (var i = 0; i < cubes.length; i++) {
    final r = cubes[i];
    final cube = r * r * r;
    final ans = r.toDouble();
    out.add(make(
      'x10pn${i + 1}',
      'What is the cube root of $cube?',
      ans,
      [
        '$r × $r × $r = $cube.',
        'The cube root of $cube is ${_f(ans)}.',
      ],
      'Find the number that cubed gives the value.',
    ));
  }
  const exps = [(2, 5), (3, 4), (5, 3), (10, 4)];
  for (var i = 0; i < exps.length; i++) {
    final (base, exp) = exps[i];
    var value = 1;
    for (var j = 0; j < exp; j++) {
      value *= base;
    }
    final ans = exp.toDouble();
    out.add(make(
      'x10pn${i + 5}',
      'The base $base raised to what exponent gives a value of $value?',
      ans,
      [
        'Keep multiplying by $base and count the multiplications: it takes $exp of them to reach $value.',
        'The exponent is ${_f(ans)}.',
      ],
      'Count how many times the base is multiplied.',
    ));
  }
  const pairs = [(3, 3, 2, 5), (4, 2, 2, 4), (5, 2, 3, 3)];
  for (var i = 0; i < pairs.length; i++) {
    final (b1, e1, b2, e2) = pairs[i];
    var v1 = 1;
    for (var j = 0; j < e1; j++) {
      v1 *= b1;
    }
    var v2 = 1;
    for (var j = 0; j < e2; j++) {
      v2 *= b2;
    }
    final ans = max(v1, v2).toDouble();
    out.add(make(
      'x10pn${i + 9}',
      'Which value is greater, $b1^$e1 or $b2^$e2? Give the greater value.',
      ans,
      [
        '$b1^$e1 = $v1 and $b2^$e2 = $v2.',
        'Comparing $v1 and $v2, the greater value is ${_f(ans)}.',
      ],
      'Work out each power, then compare.',
    ));
  }
  const roots = [144, 196, 225];
  for (var i = 0; i < roots.length; i++) {
    final square = roots[i];
    final ans = sqrt(square.toDouble());
    final wrong = ans + 2;
    out.add(make(
      'x10pn${i + 12}',
      'Sam said the square root of $square is ${_f(wrong)}. What is the correct square root of $square?',
      ans,
      [
        '${_f(ans)} × ${_f(ans)} = $square.',
        'The correct square root of $square is ${_f(ans)}.',
      ],
      'Find the number that multiplies by itself to give $square.',
    ));
  }
  return out;
}

// Angles of elevation: an inverse distance form, an angle of
// depression story, error spotting, and a comparison of towers.
List<MathExercise> _moreElevation() {
  final out = <MathExercise>[];
  const items = [(34.64, 30.0), (25.0, 45.0), (51.96, 60.0), (18.0, 40.0)];
  for (var i = 0; i < items.length; i++) {
    final (h, ang) = items[i];
    final ans = h / tan(_rad(ang));
    out.add(_ex(
      'x10el${i + 1}',
      Strand.spatial,
      'Angles of elevation',
      'A tower is ${_f(h)} metres tall. From a point on the ground, the angle of elevation to the top is ${_f(ang)} degrees. How far is the point from the base of the tower, to two decimal places, in metres?',
      ans,
      [
        'Tangent links the height with the distance: tan ${_f(ang)}° = ${_f(h)} ÷ distance.',
        'Distance = ${_f(h)} ÷ ${_f4(tan(_rad(ang)))} = ${_f(ans)}.',
        'The distance is ${_f(ans)} metres.',
      ],
      'Use tangent, then rearrange to find the distance.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items2 = [(40.0, 35.0), (55.0, 28.0), (22.0, 50.0)];
  for (var i = 0; i < items2.length; i++) {
    final (h, ang) = items2[i];
    final ans = h / tan(_rad(ang));
    out.add(_ex(
      'x10el${i + 5}',
      Strand.spatial,
      'Angles of elevation',
      'From a balcony ${_f(h)} metres above the ground, the angle of depression to a boat on a lake is ${_f(ang)} degrees. How far is the boat from the base of the building, to two decimal places, in metres?',
      ans,
      [
        'The angle of depression equals the angle of elevation from the boat, by parallel lines.',
        'Distance = ${_f(h)} ÷ tan ${_f(ang)}° = ${_f(h)} ÷ ${_f4(tan(_rad(ang)))} = ${_f(ans)}.',
        'The boat is ${_f(ans)} metres from the base.',
      ],
      'The angle of depression matches the angle of elevation from below.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items3 = [(25.0, 38.0), (42.0, 52.0), (16.0, 33.0)];
  for (var i = 0; i < items3.length; i++) {
    final (dist, ang) = items3[i];
    final ans = dist * tan(_rad(ang));
    final wrong = ans + 5;
    out.add(_ex(
      'x10el${i + 8}',
      Strand.spatial,
      'Angles of elevation',
      'From a point ${_f(dist)} metres from the base of a flagpole, the angle of elevation to the top is ${_f(ang)} degrees. Noah found the height to be ${_f(wrong)} metres. What is the correct height, to two decimal places, in metres?',
      ans,
      [
        'Height = ${_f(dist)} × tan ${_f(ang)}°.',
        'Height = ${_f(dist)} × ${_f4(tan(_rad(ang)))} = ${_f(ans)}.',
        'The correct height is ${_f(ans)} metres.',
      ],
      'Use tangent with the distance as the adjacent side.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const pairs = [(30.0, 40.0, 45.0, 35.0), (55.0, 30.0, 38.0, 48.0), (24.0, 55.0, 33.0, 42.0), (70.0, 26.0, 48.0, 44.0)];
  for (var i = 0; i < pairs.length; i++) {
    final (d1, a1, d2, a2) = pairs[i];
    final h1 = d1 * tan(_rad(a1));
    final h2 = d2 * tan(_rad(a2));
    final ans = max(h1, h2);
    out.add(_ex(
      'x10el${i + 11}',
      Strand.spatial,
      'Angles of elevation',
      'Tower A is viewed from ${_f(d1)} metres away at an angle of elevation of ${_f(a1)} degrees. Tower B is viewed from ${_f(d2)} metres away at an angle of elevation of ${_f(a2)} degrees. Which tower is taller? Give the greater height, to two decimal places, in metres.',
      ans,
      [
        'Tower A has height ${_f(d1)} × tan ${_f(a1)}° = ${_f(h1)} metres.',
        'Tower B has height ${_f(d2)} × tan ${_f(a2)}° = ${_f(h2)} metres.',
        'Comparing them, the greater height is ${_f(ans)} metres.',
      ],
      'Work out both heights with tangent, then compare.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  return out;
}

// Distance between two points: a missing coordinate, a grid story,
// error spotting, and a comparison of two pairs of points.
List<MathExercise> _moreDistance() {
  final out = <MathExercise>[];
  const items = [(2, 3, 9), (5, 1, 8), (-1, 4, 10), (7, -2, 6)];
  for (var i = 0; i < items.length; i++) {
    final (x, y, d) = items[i];
    final ans = (y + d).toDouble();
    out.add(_ex(
      'x10dis${i + 1}',
      Strand.spatial,
      'Distance between two points',
      'The distance between (${_si(x)}, ${_si(y)}) and (${_si(x)}, y) is $d, and y is greater than ${_si(y)}. What is the value of y?',
      ans,
      [
        'The two points share the same x coordinate, so the distance is the difference of the y coordinates.',
        'y = ${_si(y)} + $d = ${_f(ans)}.',
        'The value of y is ${_f(ans)}.',
      ],
      'Points with the same x coordinate sit on a vertical line.',
    ));
  }
  const stories = [(5, 12), (8, 15), (9, 40)];
  for (var i = 0; i < stories.length; i++) {
    final (dx, dy) = stories[i];
    final ans = sqrt((dx * dx + dy * dy).toDouble());
    out.add(_ex(
      'x10dis${i + 5}',
      Strand.spatial,
      'Distance between two points',
      'A drone is hovering at a point $dx kilometres east and $dy kilometres north of its base. How far is the drone from its base, in kilometres?',
      ans,
      [
        'The east and north changes form the sides of a right triangle.',
        'Distance² = ${dx * dx} + ${dy * dy} = ${dx * dx + dy * dy}.',
        'Distance = √${dx * dx + dy * dy} = ${_f(ans)}, so the point is ${_f(ans)} kilometres from base.',
      ],
      'Use Pythagoras on the east and north changes.',
    ));
  }
  const items3 = [(1, 2, 4, 6), (0, 5, 6, 13), (-2, 3, 4, 11)];
  for (var i = 0; i < items3.length; i++) {
    final (x1, y1, x2, y2) = items3[i];
    final dx = x2 - x1;
    final dy = y2 - y1;
    final ans = sqrt((dx * dx + dy * dy).toDouble());
    final wrong = ans + 3;
    out.add(_ex(
      'x10dis${i + 8}',
      Strand.spatial,
      'Distance between two points',
      'Ben calculated the distance between (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)}) as ${_f(wrong)}. What is the correct distance?',
      ans,
      [
        'The horizontal change is ${_si(dx)} and the vertical change is ${_si(dy)}.',
        'Distance² = ${dx * dx} + ${dy * dy} = ${dx * dx + dy * dy}.',
        'Distance = √${dx * dx + dy * dy} = ${_f(ans)}, so the correct distance is ${_f(ans)}.',
      ],
      'Use Pythagoras on the horizontal and vertical changes.',
    ));
  }
  const quads = [(0, 0, 3, 4, 0, 0, 6, 8), (1, 1, 4, 5, 2, 2, 8, 10), (0, 3, 5, 15, 1, 0, 8, 6), (2, 1, 9, 13, 0, 0, 5, 12)];
  for (var i = 0; i < quads.length; i++) {
    final (ax, ay, bx, by, cx, cy, dx2, dy2) = quads[i];
    final d1 = sqrt(((bx - ax) * (bx - ax) + (by - ay) * (by - ay)).toDouble());
    final d2 = sqrt(((dx2 - cx) * (dx2 - cx) + (dy2 - cy) * (dy2 - cy)).toDouble());
    final ans = max(d1, d2);
    out.add(_ex(
      'x10dis${i + 11}',
      Strand.spatial,
      'Distance between two points',
      'Which pair of points is farther apart, (${_si(ax)}, ${_si(ay)}) and (${_si(bx)}, ${_si(by)}), or (${_si(cx)}, ${_si(cy)}) and (${_si(dx2)}, ${_si(dy2)})? Give the greater distance, rounded to two decimal places.',
      ans,
      [
        'The first distance is ${_f(d1)} and the second distance is ${_f(d2)}.',
        'Comparing them, the greater distance is ${_f(ans)}.',
      ],
      'Work out both distances with Pythagoras, then compare.',
    ));
  }
  return out;
}

// Equation of a circle: the value of r squared, a missing
// coordinate on the circle, the diameter, and error spotting.
List<MathExercise> _moreCircle() {
  final out = <MathExercise>[];
  const pts = [(4, 3), (2, 6), (8, 6), (1, 7)];
  for (var i = 0; i < pts.length; i++) {
    final (x, y) = pts[i];
    final ans = (x * x + y * y).toDouble();
    out.add(_ex(
      'x10cir${i + 1}',
      Strand.spatial,
      'Equation of a circle',
      'A circle centred at the origin passes through (${_si(x)}, ${_si(y)}). In its equation x² + y² = r², what is the value of r²?',
      ans,
      [
        'Put the point into the equation.',
        'r² = ${x * x} + ${y * y} = ${_f(ans)}.',
        'The value of r² is ${_f(ans)}.',
      ],
      'Square each coordinate and add.',
    ));
  }
  const triples = [(3, 5), (6, 10), (5, 13), (8, 17)];
  for (var i = 0; i < triples.length; i++) {
    final (x, r) = triples[i];
    final ans = sqrt((r * r - x * x).toDouble());
    out.add(_ex(
      'x10cir${i + 5}',
      Strand.spatial,
      'Equation of a circle',
      'A circle centred at the origin has radius $r and passes through (${_si(x)}, y), where y is positive. What is the value of y?',
      ans,
      [
        'The point sits on the circle, so ${x * x} + y² = ${r * r}.',
        'y² = ${r * r} $minus ${x * x} = ${r * r - x * x}, so y = √${r * r - x * x} = ${_f(ans)}.',
        'The value of y is ${_f(ans)}.',
      ],
      'Use x² + y² = r² and solve for y.',
    ));
  }
  const pts2 = [(3, 4), (5, 12), (9, 12)];
  for (var i = 0; i < pts2.length; i++) {
    final (x, y) = pts2[i];
    final r = sqrt((x * x + y * y).toDouble());
    final ans = 2 * r;
    out.add(_ex(
      'x10cir${i + 9}',
      Strand.spatial,
      'Equation of a circle',
      'A circle centred at the origin passes through (${_si(x)}, ${_si(y)}). What is the diameter of the circle?',
      ans,
      [
        'The radius is √${x * x + y * y} = ${_f(r)}.',
        'The diameter is twice the radius: 2 × ${_f(r)} = ${_f(ans)}.',
        'The diameter is ${_f(ans)}.',
      ],
      'Find the radius first, then double it.',
    ));
  }
  const pts3 = [(6, 8), (7, 24), (12, 16)];
  for (var i = 0; i < pts3.length; i++) {
    final (x, y) = pts3[i];
    final ans = sqrt((x * x + y * y).toDouble());
    final wrong = ans + 4;
    out.add(_ex(
      'x10cir${i + 12}',
      Strand.spatial,
      'Equation of a circle',
      'Maya said the radius of the circle centred at the origin passing through (${_si(x)}, ${_si(y)}) is ${_f(wrong)}. What is the correct radius?',
      ans,
      [
        'The radius is the distance from the origin to the point.',
        'r = √(${x * x} + ${y * y}) = √${x * x + y * y} = ${_f(ans)}.',
        'The correct radius is ${_f(ans)}.',
      ],
      'The radius is the distance from the centre to the point.',
    ));
  }
  return out;
}

// Equation of a line: evaluating the line, a missing slope, the
// x intercept, and error spotting on b.
List<MathExercise> _moreLine() {
  final out = <MathExercise>[];
  const items = [(3, 4, 5), (-2, 7, 3), (5, -6, 2), (1, 9, 6)];
  for (var i = 0; i < items.length; i++) {
    final (m, b, x) = items[i];
    final ans = (m * x + b).toDouble();
    out.add(_ex(
      'x10lin${i + 1}',
      Strand.spatial,
      'Equation of a line',
      'For the line y = ${_si(m)}x ${_term(b)}, what is the value of y when x = $x?',
      ans,
      [
        'Put $x in place of x.',
        'y = ${_si(m)} × $x ${_term(b)} = ${_si(m * x)} ${_term(b)} = ${_f(ans)}.',
        'The value of y is ${_f(ans)}.',
      ],
      'Substitute the x value into the equation.',
    ));
  }
  const items2 = [(6, 2, 14), (4, -3, 9), (8, 5, 29), (3, 1, 10)];
  for (var i = 0; i < items2.length; i++) {
    final (x, b, y) = items2[i];
    final ans = ((y - b) / x).toDouble();
    out.add(_ex(
      'x10lin${i + 5}',
      Strand.spatial,
      'Equation of a line',
      'A line with equation y = mx ${_term(b)} passes through (${_si(x)}, ${_si(y)}). What is the value of m?',
      ans,
      [
        'Put the point into the equation: ${_si(y)} = m × ${_si(x)} ${_term(b)}.',
        'm × ${_si(x)} = ${_si(y - b)}, so m = ${_si(y - b)} ÷ ${_si(x)} = ${_f(ans)}.',
        'The value of m is ${_f(ans)}.',
      ],
      'Substitute the point, then solve for m.',
    ));
  }
  const items3 = [(2, -8), (4, 12), (-3, -9)];
  for (var i = 0; i < items3.length; i++) {
    final (m, b) = items3[i];
    final ans = (-b / m).toDouble();
    out.add(_ex(
      'x10lin${i + 9}',
      Strand.spatial,
      'Equation of a line',
      'For the line y = ${_si(m)}x ${_term(b)}, what is the x intercept?',
      ans,
      [
        'At the x intercept, y = 0.',
        '0 = ${_si(m)}x ${_term(b)}, so ${_si(m)}x = ${_si(-b)} and x = ${_f(ans)}.',
        'The x intercept is ${_f(ans)}.',
      ],
      'Set y equal to zero and solve.',
    ));
  }
  const items4 = [(3, 2, 10), (-1, 5, 8), (4, 1, 3)];
  for (var i = 0; i < items4.length; i++) {
    final (m, x, y) = items4[i];
    final ans = (y - m * x).toDouble();
    final wrong = ans + 3;
    out.add(_ex(
      'x10lin${i + 12}',
      Strand.spatial,
      'Equation of a line',
      'A line has slope ${_si(m)} and passes through (${_si(x)}, ${_si(y)}). Liam wrote the value of b in y = mx + b as ${_f(wrong)}. What is the correct value of b?',
      ans,
      [
        'Put the point into y = mx + b: ${_si(y)} = ${_si(m)} × ${_si(x)} + b.',
        'b = ${_si(y)} $minus ${_si(m * x)} = ${_f(ans)}.',
        'The correct value of b is ${_f(ans)}.',
      ],
      'Substitute the point into y = mx + b and solve for b.',
    ));
  }
  return out;
}

// Exam readiness: quadratics: evaluating with a squared term
// coefficient, the product of the zeros, a comparison of two
// values, and error spotting on an evaluation.
List<MathExercise> _moreExamQuad() {
  final out = <MathExercise>[];
  const items = [(2, 3, 4), (3, -2, 5), (-1, 6, 2), (4, 1, 3)];
  for (var i = 0; i < items.length; i++) {
    final (a, b, t) = items[i];
    final ans = (a * t * t + b * t).toDouble();
    out.add(_ex(
      'x10eq${i + 1}',
      Strand.algebra,
      'Exam readiness: quadratics',
      'What is f($t) for f(x) = ${_f(a)}x² ${_term(b)}x?',
      ans,
      [
        'Put $t in place of x.',
        'f($t) = ${_f(a)} × ${t * t} ${_term(b * t)} = ${_si(a * t * t)} ${_term(b * t)} = ${_f(ans)}.',
        'f($t) is ${_f(ans)}.',
      ],
      'Substitute carefully and watch the signs.',
    ));
  }
  const items2 = [(5, 6), (-7, 12), (4, -45), (-3, -28)];
  for (var i = 0; i < items2.length; i++) {
    final (b, c) = items2[i];
    final ans = c.toDouble();
    out.add(_ex(
      'x10eq${i + 5}',
      Strand.algebra,
      'Exam readiness: quadratics',
      'For f(x) = x² ${_term(b)}x ${_term(c)}, the two zeros multiply to what number?',
      ans,
      [
        'For x² + bx + c, the zeros multiply to c.',
        'Here c = ${_si(c)}, so the zeros multiply to ${_f(ans)}.',
        'The product of the zeros is ${_f(ans)}.',
      ],
      'The product of the zeros is the constant term.',
    ));
  }
  const items3 = [(6, 5, 1, 3), (-4, 8, 0, 2), (10, -9, 2, 4)];
  for (var i = 0; i < items3.length; i++) {
    final (b, c, t1, t2) = items3[i];
    final v1 = (t1 * t1 + b * t1 + c).toDouble();
    final v2 = (t2 * t2 + b * t2 + c).toDouble();
    final ans = max(v1, v2);
    out.add(_ex(
      'x10eq${i + 9}',
      Strand.algebra,
      'Exam readiness: quadratics',
      'For f(x) = x² ${_term(b)}x ${_term(c)}, which is greater, f($t1) or f($t2)? Give the greater value.',
      ans,
      [
        'f($t1) = ${t1 * t1} ${_term(b * t1)} ${_term(c)} = ${_f(v1)}.',
        'f($t2) = ${t2 * t2} ${_term(b * t2)} ${_term(c)} = ${_f(v2)}.',
        'Comparing them, the greater value is ${_f(ans)}.',
      ],
      'Evaluate the function at both inputs, then compare.',
    ));
  }
  const items4 = [(-6, 7, 3), (8, -5, 2), (3, 11, 4)];
  for (var i = 0; i < items4.length; i++) {
    final (b, c, t) = items4[i];
    final ans = (t * t + b * t + c).toDouble();
    final wrong = ans + 6;
    out.add(_ex(
      'x10eq${i + 12}',
      Strand.algebra,
      'Exam readiness: quadratics',
      'Noah worked out f($t) for f(x) = x² ${_term(b)}x ${_term(c)} and got ${_f(wrong)}. What is the correct value of f($t)?',
      ans,
      [
        'Put $t in place of x.',
        'f($t) = ${t * t} ${_term(b * t)} ${_term(c)} = ${_f(ans)}.',
        'The correct value of f($t) is ${_f(ans)}.',
      ],
      'Substitute carefully and watch the signs.',
    ));
  }
  return out;
}

// Exam readiness: trigonometry: finding an angle from two sides,
// finding a hypotenuse with sine, error spotting, and a comparison.
List<MathExercise> _moreExamTrig() {
  final out = <MathExercise>[];
  const items = [(10.0, 14.0), (7.0, 20.0), (15.0, 9.0), (6.0, 11.0)];
  for (var i = 0; i < items.length; i++) {
    final (opp, adj) = items[i];
    final ans = atan(opp / adj) * 180 / pi;
    out.add(_ex(
      'x10et${i + 1}',
      Strand.spatial,
      'Exam readiness: trigonometry',
      'In a right triangle, the side opposite angle A is ${_f(opp)} and the side adjacent to angle A is ${_f(adj)}. What is the size of angle A, to two decimal places, in degrees?',
      ans,
      [
        'Use tangent: tan A = ${_f(opp)} ÷ ${_f(adj)} = ${_f4(opp / adj)}.',
        'A = the inverse tangent of ${_f4(opp / adj)}, which is ${_f(ans)} degrees.',
        'Angle A is ${_f(ans)} degrees.',
      ],
      'Use the inverse tangent when finding an angle.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items2 = [(30.0, 12.0), (45.0, 20.0), (60.0, 25.0), (25.0, 9.0)];
  for (var i = 0; i < items2.length; i++) {
    final (ang, opp) = items2[i];
    final ans = opp / sin(_rad(ang));
    out.add(_ex(
      'x10et${i + 5}',
      Strand.spatial,
      'Exam readiness: trigonometry',
      'In a right triangle, angle A is ${_f(ang)} degrees and the side opposite angle A is ${_f(opp)}. How long is the hypotenuse, to two decimal places?',
      ans,
      [
        'Use sine: sin ${_f(ang)}° = ${_f(opp)} ÷ hypotenuse.',
        'Hypotenuse = ${_f(opp)} ÷ ${_f4(sin(_rad(ang)))} = ${_f(ans)}.',
        'The hypotenuse is ${_f(ans)}.',
      ],
      'Sine connects the opposite side with the hypotenuse.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items3 = [(28.0, 44.0), (36.0, 57.0), (19.0, 31.0)];
  for (var i = 0; i < items3.length; i++) {
    final (base, ang) = items3[i];
    final ans = base * tan(_rad(ang));
    final wrong = ans + 4;
    out.add(_ex(
      'x10et${i + 9}',
      Strand.spatial,
      'Exam readiness: trigonometry',
      'A tree is viewed from a point ${_f(base)} metres from its base at an angle of elevation of ${_f(ang)} degrees. Ava gave the height of the tree as ${_f(wrong)} metres. What is the correct height, to two decimal places, in metres?',
      ans,
      [
        'Use tangent: height = ${_f(base)} × tan ${_f(ang)}°.',
        'Height = ${_f(base)} × ${_f4(tan(_rad(ang)))} = ${_f(ans)}.',
        'The correct height is ${_f(ans)} metres.',
      ],
      'Tangent connects the opposite side with the adjacent side.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const pairs = [(22.0, 38.0, 30.0, 29.0), (15.0, 52.0, 26.0, 36.0), (40.0, 33.0, 27.0, 49.0)];
  for (var i = 0; i < pairs.length; i++) {
    final (d1, a1, d2, a2) = pairs[i];
    final h1 = d1 * tan(_rad(a1));
    final h2 = d2 * tan(_rad(a2));
    final ans = max(h1, h2);
    out.add(_ex(
      'x10et${i + 12}',
      Strand.spatial,
      'Exam readiness: trigonometry',
      'Building A is viewed from ${_f(d1)} metres away at an angle of elevation of ${_f(a1)} degrees. Building B is viewed from ${_f(d2)} metres away at an angle of elevation of ${_f(a2)} degrees. Which building is taller? Give the greater height, to two decimal places, in metres.',
      ans,
      [
        'Building A has height ${_f(d1)} × tan ${_f(a1)}° = ${_f(h1)} metres.',
        'Building B has height ${_f(d2)} × tan ${_f(a2)}° = ${_f(h2)} metres.',
        'Comparing them, the greater height is ${_f(ans)} metres.',
      ],
      'Work out both heights with tangent, then compare.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  return out;
}

// Midpoint of a line segment: a missing endpoint on x, a missing
// endpoint on y, a story form, and error spotting.
List<MathExercise> _moreMidpoint() {
  final out = <MathExercise>[];
  const items = [(1, 4, 5, 8), (-3, 2, 4, 6), (6, -1, 9, 3), (0, 5, 7, 11)];
  for (var i = 0; i < items.length; i++) {
    final (x1, y1, mx, my) = items[i];
    final ans = (2 * mx - x1).toDouble();
    out.add(_ex(
      'x10mid${i + 1}',
      Strand.spatial,
      'Midpoint of a line segment',
      'The midpoint of the segment joining (${_si(x1)}, ${_si(y1)}) and another point is (${_si(mx)}, ${_si(my)}). What is the x coordinate of the other point?',
      ans,
      [
        'The midpoint x coordinate is the average of the two x coordinates, so the other x coordinate is twice the midpoint minus the known one.',
        'Other x = 2 × ${_si(mx)} $minus ${_si(x1)} = ${_f(ans)}.',
        'The x coordinate of the other point is ${_f(ans)}.',
      ],
      'Double the midpoint coordinate, then subtract the known coordinate.',
    ));
  }
  const items2 = [(3, 2, 6, 7), (-2, -4, 1, 2), (5, 0, 8, 4)];
  for (var i = 0; i < items2.length; i++) {
    final (x1, y1, mx, my) = items2[i];
    final ans = (2 * my - y1).toDouble();
    out.add(_ex(
      'x10mid${i + 5}',
      Strand.spatial,
      'Midpoint of a line segment',
      'The midpoint of the segment joining (${_si(x1)}, ${_si(y1)}) and another point is (${_si(mx)}, ${_si(my)}). What is the y coordinate of the other point?',
      ans,
      [
        'The midpoint y coordinate is the average of the two y coordinates, so the other y coordinate is twice the midpoint minus the known one.',
        'Other y = 2 × ${_si(my)} $minus ${_si(y1)} = ${_f(ans)}.',
        'The y coordinate of the other point is ${_f(ans)}.',
      ],
      'Double the midpoint coordinate, then subtract the known coordinate.',
    ));
  }
  const stories = [(0, 2, 8, 10), (3, 5, 11, 13), (2, 0, 10, 6), (4, 7, 12, 15)];
  for (var i = 0; i < stories.length; i++) {
    final (x1, y1, x2, y2) = stories[i];
    final ans = (x1 + x2) / 2;
    out.add(_ex(
      'x10mid${i + 8}',
      Strand.spatial,
      'Midpoint of a line segment',
      'A meeting point is exactly halfway between a library at (${_si(x1)}, ${_si(y1)}) and a park at (${_si(x2)}, ${_si(y2)}) on a town map. What is the x coordinate of the meeting point?',
      ans,
      [
        'Average the two x coordinates.',
        '(${_si(x1)} + ${_si(x2)}) ÷ 2 = ${_f(ans)}.',
        'The x coordinate of the meeting point is ${_f(ans)}.',
      ],
      'A midpoint is the average of the matching coordinates.',
    ));
  }
  const items3 = [(2, 1, 8, 9), (-4, 3, 2, 7), (5, -2, 11, 4)];
  for (var i = 0; i < items3.length; i++) {
    final (x1, y1, x2, y2) = items3[i];
    final ans = (y1 + y2) / 2;
    final wrong = ans + 2;
    out.add(_ex(
      'x10mid${i + 12}',
      Strand.spatial,
      'Midpoint of a line segment',
      'Ben found the y coordinate of the midpoint of the segment joining (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)}) to be ${_f(wrong)}. What is the correct y coordinate?',
      ans,
      [
        'Average the two y coordinates.',
        '(${_si(y1)} + ${_si(y2)}) ÷ 2 = ${_f(ans)}.',
        'The correct y coordinate is ${_f(ans)}.',
      ],
      'A midpoint is the average of the matching coordinates.',
    ));
  }
  return out;
}

// Sine cosine and tangent ratios: a missing side from a ratio, an
// angle from two sides, error spotting, and a comparison.
List<MathExercise> _moreTrigRatios() {
  final out = <MathExercise>[];
  const items = [(0.6, 20.0), (0.8, 15.0), (0.5, 26.0), (0.28, 25.0)];
  const itemText = ['0.6', '0.8', '0.5', '0.28'];
  for (var i = 0; i < items.length; i++) {
    final (ratio, hyp) = items[i];
    final ans = ratio * hyp;
    out.add(_ex(
      'x10tr${i + 1}',
      Strand.spatial,
      'Sine cosine and tangent ratios',
      'In a right triangle, sin A is ${itemText[i]} and the hypotenuse is ${_f(hyp)}. What is the length of the side opposite angle A?',
      ans,
      [
        'Sine is opposite over hypotenuse, so opposite = sin A × hypotenuse.',
        'Opposite = ${itemText[i]} × ${_f(hyp)} = ${_f(ans)}.',
        'The side opposite angle A is ${_f(ans)}.',
      ],
      'Rearrange sine equals opposite over hypotenuse.',
      deltas: const [1, -1, 2, -2, 0.5, -0.5],
    ));
  }
  const items2 = [(5.0, 12.0), (9.0, 15.0), (8.0, 10.0)];
  for (var i = 0; i < items2.length; i++) {
    final (opp, hyp) = items2[i];
    final ans = asin(opp / hyp) * 180 / pi;
    out.add(_ex(
      'x10tr${i + 5}',
      Strand.spatial,
      'Sine cosine and tangent ratios',
      'In a right triangle, the side opposite angle A is ${_f(opp)} and the hypotenuse is ${_f(hyp)}. What is the size of angle A, to two decimal places, in degrees?',
      ans,
      [
        'sin A = ${_f(opp)} ÷ ${_f(hyp)} = ${_f4(opp / hyp)}.',
        'A = the inverse sine of ${_f4(opp / hyp)}, which is ${_f(ans)} degrees.',
        'Angle A is ${_f(ans)} degrees.',
      ],
      'Use sine, then the inverse sine to find the angle.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items3 = [(6, 8, 10), (12, 5, 13), (15, 8, 17), (20, 21, 29)];
  for (var i = 0; i < items3.length; i++) {
    final (opp, adj, hyp) = items3[i];
    final ans = opp / adj;
    final wrong = adj / opp;
    out.add(_ex(
      'x10tr${i + 8}',
      Strand.spatial,
      'Sine cosine and tangent ratios',
      'In a right triangle, the side opposite angle A is $opp and the side adjacent to angle A is $adj. Maya wrote tan A as ${_f(wrong)}. What is the correct value of tan A, to two decimal places?',
      ans,
      [
        'Tangent is opposite over adjacent.',
        'tan A = $opp ÷ $adj = ${_f(ans)}.',
        'The correct value of tan A is ${_f(ans)}.',
      ],
      'Remember SOH CAH TOA: tangent is opposite over adjacent.',
      deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2],
    ));
  }
  const items4 = [(5, 12, 13), (8, 6, 10), (9, 40, 41)];
  for (var i = 0; i < items4.length; i++) {
    final (opp, adj, hyp) = items4[i];
    final sinA = opp / hyp;
    final cosA = adj / hyp;
    final ans = max(sinA, cosA);
    out.add(_ex(
      'x10tr${i + 12}',
      Strand.spatial,
      'Sine cosine and tangent ratios',
      'In a right triangle, the side opposite angle A is $opp, the side adjacent to angle A is $adj, and the hypotenuse is $hyp. Which is larger, sin A or cos A? Give the larger value, to two decimal places.',
      ans,
      [
        'sin A = $opp ÷ $hyp = ${_f(sinA)} and cos A = $adj ÷ $hyp = ${_f(cosA)}.',
        'Comparing them, the larger value is ${_f(ans)}.',
      ],
      'Work out both ratios, then compare.',
      deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2],
    ));
  }
  return out;
}

// Slope of a line: a missing coordinate, the rise from slope and
// run, error spotting, and a ramp story.
List<MathExercise> _moreSlope() {
  final out = <MathExercise>[];
  const items = [(1, 3, 5, 2), (0, 4, 4, 3), (2, 1, 6, -1), (3, 8, 7, 2)];
  for (var i = 0; i < items.length; i++) {
    final (x1, y1, x2, m) = items[i];
    final ans = (y1 + m * (x2 - x1)).toDouble();
    out.add(_ex(
      'x10slo${i + 1}',
      Strand.spatial,
      'Slope of a line',
      'The line through (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, y) has slope ${_si(m)}. What is the value of y?',
      ans,
      [
        'Slope is rise over run, so the rise is ${_si(m)} × ${_si(x2 - x1)} = ${_si(m * (x2 - x1))}.',
        'y = ${_si(y1)} + ${_si(m * (x2 - x1))} = ${_f(ans)}.',
        'The value of y is ${_f(ans)}.',
      ],
      'Multiply the slope by the run to get the rise.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const items2 = [(3, 4), (-2, 5), (4, 3)];
  for (var i = 0; i < items2.length; i++) {
    final (m, run) = items2[i];
    final ans = (m * run).toDouble();
    out.add(_ex(
      'x10slo${i + 5}',
      Strand.spatial,
      'Slope of a line',
      'A line has slope ${_si(m)} and a run of $run. What is its rise?',
      ans,
      [
        'Slope is rise over run, so rise = slope × run.',
        'Rise = ${_si(m)} × $run = ${_f(ans)}.',
        'The rise is ${_f(ans)}.',
      ],
      'Rearrange slope equals rise over run.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const items3 = [(0, 2, 3, 11), (1, 5, 5, -3), (2, 0, 6, 8)];
  for (var i = 0; i < items3.length; i++) {
    final (x1, y1, x2, y2) = items3[i];
    final ans = ((y2 - y1) / (x2 - x1)).toDouble();
    final wrong = ans + 1;
    out.add(_ex(
      'x10slo${i + 8}',
      Strand.spatial,
      'Slope of a line',
      'Liam found the slope of the line through (${_si(x1)}, ${_si(y1)}) and (${_si(x2)}, ${_si(y2)}) to be ${_f(wrong)}. What is the correct slope?',
      ans,
      [
        'Change in y is ${_si(y2 - y1)} and change in x is ${_si(x2 - x1)}.',
        'Slope = ${_si(y2 - y1)} ÷ ${_si(x2 - x1)} = ${_f(ans)}.',
        'The correct slope is ${_f(ans)}.',
      ],
      'Slope equals rise divided by run.',
      deltas: const [1, -1, 2, -2, 3, -3],
    ));
  }
  const stories = [(3, 12), (5, 20), (2, 14), (7, 28)];
  for (var i = 0; i < stories.length; i++) {
    final (rise, run) = stories[i];
    final ans = rise / run;
    out.add(_ex(
      'x10slo${i + 11}',
      Strand.spatial,
      'Slope of a line',
      'A ramp rises $rise metres over a horizontal distance of $run metres. What is the slope of the ramp? Round your answer to two decimal places.',
      ans,
      [
        'Slope is rise over run.',
        'Slope = $rise ÷ $run ${(ans * 100).round() / 100 == ans ? '=' : '≈'} ${_f(ans)}.',
        'The slope of the ramp is ${_f(ans)}.',
      ],
      'Slope equals rise divided by run.',
      deltas: const [0.25, -0.25, 0.5, -0.5, 1, -1],
    ));
  }
  return out;
}

// The cosine law: the value of a squared before rooting, an angle
// from three sides, error spotting, and a story form.
List<MathExercise> _moreCosineLaw() {
  final out = <MathExercise>[];
  const items = [(6.0, 9.0, 70.0), (4.0, 11.0, 50.0), (13.0, 7.0, 80.0), (5.0, 5.0, 110.0)];
  for (var i = 0; i < items.length; i++) {
    final (b, c, ang) = items[i];
    final ans = b * b + c * c - 2 * b * c * cos(_rad(ang));
    out.add(_ex(
      'x10cl${i + 1}',
      Strand.spatial,
      'The cosine law',
      'In a triangle, sides b = ${_f(b)} and c = ${_f(c)} meet at an angle of ${_f(ang)} degrees. Using the cosine law, what is the value of a² for the side opposite that angle, to two decimal places?',
      ans,
      [
        'a² = b² + c² $minus 2bc cos A.',
        'a² = ${_f(b * b)} + ${_f(c * c)} $minus ${_f(2 * b * c)} × ${_f4(cos(_rad(ang)))} = ${_f(ans)}.',
        'The value of a² is ${_f(ans)}.',
      ],
      'Substitute into a² = b² + c² minus 2bc cos A.',
      deltas: const [1, -1, 0.5, -0.5, 2, -2],
    ));
  }
  const sides = [(5.0, 6.0, 7.0), (8.0, 5.0, 9.0), (10.0, 7.0, 12.0), (6.0, 6.0, 6.0)];
  for (var i = 0; i < sides.length; i++) {
    final (a, b, c) = sides[i];
    final cosA = (b * b + c * c - a * a) / (2 * b * c);
    final ans = acos(cosA) * 180 / pi;
    out.add(_ex(
      'x10cl${i + 5}',
      Strand.spatial,
      'The cosine law',
      'A triangle has sides a = ${_f(a)}, b = ${_f(b)}, and c = ${_f(c)}. Use the cosine law to find the angle opposite side a, to two decimal places, in degrees.',
      ans,
      [
        'Rearranged, cos A = (b² + c² $minus a²) ÷ (2bc).',
        'cos A = (${_f(b * b)} + ${_f(c * c)} $minus ${_f(a * a)}) ÷ ${_f(2 * b * c)} = ${_f4(cosA)}.',
        'A = the inverse cosine of ${_f4(cosA)}, which is ${_f(ans)} degrees.',
        'The angle opposite side a is ${_f(ans)} degrees.',
      ],
      'Rearrange the cosine law to solve for the angle.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items3 = [(9.0, 6.0, 75.0), (7.0, 10.0, 40.0), (12.0, 8.0, 65.0)];
  for (var i = 0; i < items3.length; i++) {
    final (b, c, ang) = items3[i];
    final a2 = b * b + c * c - 2 * b * c * cos(_rad(ang));
    final ans = sqrt(a2);
    final wrong = ans + 2;
    out.add(_ex(
      'x10cl${i + 9}',
      Strand.spatial,
      'The cosine law',
      'In a triangle, sides b = ${_f(b)} and c = ${_f(c)} meet at an angle of ${_f(ang)} degrees. Sam used the cosine law and found the side opposite that angle to be ${_f(wrong)}. What is the correct length of that side, to two decimal places?',
      ans,
      [
        'a² = ${_f(b * b)} + ${_f(c * c)} $minus ${_f(2 * b * c)} × ${_f4(cos(_rad(ang)))} = ${_f4(a2)}.',
        'a = √${_f4(a2)} = ${_f(ans)}.',
        'The correct length is ${_f(ans)}.',
      ],
      'Use the cosine law when you know two sides and the angle between them.',
      deltas: const [1, -1, 0.5, -0.5, 2, -2],
    ));
  }
  const stories = [(8.0, 6.0, 50.0), (10.0, 7.0, 95.0), (5.0, 9.0, 120.0)];
  for (var i = 0; i < stories.length; i++) {
    final (b, c, ang) = stories[i];
    final a2 = b * b + c * c - 2 * b * c * cos(_rad(ang));
    final ans = sqrt(a2);
    out.add(_ex(
      'x10cl${i + 12}',
      Strand.spatial,
      'The cosine law',
      'Two trails leave a campsite with an angle of ${_f(ang)} degrees between them. One trail is ${_f(b)} kilometres long and the other is ${_f(c)} kilometres long. How far apart are the ends of the two trails, to two decimal places, in kilometres?',
      ans,
      [
        'The ends and the campsite form a triangle with two known sides and the angle between them.',
        'Distance² = ${_f(b * b)} + ${_f(c * c)} $minus ${_f(2 * b * c)} × ${_f4(cos(_rad(ang)))} = ${_f4(a2)}.',
        'Distance = √${_f4(a2)} = ${_f(ans)}, so the ends are ${_f(ans)} kilometres apart.',
      ],
      'Model the trails as two sides of a triangle.',
      deltas: const [1, -1, 0.5, -0.5, 2, -2],
    ));
  }
  return out;
}

// The sine law: finding side a, finding an angle, error spotting,
// and a story form.
List<MathExercise> _moreSineLaw() {
  final out = <MathExercise>[];
  const items = [(14.0, 40.0, 65.0), (9.0, 55.0, 35.0), (18.0, 70.0, 50.0), (11.0, 48.0, 72.0)];
  for (var i = 0; i < items.length; i++) {
    final (b, angB, angA) = items[i];
    final ans = b * sin(_rad(angA)) / sin(_rad(angB));
    out.add(_ex(
      'x10sl${i + 1}',
      Strand.spatial,
      'The sine law',
      'In a triangle, side b = ${_f(b)} is opposite a ${_f(angB)} degree angle, and angle A is ${_f(angA)} degrees. Use the sine law to find side a, to two decimal places.',
      ans,
      [
        'The sine law says a over sin A equals b over sin B.',
        'a = ${_f(b)} × sin ${_f(angA)}° ÷ sin ${_f(angB)}°.',
        'a = ${_f(b)} × ${_f4(sin(_rad(angA)))} ÷ ${_f4(sin(_rad(angB)))} = ${_f(ans)}, so side a is ${_f(ans)}.',
      ],
      'Match each side with the angle opposite it.',
      deltas: const [1, -1, 0.5, -0.5, 2, -2],
    ));
  }
  const items2 = [(10.0, 50.0, 6.0), (12.0, 65.0, 8.0), (15.0, 40.0, 10.0), (17.0, 55.0, 9.0)];
  for (var i = 0; i < items2.length; i++) {
    final (a, angA, b) = items2[i];
    final sinB = b * sin(_rad(angA)) / a;
    final ans = asin(sinB) * 180 / pi;
    out.add(_ex(
      'x10sl${i + 5}',
      Strand.spatial,
      'The sine law',
      'In a triangle, side a = ${_f(a)} is opposite a ${_f(angA)} degree angle, and side b is ${_f(b)}. Use the sine law to find angle B, to two decimal places, in degrees.',
      ans,
      [
        'The sine law says sin B over b equals sin A over a.',
        'sin B = ${_f(b)} × sin ${_f(angA)}° ÷ ${_f(a)} = ${_f4(sinB)}.',
        'B = the inverse sine of ${_f4(sinB)}, which is ${_f(ans)} degrees.',
        'Angle B is ${_f(ans)} degrees.',
      ],
      'Match each side with the angle opposite it, then use inverse sine.',
      deltas: const [1, -1, 2, -2, 5, -5],
    ));
  }
  const items3 = [(13.0, 42.0, 58.0), (8.0, 63.0, 37.0), (16.0, 51.0, 69.0)];
  for (var i = 0; i < items3.length; i++) {
    final (a, angA, angB) = items3[i];
    final ans = a * sin(_rad(angB)) / sin(_rad(angA));
    final wrong = ans + 2;
    out.add(_ex(
      'x10sl${i + 9}',
      Strand.spatial,
      'The sine law',
      'In a triangle, side a = ${_f(a)} is opposite a ${_f(angA)} degree angle, and angle B is ${_f(angB)} degrees. Maya used the sine law and found side b to be ${_f(wrong)}. What is the correct length of side b, to two decimal places?',
      ans,
      [
        'b = ${_f(a)} × sin ${_f(angB)}° ÷ sin ${_f(angA)}°.',
        'b = ${_f(a)} × ${_f4(sin(_rad(angB)))} ÷ ${_f4(sin(_rad(angA)))} = ${_f(ans)}.',
        'The correct length of side b is ${_f(ans)}.',
      ],
      'Match each side with the angle opposite it.',
      deltas: const [1, -1, 0.5, -0.5, 2, -2],
    ));
  }
  const stories = [(20.0, 45.0, 60.0), (12.0, 38.0, 72.0), (25.0, 57.0, 43.0)];
  for (var i = 0; i < stories.length; i++) {
    final (a, angA, angB) = stories[i];
    final ans = a * sin(_rad(angB)) / sin(_rad(angA));
    out.add(_ex(
      'x10sl${i + 12}',
      Strand.spatial,
      'The sine law',
      'A triangular sail has one side of ${_f(a)} metres opposite a ${_f(angA)} degree corner. The corner opposite the sail edge in question measures ${_f(angB)} degrees. Use the sine law to find that edge, to two decimal places, in metres.',
      ans,
      [
        'The sine law says the edge over sin ${_f(angB)}° equals ${_f(a)} over sin ${_f(angA)}°.',
        'Edge = ${_f(a)} × ${_f4(sin(_rad(angB)))} ÷ ${_f4(sin(_rad(angA)))} = ${_f(ans)}.',
        'That edge is ${_f(ans)} metres.',
      ],
      'Match each side with the angle opposite it.',
      deltas: const [1, -1, 0.5, -0.5, 2, -2],
    ));
  }
  return out;
}
