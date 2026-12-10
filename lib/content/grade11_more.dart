// Extra grade 11 drills that deepen every grade 11 topic pool.
// Each topic gains fourteen questions in shapes the original
// pools did not use, so ten question runs stop repeating.
// Answers are computed in code from the operands, and every
// steps list ends by stating the answer.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade11MoreDrills => [
      ..._csMore(),
      ..._discMore(),
      ..._drMore(),
      ..._evalMore(),
      ..._examMore(),
      ..._invMore(),
      ..._mmMore(),
      ..._tfMore(),
      ..._dataMore(),
      ..._annMore(),
      ..._ciMore(),
      ..._moMore(),
      ..._arithMore(),
      ..._prMore(),
      ..._elMore(),
      ..._gdMore(),
      ..._geoMore(),
      ..._perMore(),
      ..._sclMore(),
      ..._tbMore(),
    ];

String _si(int v) => v < 0 ? '$minus ${v.abs()}' : '$v';
String _term(num v) => v >= 0 ? '+ ${fmtNum(v.toDouble())}' : '$minus ${fmtNum(v.abs().toDouble())}';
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

MathExercise _mc(
  String id,
  Strand strand,
  String topic,
  String question,
  String answer,
  List<String> distractors,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.eleven,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: 0,
    answerText: answer,
    options: strOptions(answer, distractors, id),
    steps: steps,
    hint: hint,
  );
}

// Completing the square: new shapes are the constant in vertex
// form, the value that makes a perfect square, an error spotting
// form, a story form, and a comparison of two minimum values.
List<MathExercise> _csMore() {
  const items = [(4, 9), (10, 3), (6, 20), (8, 2), (12, 30), (14, 5), (16, 11), (18, 7), (20, 14), (22, 6), (24, 18), (26, 10), (28, 4), (30, 25)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (b, c) = items[i];
        final half = b ~/ 2;
        final k = c - half * half;
        final id = 'x11cs${i + 1}';
        switch (i % 5) {
          case 0:
            return _ex(id, Strand.algebra, 'Completing the square',
                'Writing f(x) = x² ${_term(b)}x ${_term(c)} in vertex form gives (x ${_term(half)})² plus a constant. What is that constant?',
                k.toDouble(),
                [
                  'Half of ${_si(b)} is ${_si(half)}, and ${_si(half)}² = ${half * half}.',
                  'Subtract ${half * half} from ${_si(c)} to keep the value unchanged: ${_si(c)} $minus ${half * half} = ${_si(k)}.',
                  'The constant in vertex form is ${_f(k)}.',
                ],
                'Complete the square, then balance the constant.');
          case 1:
            return _ex(id, Strand.algebra, 'Completing the square',
                'What number must be added to x² ${_term(b)}x to make a perfect square trinomial?',
                (half * half).toDouble(),
                [
                  'Take half of the middle coefficient: half of ${_si(b)} is ${_si(half)}.',
                  'Square it: ${_si(half)}² = ${half * half}.',
                  'The number to add is ${_f(half * half)}.',
                ],
                'Half the middle coefficient, then square it.');
          case 2:
            final wrong = k + 4;
            return _ex(id, Strand.algebra, 'Completing the square',
                'A student writes f(x) = x² ${_term(b)}x ${_term(c)} in vertex form and claims the constant term is ${_si(wrong)}. What should the constant term actually be?',
                k.toDouble(),
                [
                  'Half of ${_si(b)} is ${_si(half)}, and ${_si(half)}² = ${half * half}.',
                  'The constant is ${_si(c)} $minus ${half * half} = ${_si(k)}, not ${_si(wrong)}.',
                  'The constant term should be ${_f(k)}.',
                ],
                'Redo the balancing step and compare.');
          case 3:
            return _ex(id, Strand.algebra, 'Completing the square',
                'The profit model P(x) = x² ${_term(b)}x ${_term(c)} tracks profit in dollars for x items sold. What is the smallest possible value of P, in dollars?',
                k.toDouble(),
                [
                  'Complete the square: half of ${_si(b)} is ${_si(half)}, and ${_si(half)}² = ${half * half}.',
                  'P(x) = (x ${_term(half)})² ${_term(k)}, and a square is never negative.',
                  'The smallest possible value of P is ${_f(k)}.',
                ],
                'The smallest value is the constant in vertex form.');
          default:
            final b2 = b + 4;
            final half2 = b2 ~/ 2;
            final k2 = c + 9 - half2 * half2;
            final lower = min(k, k2);
            return _ex(id, Strand.algebra, 'Completing the square',
                'Function f has minimum value ${_si(k)} and function g(x) = x² ${_term(b2)}x ${_term(c + 9)} has minimum value ${_si(k2)}. What is the lower of the two minimum values?',
                lower.toDouble(),
                [
                  'For g, half of ${_si(b2)} is ${_si(half2)}, so its minimum is ${_si(c + 9)} $minus ${half2 * half2} = ${_si(k2)}.',
                  'Compare ${_si(k)} and ${_si(k2)} and take the smaller one.',
                  'The lower minimum value is ${_f(lower)}.',
                ],
                'Find both minimum values, then compare them.');
        }
      }(),
  ];
}

// Discriminant: new shapes are an error spotting form, a which
// description fits form, a story form, and a comparison form.
// Answers stay as root count labels because this topic is
// multiple choice.
List<MathExercise> _discMore() {
  const items = [
    (1, 6, 8, 'Two different real roots'),
    (1, 4, 3, 'Two different real roots'),
    (2, 4, 2, 'One repeated real root'),
    (1, 3, 9, 'No real roots'),
    (1, 8, 16, 'One repeated real root'),
    (3, 5, 2, 'Two different real roots'),
    (1, 2, 8, 'No real roots'),
    (2, 9, 10, 'Two different real roots'),
    (4, 4, 1, 'One repeated real root'),
    (1, 5, 9, 'No real roots'),
    (1, 7, 10, 'Two different real roots'),
    (2, 6, 9, 'No real roots'),
    (1, 10, 25, 'One repeated real root'),
    (5, 3, 1, 'Two different real roots'),
  ];
  const labels = ['Two different real roots', 'One repeated real root', 'No real roots', 'Four real roots'];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, c, label) = items[i];
        final disc = b * b - 4 * a * c;
        final id = 'x11di${i + 1}';
        final signStep = disc > 0
            ? 'A positive discriminant means two different real roots.'
            : disc == 0
                ? 'A discriminant of zero means one repeated real root.'
                : 'A negative discriminant means no real roots.';
        final distractors = [for (final l in labels) if (l != label) l];
        switch (i % 4) {
          case 0:
            final wrong = disc + 8;
            return _mc(id, Strand.algebra, 'Discriminant and number of roots',
                'A student computes the discriminant of ${a}x² ${_term(b)}x ${_term(c)} = 0 and gets ${_si(wrong)}. Judging by the correct discriminant, how many real roots does the equation have?',
                label, distractors,
                [
                  'The discriminant is b² $minus 4ac = ${b * b} $minus ${4 * a * c} = ${_si(disc)}, not ${_si(wrong)}.',
                  signStep,
                  'The correct choice is: $label.',
                ],
                'Recompute b squared minus 4ac before judging.');
          case 1:
            return _mc(id, Strand.algebra, 'Discriminant and number of roots',
                'Which root description fits the equation ${a}x² ${_term(b)}x ${_term(c)} = 0?',
                label, distractors,
                [
                  'The discriminant is b² $minus 4ac = ${b * b} $minus ${4 * a * c} = ${_si(disc)}.',
                  signStep,
                  'The correct choice is: $label.',
                ],
                'The sign of the discriminant picks the description.');
          case 2:
            return _mc(id, Strand.algebra, 'Discriminant and number of roots',
                'A garden design leads to the equation ${a}x² ${_term(b)}x ${_term(c)} = 0 for a length x. How many real solutions does this equation have?',
                label, distractors,
                [
                  'The discriminant is b² $minus 4ac = ${b * b} $minus ${4 * a * c} = ${_si(disc)}.',
                  signStep,
                  'The correct choice is: $label.',
                ],
                'Story or not, the discriminant decides the count.');
          default:
            return _mc(id, Strand.algebra, 'Discriminant and number of roots',
                'Two equations are compared. The second one is ${a}x² ${_term(b)}x ${_term(c)} = 0. How many real roots does the second equation have?',
                label, distractors,
                [
                  'Focus on the second equation: its discriminant is ${b * b} $minus ${4 * a * c} = ${_si(disc)}.',
                  signStep,
                  'The correct choice is: $label.',
                ],
                'Only the second equation matters here.');
        }
      }(),
  ];
}

// Domain and range: new shapes are an error spotting form, a
// which statement fits form, and story flavoured domain and
// range questions. Answers stay as statement strings because
// this topic is multiple choice.
List<MathExercise> _drMore() {
  return [
    for (var i = 0; i < 14; i++)
      () {
        final id = 'x11dr${i + 1}';
        final a = 2 + i;
        switch (i % 5) {
          case 0:
            final ans = 'x is ${_si(a)} or more';
            return _mc(id, Strand.algebra, 'Domain and range',
                'A student says the domain of f(x) = √(x $minus ${_si(a)}) is all real numbers. What is the correct domain?',
                ans,
                ['All real numbers', 'x is 0 or more', 'x is ${_si(a)} or less'],
                [
                  'A square root needs the inside to be zero or more, so x $minus ${_si(a)} must be at least 0.',
                  'That gives x at least ${_si(a)}.',
                  'The correct choice is: $ans.',
                ],
                'Set the inside of the root to zero or more.');
          case 1:
            final ans = 'y is ${_si(a + 3)} or more';
            return _mc(id, Strand.algebra, 'Domain and range',
                'Which range fits f(x) = x² + ${a + 3}?',
                ans,
                ['All real numbers', 'y is 0 or more', 'y is ${_si(a + 3)} or less'],
                [
                  'x² is never negative, so x² + ${a + 3} is never below ${a + 3}.',
                  'Every value from ${a + 3} upward can be reached.',
                  'The correct choice is: $ans.',
                ],
                'A square bottoms out at zero.');
          case 2:
            final ans = 'All real numbers except ${_si(a)}';
            return _mc(id, Strand.algebra, 'Domain and range',
                'A tank model uses f(x) = 12 ÷ (x $minus ${_si(a)}) litres. For which domain does the model work?',
                ans,
                ['All real numbers', 'All real numbers except 0', 'x is ${_si(a)} or more'],
                [
                  'A fraction fails only when its bottom is zero.',
                  'x $minus ${_si(a)} is zero when x is ${_si(a)}, so that single value is excluded.',
                  'The correct choice is: $ans.',
                ],
                'Find the x value that zeroes the bottom.');
          case 3:
            final top = a + 5;
            final ans = 'y is ${_si(top)} or less';
            return _mc(id, Strand.algebra, 'Domain and range',
                'Which range fits f(x) = $minus x² + $top?',
                ans,
                ['All real numbers', 'y is ${_si(top)} or more', 'y is 0 or less'],
                [
                  'The negative square is never positive, so $minus x² + $top never rises above $top.',
                  'Every value at or below $top can be reached.',
                  'The correct choice is: $ans.',
                ],
                'A downward parabola has a highest point.');
          default:
            final aa = a + 3;
            final ans = 'x is ${_si(-aa)} or more';
            return _mc(id, Strand.algebra, 'Domain and range',
                'What is the domain of f(x) = √(x + $aa)?',
                ans,
                ['All real numbers', 'x is ${_si(aa)} or more', 'x is more than 0'],
                [
                  'The inside of the root must be zero or more: x + $aa is at least 0.',
                  'That gives x at least ${_si(-aa)}.',
                  'The correct choice is: $ans.',
                ],
                'Solve the inside being at least zero.');
        }
      }(),
  ];
}

// Evaluating functions: new shapes are a linear evaluation, a
// cubic evaluation, a missing input form, a story form, a sum
// of two functions form, and an error spotting form.
List<MathExercise> _evalMore() {
  const items = [(3, 5, 7), (4, 2, 6), (2, 9, 8), (5, 3, 4), (6, 1, 9), (3, 8, 5), (7, 4, 3), (2, 6, 11), (4, 7, 5), (5, 2, 8), (6, 5, 4), (3, 3, 10), (8, 2, 6), (4, 9, 7)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, x) = items[i];
        final id = 'x11ev${i + 1}';
        switch (i % 6) {
          case 0:
            final ans = (a * x + b).toDouble();
            return _ex(id, Strand.algebra, 'Evaluating functions',
                'For f(x) = ${a}x ${_term(b)}, what is f(${_si(x)})?',
                ans,
                [
                  'Put ${_si(x)} in place of x.',
                  'f(${_si(x)}) = ${a * x} ${_term(b)}.',
                  'f(${_si(x)}) = ${_f(ans)}.',
                ],
                'Multiply first, then add.');
          case 1:
            final ans = (x * x * x + b).toDouble();
            return _ex(id, Strand.algebra, 'Evaluating functions',
                'For g(x) = x³ ${_term(b)}, what is g(${_si(x)})?',
                ans,
                [
                  'Cube the input: ${_si(x)}³ = ${x * x * x}.',
                  'g(${_si(x)}) = ${x * x * x} ${_term(b)}.',
                  'g(${_si(x)}) = ${_f(ans)}.',
                ],
                'A cube means the number times itself three times.');
          case 2:
            final y0 = a * x + b;
            return _ex(id, Strand.algebra, 'Evaluating functions',
                'For f(x) = ${a}x ${_term(b)}, the output f(x) equals $y0. What is the input x?',
                x.toDouble(),
                [
                  'Solve ${a}x ${_term(b)} = $y0.',
                  '${a}x = $y0 ${_term(-b)} = ${y0 - b}, so x = ${y0 - b} ÷ $a.',
                  'The input x is ${_f(x)}.',
                ],
                'Work backwards from the output.');
          case 3:
            final ans = a * x + b;
            return _ex(id, Strand.algebra, 'Evaluating functions',
                'A taxi company charges using C(k) = ${a}k ${_term(b)} dollars for a ride of k kilometres. What does C(${_si(x)}) equal, in dollars?',
                ans.toDouble(),
                [
                  'Put k = ${_si(x)} into the charging rule.',
                  'C(${_si(x)}) = ${a * x} ${_term(b)} = ${_f(ans)}.',
                  'C(${_si(x)}) equals ${_f(ans)}.',
                ],
                'Substitute the distance into the rule.');
          case 4:
            final gx = 2 * x + a;
            final ans = (a * x + b) + gx;
            return _ex(id, Strand.algebra, 'Evaluating functions',
                'For f(x) = ${a}x ${_term(b)} and g(x) = 2x ${_term(a)}, what is f(${_si(x)}) + g(${_si(x)})?',
                ans.toDouble(),
                [
                  'f(${_si(x)}) = ${a * x} ${_term(b)} = ${a * x + b}.',
                  'g(${_si(x)}) = ${2 * x} ${_term(a)} = $gx.',
                  'Adding gives ${a * x + b} + $gx = ${_f(ans)}, so the sum is ${_f(ans)}.',
                ],
                'Evaluate each function, then add.');
          default:
            final wrong = a * (x + 1) + b;
            final ans = (a * x + b).toDouble();
            return _ex(id, Strand.algebra, 'Evaluating functions',
                'A student evaluates f(x) = ${a}x ${_term(b)} at x = ${_si(x)} and writes ${_f(wrong)}. What is the correct value of f(${_si(x)})?',
                ans,
                [
                  'Substitute ${_si(x)} for x, not ${_si(x + 1)}.',
                  'f(${_si(x)}) = ${a * x} ${_term(b)}.',
                  'The correct value is ${_f(ans)}.',
                ],
                'Check which number was substituted.');
        }
      }(),
  ];
}

// Exam readiness: new shapes are a vertex position question, a
// smallest allowed input question, a smallest output question,
// a story evaluation, and an error spotting form, mixed with
// fresh versions of the core exam skills.
List<MathExercise> _examMore() {
  const items = [(3, 2, 4), (2, 5, 3), (4, 1, 5), (5, 3, 2), (3, 6, 4), (6, 2, 3), (2, 4, 6), (4, 5, 3), (5, 1, 4), (3, 3, 5), (6, 4, 2), (2, 7, 3), (4, 2, 5), (5, 6, 3)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, x) = items[i];
        final id = 'x11ef${i + 1}';
        switch (i % 7) {
          case 0:
            final vx = -b / (2 * a);
            final ans = a * vx * vx + b * vx;
            final approx = (ans * 100).round() / 100 != ans;
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'What is the minimum value of f(x) = ${a}x² ${_term(b)}x? Round your answer to two decimal places.',
                ans,
                [
                  'The vertex sits at x ${approx ? '≈' : '='} ${_f(vx)}.',
                  'f(${_f(vx)}) ${approx ? '≈' : '='} ${_f(ans)}.',
                  'The minimum value is ${_f(ans)}.',
                ],
                'The minimum sits at the vertex.');
          case 1:
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'What is the smallest x value allowed for f(x) = √(x $minus ${_si(a)})?',
                a.toDouble(),
                [
                  'The inside of a square root must be zero or more.',
                  'x $minus ${_si(a)} reaches zero at x = ${_si(a)}, and smaller inputs fail.',
                  'The smallest allowed x value is ${_f(a)}.',
                ],
                'Find where the inside of the root hits zero.');
          case 2:
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'What is the smallest y value produced by f(x) = x² + $b?',
                b.toDouble(),
                [
                  'x² is never below zero.',
                  'So x² + $b is never below $b, and x = 0 reaches it.',
                  'The smallest y value is ${_f(b)}.',
                ],
                'A square has a floor of zero.');
          case 3:
            final ans = (a * x + b).toDouble();
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'A gym charges using C(m) = ${a}m ${_term(b)} dollars for m months of membership. What is C(${_si(x)}), in dollars?',
                ans,
                [
                  'Put m = ${_si(x)} into the charging rule.',
                  'C(${_si(x)}) = ${a * x} ${_term(b)}.',
                  'C(${_si(x)}) is ${_f(ans)}.',
                ],
                'Substitute the number of months.');
          case 4:
            final wrong = a * x + b + a;
            final ans = (a * x + b).toDouble();
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'On a test, a student finds f(${_si(x)}) = ${_f(wrong)} for f(x) = ${a}x ${_term(b)}. What is the correct value of f(${_si(x)})?',
                ans,
                [
                  'Substitute carefully: $a × ${_si(x)} = ${a * x}.',
                  'f(${_si(x)}) = ${a * x} ${_term(b)}.',
                  'The correct value is ${_f(ans)}.',
                ],
                'Redo the substitution step by step.');
          case 5:
            final ans = (b * b - 4 * a * x).toDouble();
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'Exam style: compute the discriminant of ${a}x² ${_term(b)}x ${_term(x)} = 0. What is its value?',
                ans,
                [
                  'The discriminant is b² $minus 4ac with a = ${_si(a)}, b = ${_si(b)}, and c = ${_si(x)}.',
                  'Discriminant = ${b * b} $minus ${4 * a * x} = ${_f(ans)}.',
                  'The discriminant value is ${_f(ans)}.',
                ],
                'Discriminant equals b squared minus 4ac.');
          default:
            final y0 = a * x + b;
            return _ex(id, Strand.algebra, 'Exam readiness: functions',
                'For f(x) = ${a}x ${_term(b)}, which input produces the output $y0?',
                x.toDouble(),
                [
                  'Solve ${a}x ${_term(b)} = $y0 for x.',
                  '${a}x = ${y0 - b}, so x = ${y0 - b} ÷ $a = ${_si(x)}.',
                  'The input is ${_f(x)}.',
                ],
                'Undo the operations in reverse order.');
        }
      }(),
  ];
}

// Inverse functions: new shapes are a missing input form with
// fresh wording, a story form, an error spotting form, and a
// comparison of two inverse values.
List<MathExercise> _invMore() {
  const items = [(3, 4, 25), (4, 3, 31), (2, 7, 23), (5, 4, 39), (3, 9, 30), (6, 2, 38), (4, 6, 34), (2, 11, 29), (7, 3, 45), (5, 8, 43), (3, 5, 26), (4, 9, 41), (6, 4, 40), (2, 13, 35)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, b, y0) = items[i];
        final ans = ((y0 - b) / a).toDouble();
        final id = 'x11inv${i + 1}';
        switch (i % 4) {
          case 0:
            return _ex(id, Strand.algebra, 'Inverse functions',
                'For f(x) = ${a}x ${_term(b)}, what input x gives the output $y0?',
                ans,
                [
                  'Set ${a}x ${_term(b)} = $y0 and solve.',
                  '${a}x = $y0 ${_term(-b)} = ${y0 - b}.',
                  'x = ${y0 - b} ÷ $a = ${_f(ans)}, so the input is ${_f(ans)}.',
                ],
                'An inverse question is an equation to solve.');
          case 1:
            return _ex(id, Strand.algebra, 'Inverse functions',
                'A pricing rule uses P(n) = ${a}n ${_term(b)} dollars for n tickets. A group paid \$$y0 in total. How many tickets did the group buy?',
                ans,
                [
                  'Solve ${a}n ${_term(b)} = $y0 for n.',
                  '${a}n = ${y0 - b}, so n = ${y0 - b} ÷ $a.',
                  'The group bought ${_f(ans)} tickets.',
                ],
                'Undo the pricing rule to recover the count.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 2:
            final wrong = ans + 2;
            return _ex(id, Strand.algebra, 'Inverse functions',
                'A student claims the inverse of f(x) = ${a}x ${_term(b)} sends $y0 to ${_f(wrong)}. What does the inverse actually send $y0 to?',
                ans,
                [
                  'Check by substitution: f(${_f(wrong)}) = ${_f(a * wrong + b)}, not $y0.',
                  'Solve ${a}x ${_term(b)} = $y0: x = ${y0 - b} ÷ $a.',
                  'The inverse sends $y0 to ${_f(ans)}.',
                ],
                'Test the claim by running f forwards.');
          default:
            final y1 = y0 + a * 3;
            final v1 = ((y1 - b) / a).toDouble();
            final bigger = max(ans, v1);
            return _ex(id, Strand.algebra, 'Inverse functions',
                'For f(x) = ${a}x ${_term(b)}, the inverse sends $y0 to ${_f(ans)} and sends $y1 to ${_f(v1)}. What is the larger of these two inverse values?',
                bigger,
                [
                  'Inverse values come from solving ${a}x ${_term(b)} = output.',
                  'The two values are ${_f(ans)} and ${_f(v1)}.',
                  'The larger inverse value is ${_f(bigger)}.',
                ],
                'Find both values, then pick the larger.');
        }
      }(),
  ];
}

// Maximum and minimum values: new shapes are a story form for
// a projectile, a story form for profit, a vertex position
// question, an error spotting form, and a comparison form.
List<MathExercise> _mmMore() {
  const items = [(-1, 8, 12), (1, 6, 5), (-1, 12, 20), (1, 10, 9), (-2, 8, 6), (-2, 4, 3), (-1, 14, 15), (1, 12, 20), (-2, 12, 10), (2, 8, 1), (-1, 6, 25), (1, 4, 8), (-2, 16, 4), (2, 12, 7)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (s, b, c) = items[i];
        final vx = -b / (2 * s);
        final val = s * vx * vx + b * vx + c;
        final word = s < 0 ? 'maximum' : 'minimum';
        final id = 'x11mm${i + 1}';
        final lead = s == -1 ? '${minus}x²' : s == 1 ? 'x²' : '${_si(s)}x²';
        switch (i % 5) {
          case 0:
            return _ex(id, Strand.algebra, 'Maximum and minimum values',
                'A ball follows the height model h(t) = $lead ${_term(b)}t ${_term(c)} metres after t seconds. What is the greatest height the ball reaches, in metres?',
                val,
                [
                  'The greatest height sits at the vertex, t = ${_f(vx)}.',
                  'h(${_f(vx)}) = ${_f(val)}.',
                  'The greatest height is ${_f(val)} metres.',
                ],
                'A downward opening model peaks at its vertex.');
          case 1:
            return _ex(id, Strand.algebra, 'Maximum and minimum values',
                'A shop models daily profit as P(x) = $lead ${_term(b)}x ${_term(c)} dollars when x items are sold. What is the $word value of P, in dollars?',
                val,
                [
                  'The extreme value sits at the vertex, x = ${_f(vx)}.',
                  'P(${_f(vx)}) = ${_f(val)}.',
                  'The $word value of P is ${_f(val)}.',
                ],
                'Evaluate the model at its vertex.');
          case 2:
            return _ex(id, Strand.algebra, 'Maximum and minimum values',
                'For f(x) = $lead ${_term(b)}x ${_term(c)}, at what x value does the $word occur?',
                vx,
                [
                  'The vertex is at x = negative b over 2a.',
                  'x = ${_si(-b)} ÷ ${_si(2 * s)} = ${_f(vx)}.',
                  'The $word occurs at x = ${_f(vx)}.',
                ],
                'This time the position is asked, not the value.');
          case 3:
            final wrong = val + 5;
            return _ex(id, Strand.algebra, 'Maximum and minimum values',
                'A student says the $word value of f(x) = $lead ${_term(b)}x ${_term(c)} is ${_f(wrong)}. What is the correct $word value?',
                val,
                [
                  'The vertex is at x = ${_f(vx)}.',
                  'f(${_f(vx)}) = ${_f(val)}, which is not ${_f(wrong)}.',
                  'The correct $word value is ${_f(val)}.',
                ],
                'Evaluate at the vertex yourself.');
          default:
            final val2 = val + 6;
            final pick = s < 0 ? max(val, val2) : min(val, val2);
            return _ex(id, Strand.algebra, 'Maximum and minimum values',
                'Function f has $word value ${_f(val)} and function g has $word value ${_f(val2)}. For ${s < 0 ? 'a maximum contest, the higher value wins' : 'a minimum contest, the lower value wins'}. What is the winning value?',
                pick,
                [
                  'Compare ${_f(val)} with ${_f(val2)}.',
                  s < 0 ? 'For maximums, take the higher one.' : 'For minimums, take the lower one.',
                  'The winning value is ${_f(pick)}.',
                ],
                'Compare the two extreme values directly.');
        }
      }(),
  ];
}

// Transformations: new shapes are a reflection form, a vertical
// stretch form, a shift size question, an error spotting form,
// and a combined shift story form.
List<MathExercise> _tfMore() {
  const items = [(3, 6, 2, 5), (5, 2, 4, 3), (1, 9, 3, 6), (7, 4, 5, 2), (2, 8, 6, 4), (6, 3, 2, 7), (4, 5, 3, 3), (8, 1, 4, 5), (3, 7, 5, 6), (5, 5, 2, 4), (2, 4, 7, 3), (6, 6, 3, 5), (4, 2, 5, 4), (7, 8, 2, 6)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (x, y, h, k) = items[i];
        final id = 'x11tf${i + 1}';
        switch (i % 5) {
          case 0:
            final ans = (-y).toDouble();
            return _ex(id, Strand.algebra, 'Transformations of functions',
                'The point (${_si(x)}, ${_si(y)}) is on the graph of f. The graph of g(x) = $minus f(x) reflects f in the x axis. What is the y coordinate of the matching point on g?',
                ans,
                [
                  'A reflection in the x axis keeps x the same and flips the sign of y.',
                  'The point moves to (${_si(x)}, ${_si(-y)}).',
                  'The y coordinate is ${_f(ans)}.',
                ],
                'Reflection flips the sign of one coordinate.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 1:
            final ans = (k * y).toDouble();
            return _ex(id, Strand.algebra, 'Transformations of functions',
                'The point (${_si(x)}, ${_si(y)}) is on the graph of f. The graph of g(x) = ${k}f(x) stretches f vertically by a factor of $k. What is the y coordinate of the matching point on g?',
                ans,
                [
                  'A vertical stretch multiplies every y coordinate by $k.',
                  'New y = $k × ${_si(y)} = ${_si(k * y)}.',
                  'The y coordinate is ${_f(ans)}.',
                ],
                'Stretching multiplies the y values.',
                deltas: const [2, -2, 4, -4, 6, -6]);
          case 2:
            return _ex(id, Strand.algebra, 'Transformations of functions',
                'The graph of g(x) = f(x) + ${_si(k)} is the graph of f moved up by some amount. By how many units does the y coordinate of every point change?',
                k.toDouble(),
                [
                  'Adding ${_si(k)} outside the function adds ${_si(k)} to every output.',
                  'Each y coordinate grows by exactly that amount.',
                  'The y coordinate changes by ${_f(k)} units.',
                ],
                'The number added outside lands on the y values.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 3:
            final wrongX = x - h;
            final ans = (x + h).toDouble();
            return _ex(id, Strand.algebra, 'Transformations of functions',
                'The point (${_si(x)}, ${_si(y)}) is on f, and g(x) = f(x ${_term(-h)}) shifts f right by ${_si(h)}. A student moves the point to x = ${_si(wrongX)}. What is the correct x coordinate on g?',
                ans,
                [
                  'Shifting right adds to x coordinates, it does not subtract.',
                  'New x = ${_si(x)} + ${_si(h)} = ${_si(x + h)}.',
                  'The correct x coordinate is ${_f(ans)}.',
                ],
                'Right means add to x.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          default:
            final ans = (y + k).toDouble();
            return _ex(id, Strand.algebra, 'Transformations of functions',
                'A weather graph shows temperature over a day. A revised graph shifts every reading up by ${_si(k)} degrees. A reading of ${_si(y)} degrees on the first graph becomes what on the revised graph?',
                ans,
                [
                  'Shifting up adds ${_si(k)} to every value.',
                  '${_si(y)} + ${_si(k)} = ${_si(y + k)}.',
                  'The revised reading is ${_f(ans)} degrees.',
                ],
                'Every value moves by the same amount.',
                deltas: const [1, -1, 2, -2, 3, -3]);
        }
      }(),
  ];
}

// One variable data: new shapes are a missing value form, a
// count above the mean form, a combined groups mean form, an
// error spotting form, and story forms for median and mode.
List<MathExercise> _dataMore() {
  const sets = [
    [4, 7, 9, 12, 13],
    [6, 8, 11, 14, 16],
    [5, 10, 12, 15, 18],
    [8, 9, 13, 17, 18],
    [3, 6, 10, 14, 17],
    [7, 11, 12, 16, 19],
    [9, 10, 14, 15, 17],
    [2, 5, 9, 13, 16],
    [6, 9, 10, 15, 20],
    [4, 8, 13, 14, 21],
    [5, 7, 12, 16, 20],
    [8, 12, 13, 18, 19],
    [3, 9, 11, 15, 22],
    [6, 10, 15, 17, 22],
  ];
  return [
    for (var i = 0; i < sets.length; i++)
      () {
        final set = sets[i];
        final sum = set.fold<int>(0, (s, v) => s + v);
        final mean = sum / set.length;
        final id = 'x11ov${i + 1}';
        switch (i % 5) {
          case 0:
            final missing = set.last;
            final known = set.sublist(0, set.length - 1);
            final knownSum = known.fold<int>(0, (s, v) => s + v);
            return _ex(id, Strand.data, 'One variable data analysis',
                'The mean of the five values ${known.join(', ')} and one missing value is ${_f(mean)}. What is the missing value?',
                missing.toDouble(),
                [
                  'Five values with mean ${_f(mean)} have total ${_f(mean)} × 5 = ${_f(mean * 5)}.',
                  'The known values add to $knownSum, so the missing value is ${_f(mean * 5)} $minus $knownSum.',
                  'The missing value is ${_f(missing)}.',
                ],
                'Multiply the mean by the count to get the total.');
          case 1:
            final above = set.where((v) => v > mean).length;
            return _ex(id, Strand.data, 'One variable data analysis',
                'For the data set ${set.join(', ')}, how many values are greater than the mean?',
                above.toDouble(),
                [
                  'The mean is $sum ÷ ${set.length} = ${_f(mean)}.',
                  'Count the values strictly above ${_f(mean)}: there are $above of them.',
                  'The count above the mean is ${_f(above)}.',
                ],
                'Find the mean first, then count.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 2:
            final extra = set.first + 2;
            final totalCount = set.length + 1;
            final combined = (sum + extra) / totalCount;
            return _ex(id, Strand.data, 'One variable data analysis',
                'A class records scores ${set.join(', ')}. One more score of $extra is added. What is the new mean of all the scores? Round your answer to two decimal places.',
                combined,
                [
                  'The first scores total $sum.',
                  'Adding $extra gives a total of ${sum + extra} over $totalCount scores.',
                  'The new mean is ${_f(combined)}.',
                ],
                'Add the new value to the total and recount.');
          case 3:
            final wrongRange = set.last - set.first + 3;
            final range = set.last - set.first;
            return _ex(id, Strand.data, 'One variable data analysis',
                'A student says the range of ${set.join(', ')} is $wrongRange. What is the correct range?',
                range.toDouble(),
                [
                  'The largest value is ${set.last} and the smallest is ${set.first}.',
                  'Range = ${set.last} $minus ${set.first} = $range.',
                  'The correct range is ${_f(range)}.',
                ],
                'Range is largest minus smallest.');
          default:
            final median = set[set.length ~/ 2].toDouble();
            return _ex(id, Strand.data, 'One variable data analysis',
                'Quiz marks for one student across five quizzes are ${set.join(', ')}. What is the median mark?',
                median,
                [
                  'The marks are already in order: ${set.join(', ')}.',
                  'The middle mark of five is the third one.',
                  'The median mark is ${_f(median)}.',
                ],
                'The median is the middle value once sorted.');
        }
      }(),
  ];
}

// Annuities: new shapes are a total deposits question, an
// interest earned question, a missing payment question, a
// story form, and a comparison form.
List<MathExercise> _annMore() {
  const items = [(120.0, 0.04, 5), (90.0, 0.05, 4), (160.0, 0.03, 6), (75.0, 0.06, 3), (220.0, 0.045, 5), (140.0, 0.035, 4), (60.0, 0.05, 6), (180.0, 0.025, 8), (110.0, 0.04, 7), (260.0, 0.03, 5), (95.0, 0.055, 4), (130.0, 0.04, 6), (210.0, 0.02, 9), (85.0, 0.05, 5)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (pmt, r, n) = items[i];
        final fv = pmt * (pow(1 + r, n) - 1) / r;
        final id = 'x11an${i + 1}';
        switch (i % 5) {
          case 0:
            final deposits = pmt * n;
            return _ex(id, Strand.financial, 'Annuities and future value',
                'Deposits of \$${_f(pmt)} are made at the end of each period for $n periods. Ignoring interest, what total amount is deposited, in dollars?',
                deposits,
                [
                  'Each of the $n periods adds one deposit of \$${_f(pmt)}.',
                  'Total deposited = $n × ${_f(pmt)} = ${_f(deposits)}.',
                  'The total deposited is \$${_f(deposits)}.',
                ],
                'Interest aside, deposits simply add up.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 1:
            final interest = fv - pmt * n;
            return _ex(id, Strand.financial, 'Annuities and future value',
                'Deposits of \$${_f(pmt)} at the end of each period for $n periods at ${_f(r * 100)} percent per period grow to \$${_f(fv)}. How much of that final amount is interest, in dollars? Give your answer to two decimal places.',
                interest,
                [
                  'The deposits themselves total $n × ${_f(pmt)} = ${_f(pmt * n)}.',
                  'Interest = ${_f(fv)} $minus ${_f(pmt * n)}.',
                  'The interest earned is \$${_f(interest)}.',
                ],
                'Subtract the deposits from the final amount.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 2:
            final target = fv;
            final needed = target * r / (pow(1 + r, n) - 1);
            return _ex(id, Strand.financial, 'Annuities and future value',
                'An annuity at ${_f(r * 100)} percent per period must reach \$${_f(target)} after $n end of period deposits. Using PMT = FV × i ÷ ((1 + i)^n $minus 1), what deposit is needed each period, to two decimal places, in dollars?',
                needed,
                [
                  'Put FV = ${_f(target)}, i = ${_f4(r)}, and n = $n into the rearranged formula.',
                  'PMT = ${_f(target)} × ${_f4(r)} ÷ ${_f4(pow(1 + r, n) - 1)}.',
                  'The deposit needed is \$${_f(needed)}.',
                ],
                'The payment formula is the future value formula rearranged.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 3:
            return _ex(id, Strand.financial, 'Annuities and future value',
                'Maya deposits \$${_f(pmt)} at the end of each month for $n months into an account paying ${_f(r * 100)} percent per month. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, what is the future value, to two decimal places, in dollars?',
                fv,
                [
                  'Put PMT = ${_f(pmt)}, i = ${_f4(r)}, and n = $n into the formula.',
                  'FV = ${_f(pmt)} × (${_f4(pow(1 + r, n))} $minus 1) ÷ ${_f(r)}.',
                  'The future value is \$${_f(fv)}.',
                ],
                'Use the annuity formula exactly as given.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          default:
            final fv2 = (pmt + 40) * (pow(1 + r, n) - 1) / r;
            final diff = fv2 - fv;
            return _ex(id, Strand.financial, 'Annuities and future value',
                'One annuity pays \$${_f(pmt)} per period and another pays \$${_f(pmt + 40)} per period, both for $n periods at ${_f(r * 100)} percent per period. How much larger is the future value of the second annuity, to two decimal places, in dollars?',
                diff,
                [
                  'First future value: \$${_f(fv)}. Second future value: \$${_f(fv2)}.',
                  'Difference = ${_f(fv2)} $minus ${_f(fv)}.',
                  'The second annuity is larger by \$${_f(diff)}.',
                ],
                'Compute both future values, then subtract.',
                deltas: const [25, -25, 100, -100, 250, -250]);
        }
      }(),
  ];
}

// Compound interest: new shapes are an interest earned
// question, a missing principal question, a story form, an
// error spotting form, and a comparison form.
List<MathExercise> _ciMore() {
  const items = [(1200.0, 0.04, 3), (900.0, 0.05, 2), (2600.0, 0.03, 4), (700.0, 0.06, 3), (1800.0, 0.045, 2), (3400.0, 0.025, 5), (1100.0, 0.05, 4), (2200.0, 0.035, 3), (600.0, 0.07, 2), (4100.0, 0.02, 6), (1350.0, 0.04, 5), (2800.0, 0.03, 3), (950.0, 0.055, 4), (3600.0, 0.028, 4)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, r, n) = items[i];
        final fv = p * pow(1 + r, n);
        final id = 'x11ci${i + 1}';
        switch (i % 5) {
          case 0:
            final interest = fv - p;
            return _ex(id, Strand.financial, 'Compound interest',
                'An investment of \$${_f(p)} grows at ${_f(r * 100)} percent per period for $n periods. How much interest does it earn, to two decimal places, in dollars?',
                interest,
                [
                  'The final value is ${_f(p)} × ${_f4(1 + r)}^$n = ${_f(fv)}.',
                  'Interest = ${_f(fv)} $minus ${_f(p)}.',
                  'The interest earned is \$${_f(interest)}.',
                ],
                'Interest is the growth beyond the principal.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 1:
            final start = fv / pow(1 + r, n);
            return _ex(id, Strand.financial, 'Compound interest',
                'An account is worth \$${_f(fv)} after $n periods at ${_f(r * 100)} percent per period. Using P = A ÷ (1 + r)^n, what was the starting principal, to two decimal places, in dollars?',
                start,
                [
                  'Put A = ${_f(fv)}, r = ${_f4(r)}, and n = $n into the rearranged formula.',
                  'P = ${_f(fv)} ÷ ${_f4(pow(1 + r, n))}.',
                  'The starting principal was \$${_f(start)}.',
                ],
                'Divide the final amount back down by the growth.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 2:
            return _ex(id, Strand.financial, 'Compound interest',
                'Liam invests \$${_f(p)} in a savings plan paying ${_f(r * 100)} percent per period, compounded each period. What is his balance after $n periods, to two decimal places, in dollars?',
                fv,
                [
                  'Use A = P(1 + r)^n with P = ${_f(p)}, r = ${_f4(r)}, and n = $n.',
                  'A = ${_f(p)} × ${_f4(1 + r)}^$n.',
                  'His balance is \$${_f(fv)}.',
                ],
                'Compound growth multiplies by the same factor each period.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 3:
            final wrong = p * (1 + r * n);
            return _ex(id, Strand.financial, 'Compound interest',
                'A student values an investment of \$${_f(p)} at ${_f(r * 100)} percent per period for $n periods as \$${_f(wrong)}, using simple growth. What is the correct compound value, to two decimal places, in dollars?',
                fv,
                [
                  'Compound growth uses A = P(1 + r)^n, not P(1 + rn).',
                  'A = ${_f(p)} × ${_f4(1 + r)}^$n = ${_f(fv)}.',
                  'The correct compound value is \$${_f(fv)}.',
                ],
                'Compounding raises to a power; it does not just multiply.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          default:
            final fv2 = p * pow(1 + r + 0.01, n);
            final diff = fv2 - fv;
            return _ex(id, Strand.financial, 'Compound interest',
                'Two accounts each start with \$${_f(p)} for $n periods. One pays ${_f(r * 100)} percent per period and the other pays ${_f((r + 0.01) * 100)} percent per period. How much more is the second account worth, to two decimal places, in dollars?',
                diff,
                [
                  'First account: ${_f(p)} × ${_f4(1 + r)}^$n = ${_f(fv)}.',
                  'Second account: ${_f(p)} × ${_f4(1 + r + 0.01)}^$n = ${_f(fv2)}.',
                  'The second account is worth \$${_f(diff)} more.',
                ],
                'Value both accounts, then subtract.',
                deltas: const [25, -25, 100, -100, 250, -250]);
        }
      }(),
  ];
}

// Mortgage payments: new shapes are a total paid question, a
// total interest question, a story form, an error spotting
// form, and a missing principal question.
List<MathExercise> _moMore() {
  const items = [(160000.0, 0.0045, 12), (210000.0, 0.0038, 24), (135000.0, 0.005, 18), (275000.0, 0.004, 12), (95000.0, 0.0055, 24), (320000.0, 0.0032, 18), (175000.0, 0.0048, 12), (240000.0, 0.0041, 24), (110000.0, 0.0052, 18), (360000.0, 0.0036, 12), (145000.0, 0.0044, 24), (290000.0, 0.0039, 18), (85000.0, 0.0058, 12), (410000.0, 0.0043, 24)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (p, r, n) = items[i];
        final growth = pow(1 + r, n).toDouble();
        final m = p * r * growth / (growth - 1);
        final id = 'x11mo${i + 1}';
        switch (i % 5) {
          case 0:
            final total = m * n;
            return _ex(id, Strand.financial, 'Mortgage payments',
                'A mortgage of \$${fmtInt(p.toInt())} at a monthly rate of ${_f(r * 100)} percent has a monthly payment of \$${_f(m)} over $n payments. What is the total amount paid over all $n payments, to two decimal places, in dollars?',
                total,
                [
                  'Total paid = monthly payment × number of payments.',
                  'Total = ${_f(m)} × $n.',
                  'The total amount paid is \$${_f(total)}.',
                ],
                'The question gives the payment; just multiply it out.',
                deltas: const [250, -250, 500, -500, 1000, -1000]);
          case 1:
            final interest = m * n - p;
            return _ex(id, Strand.financial, 'Mortgage payments',
                'A mortgage of \$${fmtInt(p.toInt())} at a monthly rate of ${_f(r * 100)} percent over $n payments has monthly payment M = P × i(1 + i)^n ÷ ((1 + i)^n $minus 1). How much total interest is paid over the $n payments, to two decimal places, in dollars?',
                interest,
                [
                  'Here (1 + i)^n ≈ ${_f4(growth)}, so M ≈ \$${_f(m)}.',
                  'Total paid ≈ ${_f(m)} × $n ≈ ${_f(m * n)}. Interest is that minus the principal ${_f(p)}.',
                  'The total interest paid is \$${_f(interest)}.',
                ],
                'Interest is everything paid beyond the principal.',
                deltas: const [250, -250, 500, -500, 1000, -1000]);
          case 2:
            return _ex(id, Strand.financial, 'Mortgage payments',
                'A family borrows \$${fmtInt(p.toInt())} for a home. The monthly rate is ${_f(r * 100)} percent and the loan has $n monthly payments. Using M = P × i(1 + i)^n ÷ ((1 + i)^n $minus 1), what is the monthly payment, to two decimal places, in dollars?',
                m,
                [
                  'Here (1 + i)^n = ${_f4(growth)}.',
                  'M = ${_f(p)} × ${_f4(r)} × ${_f4(growth)} ÷ ${_f4(growth - 1)}.',
                  'The monthly payment is \$${_f(m)}.',
                ],
                'Use the formula exactly as given, one piece at a time.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          case 3:
            final wrong = m + 120;
            return _ex(id, Strand.financial, 'Mortgage payments',
                'A lender quotes a monthly payment of \$${_f(wrong)} for a mortgage of \$${fmtInt(p.toInt())} at a monthly rate of ${_f(r * 100)} percent over $n payments. Using M = P × i(1 + i)^n ÷ ((1 + i)^n $minus 1), what should the payment actually be, to two decimal places, in dollars?',
                m,
                [
                  'Here (1 + i)^n ≈ ${_f4(growth)}.',
                  'M = ${_f(p)} × ${_f4(r)} × ${_f4(growth)} ÷ ${_f4(growth - 1)} ≈ ${_f(m)}, not ${_f(wrong)}.',
                  'The payment should be \$${_f(m)}.',
                ],
                'Run the formula and compare with the quote.',
                deltas: const [25, -25, 100, -100, 250, -250]);
          default:
            final principal = m * (growth - 1) / (r * growth);
            return _ex(id, Strand.financial, 'Mortgage payments',
                'A monthly payment of \$${_f(m)} at a monthly rate of ${_f(r * 100)} percent over $n payments comes from the formula M = P × i(1 + i)^n ÷ ((1 + i)^n $minus 1). What principal P does that payment support, to two decimal places, in dollars?',
                principal,
                [
                  'Rearrange: P = M × ((1 + i)^n $minus 1) ÷ (i(1 + i)^n), with (1 + i)^n = ${_f4(growth)}.',
                  'P = ${_f(m)} × ${_f4(growth - 1)} ÷ ${_f4(r * growth)}.',
                  'The principal is \$${_f(principal)}.',
                ],
                'Solve the payment formula for P.',
                deltas: const [250, -250, 500, -500, 1000, -1000]);
        }
      }(),
  ];
}

// Arithmetic sequences: new shapes are a missing first term
// form, a find the difference form, a term count form, a story
// form, and an error spotting form.
List<MathExercise> _arithMore() {
  const items = [(6, 5, 9), (9, 3, 11), (4, 7, 8), (14, 2, 13), (7, 6, 10), (10, 4, 12), (5, 8, 7), (18, 3, 9), (8, 5, 14), (12, 6, 8), (3, 9, 11), (16, 4, 10), (9, 7, 12), (11, 5, 13)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, d, n) = items[i];
        final nth = a + (n - 1) * d;
        final id = 'x11ar${i + 1}';
        switch (i % 5) {
          case 0:
            return _ex(id, Strand.number, 'Arithmetic sequences and series',
                'An arithmetic sequence has common difference ${_si(d)} and its ${ordinal(n)} term is ${_si(nth)}. What is the first term?',
                a.toDouble(),
                [
                  'The ${ordinal(n)} term is a + ${n - 1} × ${_si(d)} = a + ${(n - 1) * d}.',
                  'So a = ${_si(nth)} $minus ${(n - 1) * d}.',
                  'The first term is ${_f(a)}.',
                ],
                'Run the term formula backwards.',
                deltas: const [5, -5, 10, -10, 20, -20]);
          case 1:
            final later = a + (n + 3) * d;
            return _ex(id, Strand.number, 'Arithmetic sequences and series',
                'An arithmetic sequence has first term ${_si(a)} and ${ordinal(n + 4)} term ${_si(later)}. What is the common difference?',
                d.toDouble(),
                [
                  'From term 1 to term ${n + 4} there are ${n + 3} steps of size d.',
                  'Total change = ${_si(later)} $minus ${_si(a)} = ${later - a}, spread over ${n + 3} steps.',
                  'The common difference is ${_f(d)}.',
                ],
                'Divide the total change by the number of steps.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 2:
            return _ex(id, Strand.number, 'Arithmetic sequences and series',
                'An arithmetic sequence starts at ${_si(a)} with common difference ${_si(d)}. The value ${_si(nth)} appears as one of the terms. Which term number is it?',
                n.toDouble(),
                [
                  'Solve ${_si(a)} + (n $minus 1) × ${_si(d)} = ${_si(nth)}.',
                  '(n $minus 1) = ${nth - a} ÷ ${_si(d)} = ${n - 1}.',
                  'It is term number ${_f(n)}.',
                ],
                'Work out how many steps of size d it takes.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 3:
            final sum = n * (a + nth) / 2;
            return _ex(id, Strand.number, 'Arithmetic sequences and series',
                'A staircase has ${_si(a)} bricks in its bottom step, and each higher step uses ${_si(d)} more bricks than the step below. How many bricks are in the first $n steps altogether?',
                sum,
                [
                  'The top of these steps has ${_si(a)} + ${n - 1} × ${_si(d)} = ${_si(nth)} bricks.',
                  'Total = $n ÷ 2 × (${_si(a)} + ${_si(nth)}).',
                  'There are ${_f(sum)} bricks altogether.',
                ],
                'Pair the first and last steps, as with any series sum.',
                deltas: const [5, -5, 10, -10, 20, -20]);
          default:
            final wrong = nth + d;
            return _ex(id, Strand.number, 'Arithmetic sequences and series',
                'A student finds the ${ordinal(n)} term of an arithmetic sequence starting at ${_si(a)} with common difference ${_si(d)} and writes ${_si(wrong)}. What is the correct ${ordinal(n)} term?',
                nth.toDouble(),
                [
                  'The ${ordinal(n)} term uses ${n - 1} steps of size d, not $n steps.',
                  'Term = ${_si(a)} + ${n - 1} × ${_si(d)} = ${_si(nth)}.',
                  'The correct ${ordinal(n)} term is ${_f(nth)}.',
                ],
                'Count the gaps between terms, not the terms.',
                deltas: const [5, -5, 10, -10, 20, -20]);
        }
      }(),
  ];
}

// Powers and roots: new shapes are a cube side story form, a
// missing exponent form, a comparison form, an error spotting
// form, and an evaluate wording form.
List<MathExercise> _prMore() {
  const items = [(64, 4), (125, 5), (216, 6), (343, 7), (512, 8), (729, 9), (1000, 10), (27, 3), (8, 2), (1331, 11), (1728, 12), (2197, 13), (3375, 15), (4096, 16)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (vol, side) = items[i];
        final id = 'x11pr${i + 1}';
        switch (i % 5) {
          case 0:
            return _ex(id, Strand.number, 'Evaluating powers and roots',
                'A cube shaped tank holds $vol litres when full, with volume equal to side cubed. What is the side length of the tank?',
                side.toDouble(),
                [
                  'Side cubed = $vol, so the side is the cube root of $vol.',
                  '$side × $side × $side = $vol.',
                  'The side length is ${_f(side)}.',
                ],
                'A cube root undoes a cube.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          case 1:
            final power = side * side;
            return _ex(id, Strand.number, 'Evaluating powers and roots',
                'What exponent makes $side raised to that exponent equal $power?',
                2.0,
                [
                  '$side × $side = $power, which is two copies of $side multiplied.',
                  'Two copies means the exponent is 2.',
                  'The exponent is ${_f(2)}.',
                ],
                'Count how many copies of the base are multiplied.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          case 2:
            final rootA = sqrt(vol).round();
            final sq = rootA * rootA;
            final cubeRoot = side;
            final bigger = max(sq == vol ? rootA : rootA, cubeRoot);
            final ans = max(sqrt(sq), cubeRoot.toDouble());
            return _ex(id, Strand.number, 'Evaluating powers and roots',
                'Which value is larger: the square root of $sq or the cube root of $vol? Give the larger value.',
                ans,
                [
                  'The square root of $sq is ${_f(sqrt(sq))} because ${_f(sqrt(sq))} × ${_f(sqrt(sq))} = $sq.',
                  'The cube root of $vol is ${_f(cubeRoot)}.',
                  'The larger value is ${_f(bigger)}.',
                ],
                'Evaluate both roots, then compare.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          case 3:
            final wrong = side + 3;
            return _ex(id, Strand.number, 'Evaluating powers and roots',
                'A student says the cube root of $vol is $wrong. What is the cube root of $vol actually?',
                side.toDouble(),
                [
                  'Check the claim: $wrong × $wrong × $wrong = ${wrong * wrong * wrong}, not $vol.',
                  '$side × $side × $side = $vol.',
                  'The cube root of $vol is ${_f(side)}.',
                ],
                'Cube the claim to test it.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          default:
            final fourth = side * side * side * side;
            return _ex(id, Strand.number, 'Evaluating powers and roots',
                'Evaluate $fourth to the power 1/4.',
                side.toDouble(),
                [
                  'A power of 1/4 means the fourth root.',
                  '$side multiplied by itself four times gives $fourth.',
                  'The value is ${_f(side)}.',
                ],
                'Fraction exponents are roots in disguise.',
                deltas: const [1, -1, 2, -2, 5, -5]);
        }
      }(),
  ];
}

// Exponent laws: new shapes are a product only form, a quotient
// only form, a power of a power form, a missing exponent form,
// and an error spotting form.
List<MathExercise> _elMore() {
  const items = [(2, 3, 2, 1), (3, 2, 3, 1), (5, 2, 2, 0), (2, 4, 1, 2), (4, 2, 2, 1), (3, 3, 1, 2), (10, 2, 1, 1), (2, 2, 4, 3), (6, 2, 1, 1), (3, 1, 3, 2), (2, 5, 2, 3), (5, 3, 1, 1), (4, 3, 1, 2), (2, 3, 3, 2)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (base, m, n, p) = items[i];
        final id = 'x11el${i + 1}';
        switch (i % 5) {
          case 0:
            final exp = m + n;
            final ans = pow(base, exp).toDouble();
            return _ex(id, Strand.number, 'Exponent laws',
                'What is the value of $base^$m × $base^$n?',
                ans,
                [
                  'Multiplying powers with the same base adds the exponents: $m + $n = $exp.',
                  '$base^$exp = ${_f(ans)}.',
                  'The value is ${_f(ans)}.',
                ],
                'Same base, multiplying: add the exponents.',
                deltas: const [8, -8, 16, -16, 100, -100]);
          case 1:
            final exp = m + n;
            final ans = pow(base, exp - p).toDouble();
            final bigExp = exp;
            return _ex(id, Strand.number, 'Exponent laws',
                'What is the value of $base^$bigExp ÷ $base^$p?',
                ans,
                [
                  'Dividing powers with the same base subtracts the exponents: $bigExp $minus $p = ${bigExp - p}.',
                  '$base^${bigExp - p} = ${_f(ans)}.',
                  'The value is ${_f(ans)}.',
                ],
                'Same base, dividing: subtract the exponents.',
                deltas: const [8, -8, 16, -16, 100, -100]);
          case 2:
            final exp = m * 2;
            final ans = pow(base, exp).toDouble();
            return _ex(id, Strand.number, 'Exponent laws',
                'What is the value of ($base^$m)²?',
                ans,
                [
                  'A power of a power multiplies the exponents: $m × 2 = $exp.',
                  '$base^$exp = ${_f(ans)}.',
                  'The value is ${_f(ans)}.',
                ],
                'Power of a power: multiply the exponents.',
                deltas: const [8, -8, 16, -16, 100, -100]);
          case 3:
            final total = m + n;
            return _ex(id, Strand.number, 'Exponent laws',
                '$base^$m × $base^? equals $base^$total. What is the missing exponent?',
                n.toDouble(),
                [
                  'Multiplying adds exponents, so $m plus the missing exponent equals $total.',
                  'Missing exponent = $total $minus $m = $n.',
                  'The missing exponent is ${_f(n)}.',
                ],
                'The exponents must add to the total.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          default:
            final exp = m + n - p;
            final ans = pow(base, exp).toDouble();
            final wrongExp = m * n - p;
            final wrong = pow(base, wrongExp).toDouble();
            return _ex(id, Strand.number, 'Exponent laws',
                'A student simplifies $base^$m × $base^$n ÷ $base^$p and gets ${_f(wrong)}. What is the correct value?',
                ans,
                [
                  'Multiplying adds exponents and dividing subtracts them: $m + $n $minus $p = $exp.',
                  'The student multiplied $m by $n instead of adding.',
                  '$base^$exp = ${_f(ans)}, so the correct value is ${_f(ans)}.',
                ],
                'Add for multiplying, subtract for dividing.',
                deltas: const [8, -8, 16, -16, 100, -100]);
        }
      }(),
  ];
}

// Exponential growth and decay: new shapes are a missing start
// form, a growth factor form, a percent remaining form, a story
// form, and a comparison form.
List<MathExercise> _gdMore() {
  const items = [(600.0, 5.0, 2, true), (1500.0, 8.0, 2, true), (2400.0, 10.0, 2, false), (350.0, 20.0, 2, true), (5000.0, 4.0, 3, true), (720.0, 25.0, 2, false), (1100.0, 6.0, 3, true), (2600.0, 12.0, 2, false), (480.0, 15.0, 3, true), (3300.0, 7.0, 2, true), (890.0, 30.0, 2, false), (1750.0, 9.0, 3, true), (4200.0, 5.0, 2, false), (950.0, 18.0, 2, true)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (start, pct, years, grows) = items[i];
        final factor = grows ? 1 + pct / 100 : 1 - pct / 100;
        final end = start * pow(factor, years);
        final id = 'x11gd${i + 1}';
        switch (i % 5) {
          case 0:
            return _ex(id, Strand.number, 'Exponential growth and decay',
                'An amount ${grows ? 'grows' : 'shrinks'} by ${_f(pct)} percent each year and reaches ${_f(end)} after $years years. What did it start at, to two decimal places?',
                start,
                [
                  'Each year multiplies by ${_f(factor)}, so $years years multiply by ${_f(pow(factor, years))}.',
                  'Start = ${_f(end)} ÷ ${_f(pow(factor, years))}.',
                  'It started at ${_f(start)}.',
                ],
                'Divide the final amount by the total growth.',
                deltas: const [10, -10, 50, -50, 100, -100]);
          case 1:
            return _ex(id, Strand.number, 'Exponential growth and decay',
                'A quantity ${grows ? 'grows' : 'shrinks'} by ${_f(pct)} percent each year. By what factor is it multiplied each year?',
                factor,
                [
                  '${grows ? 'Growth adds' : 'Decay subtracts'} ${_f(pct)} percent ${grows ? 'to' : 'from'} 100 percent, giving ${_f(factor * 100)} percent.',
                  'As a decimal multiplier that is ${_f(factor)}.',
                  'The yearly factor is ${_f(factor)}.',
                ],
                'Turn the percent change into a decimal multiplier.',
                deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2]);
          case 2:
            final remain = grows ? 100 + pct : 100 - pct;
            final signWord = grows ? '+' : minus;
            return _ex(id, Strand.number, 'Exponential growth and decay',
                'A substance ${grows ? 'increases' : 'decreases'} by ${_f(pct)} percent in one year. What percent of the original amount is present after that one year?',
                remain,
                [
                  'Start from 100 percent and ${grows ? 'add' : 'subtract'} ${_f(pct)} percent.',
                  '100 $signWord ${_f(pct)} = ${_f(remain)}.',
                  'The percent present is ${_f(remain)}.',
                ],
                'One year of change moves 100 percent by the rate.',
                deltas: const [5, -5, 10, -10, 20, -20]);
          case 3:
            return _ex(id, Strand.number, 'Exponential growth and decay',
                'A car worth \$${_f(start)} ${grows ? 'gains' : 'loses'} ${_f(pct)} percent of its value each year. What is it worth after $years years, to two decimal places, in dollars?',
                end,
                [
                  'Each year multiplies the value by ${_f(factor)}.',
                  'Value = ${_f(start)} × ${_f(factor)}^$years.',
                  'It is worth \$${_f(end)}.',
                ],
                'Build the yearly multiplier first.',
                deltas: const [10, -10, 50, -50, 100, -100]);
          default:
            final end2 = start * pow(grows ? factor + 0.02 : factor - 0.02, years);
            final diff = (end2 - end).abs();
            final biggerEnd = max(end, end2);
            return _ex(id, Strand.number, 'Exponential growth and decay',
                'Two amounts both start at ${_f(start)}. One changes by ${_f(pct)} percent per year and the other by ${_f(grows ? pct + 2 : pct - 2)} percent per year, both ${grows ? 'growing' : 'shrinking'} for $years years. What is the larger amount after $years years, to two decimal places?',
                biggerEnd,
                [
                  'First amount: ${_f(start)} × ${_f(factor)}^$years = ${_f(end)}.',
                  'Second amount: ${_f(end2)}.',
                  'Comparing the two, and noting the gap is ${_f(diff)}, the larger amount is ${_f(biggerEnd)}.',
                ],
                'Compute both amounts, then take the larger.',
                deltas: const [10, -10, 50, -50, 100, -100]);
        }
      }(),
  ];
}

// Geometric sequences: new shapes are a find the ratio form, a
// missing first term form, a story form, an error spotting
// form, and a comparison form.
List<MathExercise> _geoMore() {
  const items = [(3, 2, 5), (4, 3, 4), (6, 2, 6), (5, 4, 3), (2, 5, 4), (8, 3, 5), (7, 2, 4), (9, 3, 3), (12, 2, 5), (3, 4, 4), (10, 3, 4), (5, 2, 7), (6, 4, 3), (4, 2, 6)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (a, r, n) = items[i];
        final nth = a * pow(r, n - 1);
        final id = 'x11geo${i + 1}';
        switch (i % 5) {
          case 0:
            final second = a * r;
            return _ex(id, Strand.number, 'Geometric sequences and series',
                'A geometric sequence has first term ${_si(a)} and second term ${_si(second)}. What is the common ratio?',
                r.toDouble(),
                [
                  'The ratio is the second term divided by the first term.',
                  'Ratio = ${_si(second)} ÷ ${_si(a)} = ${_si(r)}.',
                  'The common ratio is ${_f(r)}.',
                ],
                'Divide a term by the term before it.',
                deltas: const [1, -1, 2, -2, 3, -3]);
          case 1:
            return _ex(id, Strand.number, 'Geometric sequences and series',
                'A geometric sequence has common ratio ${_si(r)} and its ${ordinal(n)} term is ${_f(nth)}. What is the first term?',
                a.toDouble(),
                [
                  'The ${ordinal(n)} term is a × ${_si(r)}^${n - 1} = a × ${_f(pow(r, n - 1))}.',
                  'So a = ${_f(nth)} ÷ ${_f(pow(r, n - 1))}.',
                  'The first term is ${_f(a)}.',
                ],
                'Run the term formula backwards.',
                deltas: const [5, -5, 10, -10, 25, -25]);
          case 2:
            final sum = a * (pow(r, n) - 1) / (r - 1);
            return _ex(id, Strand.number, 'Geometric sequences and series',
                'A runner follows a geometric training pattern starting at ${_si(a)} kilometres in week one and multiplying the distance by ${_si(r)} each week. Using the series formula, what is the sum of the first $n terms of the sequence starting at ${_si(a)} with ratio ${_si(r)}?',
                sum.toDouble(),
                [
                  'The sum formula gives a(r^n $minus 1) ÷ (r $minus 1).',
                  'Sum = ${_si(a)} × (${_f(pow(r, n))} $minus 1) ÷ ${_si(r - 1)}.',
                  'The sum of the first $n terms is ${_f(sum)}.',
                ],
                'Use the geometric series formula as stated.',
                deltas: const [10, -10, 25, -25, 50, -50]);
          case 3:
            final wrong = a * pow(r, n);
            return _ex(id, Strand.number, 'Geometric sequences and series',
                'A student finds the ${ordinal(n)} term of a geometric sequence starting at ${_si(a)} with ratio ${_si(r)} and writes ${_f(wrong)}. What is the correct ${ordinal(n)} term?',
                nth.toDouble(),
                [
                  'The ${ordinal(n)} term uses the power ${n - 1}, not $n, because the first term needs no multiplication.',
                  'Term = ${_si(a)} × ${_si(r)}^${n - 1} = ${_f(nth)}.',
                  'The correct ${ordinal(n)} term is ${_f(nth)}.',
                ],
                'The exponent is one less than the term number.',
                deltas: const [10, -10, 25, -25, 50, -50]);
          default:
            final nth2 = (a + 3) * pow(r, n - 1);
            final bigger = max(nth.toDouble(), nth2.toDouble());
            return _ex(id, Strand.number, 'Geometric sequences and series',
                'Sequence P starts at ${_si(a)} with ratio ${_si(r)}, and sequence Q starts at ${_si(a + 3)} with the same ratio. What is the larger of their ${ordinal(n)} terms?',
                bigger,
                [
                  'P has ${ordinal(n)} term ${_si(a)} × ${_si(r)}^${n - 1} = ${_f(nth)}.',
                  'Q has ${ordinal(n)} term ${_f(nth2)}.',
                  'The larger ${ordinal(n)} term is ${_f(bigger)}.',
                ],
                'Compute both terms, then compare.',
                deltas: const [10, -10, 25, -25, 50, -50]);
        }
      }(),
  ];
}

// Periodic behaviour: new shapes are an amplitude question, a
// maximum value question, a minimum value question, a cycles
// in a time span story form, and an error spotting form.
List<MathExercise> _perMore() {
  const items = [(3, 2, 24), (5, 1, 30), (2, 4, 12), (6, 3, 36), (4, 5, 20), (7, 2, 28), (3, 6, 18), (8, 1, 40), (5, 4, 25), (2, 7, 14), (6, 2, 42), (4, 3, 16), (9, 5, 45), (3, 8, 21)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (amp, mid, span) = items[i];
        final id = 'x11per${i + 1}';
        switch (i % 5) {
          case 0:
            return _ex(id, Strand.spatial, 'Periodic behaviour',
                'What is the amplitude of y = ${amp}sin(x) ${_term(mid)}, with x in degrees?',
                amp.toDouble(),
                [
                  'The amplitude is the size of the number multiplying the sine, ignoring any shift up or down.',
                  'That number is $amp.',
                  'The amplitude is ${_f(amp)}.',
                ],
                'Amplitude comes from the multiplier out front.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          case 1:
            final mx = amp + mid;
            return _ex(id, Strand.spatial, 'Periodic behaviour',
                'What is the maximum value of y = ${amp}sin(x) ${_term(mid)}, with x in degrees?',
                mx.toDouble(),
                [
                  'Sine reaches at most 1, so the top of the wave is $amp × 1 ${_term(mid)}.',
                  'Maximum = $amp ${_term(mid)} = ${_si(mx)}.',
                  'The maximum value is ${_f(mx)}.',
                ],
                'Add the amplitude to the middle value.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          case 2:
            final mn = mid - amp;
            return _ex(id, Strand.spatial, 'Periodic behaviour',
                'What is the minimum value of y = ${amp}cos(x) ${_term(mid)}, with x in degrees?',
                mn.toDouble(),
                [
                  'Cosine reaches as low as $minus 1, so the bottom of the wave is ${_term(mid)} shifted down by $amp.',
                  'Minimum = ${_si(mid)} $minus $amp = ${_si(mn)}.',
                  'The minimum value is ${_f(mn)}.',
                ],
                'Subtract the amplitude from the middle value.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          case 3:
            final cycles = span ~/ amp;
            return _ex(id, Strand.spatial, 'Periodic behaviour',
                'A Ferris wheel completes one full turn every $amp minutes. How many complete cycles does it make in $span minutes?',
                cycles.toDouble(),
                [
                  'Cycles = total time divided by the time for one cycle.',
                  'Cycles = $span ÷ $amp = $cycles.',
                  'It makes ${_f(cycles)} complete cycles.',
                ],
                'Divide the span by the period.',
                deltas: const [1, -1, 2, -2, 5, -5]);
          default:
            final b = amp + 1;
            final wrong = 360 * b;
            final period = 360 ~/ b;
            return _ex(id, Strand.spatial, 'Periodic behaviour',
                'A student says the period of y = sin(${b}x), with x in degrees, is $wrong degrees. What is the correct period, in degrees?',
                period.toDouble(),
                [
                  'The period is 360 divided by the number multiplying x, not multiplied by it.',
                  'Period = 360 ÷ $b = $period.',
                  'The correct period is ${_f(period)} degrees.',
                ],
                'A bigger multiplier squeezes the cycles shorter.',
                deltas: const [10, -10, 30, -30, 60, -60]);
        }
      }(),
  ];
}

// Sine and cosine laws: new shapes are a cosine law side form,
// a sine law angle form, a story form, and an error spotting
// form.
List<MathExercise> _sclMore() {
  const items = [(8.0, 6.0, 60.0), (10.0, 7.0, 45.0), (12.0, 9.0, 70.0), (7.0, 5.0, 80.0), (15.0, 11.0, 50.0), (9.0, 8.0, 65.0), (11.0, 6.0, 55.0), (13.0, 10.0, 75.0), (6.0, 4.0, 40.0), (14.0, 9.0, 85.0), (16.0, 12.0, 48.0), (8.5, 6.5, 58.0), (10.5, 7.5, 68.0), (12.5, 9.5, 52.0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (s1, s2, ang) = items[i];
        final id = 'x11scl${i + 1}';
        switch (i % 4) {
          case 0:
            final c = sqrt(s1 * s1 + s2 * s2 - 2 * s1 * s2 * cos(_rad(ang)));
            return _ex(id, Strand.spatial, 'Sine and cosine laws',
                'In a triangle, sides of ${_f(s1)} and ${_f(s2)} meet at an angle of ${_f(ang)} degrees. Find the side opposite that angle, to two decimal places.',
                c,
                [
                  'By the cosine law, c² = a² + b² $minus 2ab cos C.',
                  'c² = ${_f(s1 * s1)} + ${_f(s2 * s2)} $minus ${_f(2 * s1 * s2)} × ${_f4(cos(_rad(ang)))} = ${_f(c * c)}.',
                  'Taking the square root, the side is ${_f(c)}.',
                ],
                'Two sides with the angle between them call for the cosine law.',
                deltas: const [1, -1, 0.5, -0.5, 2, -2]);
          case 1:
            final sideB = s2;
            final angB = asin(sideB * sin(_rad(ang)) / s1) * 180 / pi;
            return _ex(id, Strand.spatial, 'Sine and cosine laws',
                'In a triangle, side a = ${_f(s1)} is opposite a ${_f(ang)} degree angle, and side b = ${_f(sideB)}. Find angle B, to two decimal places, in degrees.',
                angB,
                [
                  'By the sine law, sin B = b × sin A ÷ a.',
                  'sin B = ${_f(sideB)} × ${_f4(sin(_rad(ang)))} ÷ ${_f(s1)} = ${_f4(sideB * sin(_rad(ang)) / s1)}.',
                  'Angle B is ${_f(angB)} degrees.',
                ],
                'Use the sine law, then undo the sine.',
                deltas: const [1, -1, 0.5, -0.5, 2, -2]);
          case 2:
            final b = s1 * sin(_rad(ang + 15)) / sin(_rad(ang));
            return _ex(id, Strand.spatial, 'Sine and cosine laws',
                'Two survey markers sit ${_f(s1)} metres apart along a baseline. From one end, the angle to a distant tower is ${_f(ang)} degrees, and from the other end it is ${_f(ang + 15)} degrees. Using the sine law with side a = ${_f(s1)} opposite the ${_f(ang)} degree angle, find side b opposite the ${_f(ang + 15)} degree angle, to two decimal places, in metres.',
                b,
                [
                  'By the sine law, b = a × sin B ÷ sin A.',
                  'b = ${_f(s1)} × ${_f4(sin(_rad(ang + 15)))} ÷ ${_f4(sin(_rad(ang)))}.',
                  'Side b is ${_f(b)} metres.',
                ],
                'Pair each side with its opposite angle.',
                deltas: const [1, -1, 0.5, -0.5, 2, -2]);
          default:
            final c = sqrt(s1 * s1 + s2 * s2 - 2 * s1 * s2 * cos(_rad(ang)));
            final wrong = s1 + s2;
            return _ex(id, Strand.spatial, 'Sine and cosine laws',
                'A student claims the side opposite a ${_f(ang)} degree angle between sides ${_f(s1)} and ${_f(s2)} is ${_f(wrong)}. Using the cosine law, what is the side actually, to two decimal places?',
                c,
                [
                  'Adding the two sides ignores the angle; the cosine law uses c² = a² + b² $minus 2ab cos C.',
                  'c² = ${_f(s1 * s1 + s2 * s2 - 2 * s1 * s2 * cos(_rad(ang)))}, so c is its square root.',
                  'The side is actually ${_f(c)}.',
                ],
                'The angle between the sides must enter the calculation.',
                deltas: const [1, -1, 0.5, -0.5, 2, -2]);
        }
      }(),
  ];
}

// Trig ratios for obtuse angles: new shapes are a tangent form,
// a reference angle form, a triangle story form, an error
// spotting form, and a comparison form.
List<MathExercise> _tbMore() {
  const items = [(120.0, 150.0), (135.0, 120.0), (100.0, 160.0), (150.0, 110.0), (110.0, 140.0), (160.0, 130.0), (125.0, 155.0), (145.0, 115.0), (105.0, 165.0), (155.0, 125.0), (115.0, 145.0), (165.0, 105.0), (130.0, 170.0), (140.0, 100.0)];
  return [
    for (var i = 0; i < items.length; i++)
      () {
        final (ang, ang2) = items[i];
        final ref = 180 - ang;
        final id = 'x11tb${i + 1}';
        switch (i % 5) {
          case 0:
            final ans = tan(_rad(ang));
            return _ex(id, Strand.spatial, 'Trig ratios for obtuse angles',
                'What is tan ${_f(ang)} degrees, to two decimal places?',
                ans,
                [
                  'The reference angle is 180 $minus ${_f(ang)} = ${_f(ref)} degrees.',
                  'Tangent is negative in the second quadrant, and tan ${_f(ref)}° = ${_f4(tan(_rad(ref)))}.',
                  'tan ${_f(ang)}° = ${_f(ans)}.',
                ],
                'Reference angle first, then the quadrant sign.',
                deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2]);
          case 1:
            return _ex(id, Strand.spatial, 'Trig ratios for obtuse angles',
                'What is the reference angle for an angle of ${_f(ang)} degrees, in degrees?',
                ref,
                [
                  'For an obtuse angle, the reference angle is 180 minus the angle.',
                  '180 $minus ${_f(ang)} = ${_f(ref)}.',
                  'The reference angle is ${_f(ref)} degrees.',
                ],
                'Subtract the angle from 180.',
                deltas: const [5, -5, 10, -10, 15, -15]);
          case 2:
            final ans = cos(_rad(ang));
            return _ex(id, Strand.spatial, 'Trig ratios for obtuse angles',
                'In a triangular garden plot, one corner angle measures ${_f(ang)} degrees. What is the cosine of that corner angle, to two decimal places?',
                ans,
                [
                  'The reference angle is 180 $minus ${_f(ang)} = ${_f(ref)} degrees.',
                  'Cosine is negative for obtuse angles, and cos ${_f(ref)}° = ${_f4(cos(_rad(ref)))}.',
                  'The cosine of the corner angle is ${_f(ans)}.',
                ],
                'Obtuse angles have negative cosines.',
                deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2]);
          case 3:
            final raw = cos(_rad(ang));
            final wrong = cos(_rad(ref));
            return _ex(id, Strand.spatial, 'Trig ratios for obtuse angles',
                'A student writes cos ${_f(ang)} degrees = ${_f(wrong)}. What is the correct value of cos ${_f(ang)} degrees, to two decimal places?',
                raw,
                [
                  'The student found the cosine of the reference angle ${_f(ref)} degrees but dropped the sign.',
                  'Cosine is negative in the second quadrant.',
                  'cos ${_f(ang)}° = ${_f(raw)}.',
                ],
                'Check the sign for the quadrant.',
                deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2]);
          default:
            final s1 = sin(_rad(ang));
            final s2 = sin(_rad(ang2));
            final bigger = max(s1, s2);
            return _ex(id, Strand.spatial, 'Trig ratios for obtuse angles',
                'Which sine value is larger: sin ${_f(ang)} degrees or sin ${_f(ang2)} degrees? Give the larger value, to two decimal places.',
                bigger,
                [
                  'sin ${_f(ang)}° = ${_f(s1)} using reference angle ${_f(ref)} degrees.',
                  'sin ${_f(ang2)}° = ${_f(s2)} using reference angle ${_f(180 - ang2)} degrees.',
                  'The larger sine value is ${_f(bigger)}.',
                ],
                'Sine stays positive for obtuse angles; compare the reference sines.',
                deltas: const [0.1, -0.1, 0.05, -0.05, 0.2, -0.2]);
        }
      }(),
  ];
}
