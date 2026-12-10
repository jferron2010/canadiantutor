// Grade 8 extra drills: deepens every grade 8 topic pool to at
// least 22 distinct questions with at least 4 distinct shapes.
// Answers and steps are computed from the operands in code.
// All user facing text avoids dashes; negatives come from
// fmtNum or the minus const.

import '../models.dart';
import 'builders.dart';

String _n(num v) => fmtNum(v.toDouble());

int _ipow(int base, int exp) {
  var result = 1;
  for (var i = 0; i < exp; i++) {
    result *= base;
  }
  return result;
}

MathExercise _num(
  String id,
  Strand strand,
  String topic,
  String question,
  double value,
  List<String> steps,
  String hint, {
  List<double> deltas = const [1, -1, 2, -2, 5],
}) {
  return drill(
    id: id,
    grade: GradeLevel.eight,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: value,
    options: numOptions(value, deltas, id),
    steps: steps,
    hint: hint,
  );
}

MathExercise _money(
  String id,
  Strand strand,
  String topic,
  String question,
  double value,
  List<String> steps,
  String hint, {
  List<double> deltas = const [1, -1, 5, -5, 10],
}) {
  return drill(
    id: id,
    grade: GradeLevel.eight,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: value,
    answerText: '\$${_n(value)}',
    options: numOptions(value, deltas, id).map((o) => '\$$o').toList(),
    steps: steps,
    hint: hint,
  );
}

MathExercise _pct(
  String id,
  Strand strand,
  String topic,
  String question,
  double value,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.eight,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: value,
    answerText: '${_n(value)}%',
    options: numOptions(value, [
      5,
      -5,
      10,
      -10,
      1,
    ], id).map((o) => '$o%').toList(),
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
    grade: GradeLevel.eight,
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

List<MathExercise> get grade8MoreDrills => [
  ..._codingMore(),
  ..._tableMore(),
  ..._slopeMore(),
  ..._equationsMore(),
  ..._inequalitiesMore(),
  ..._circleGraphsMore(),
  ..._meanMedianModeMore(),
  ..._probMore(),
  ..._scatterMore(),
  ..._simpleInterestMore(),
  ..._unitTaxMore(),
  ..._exponentsMore(),
  ..._fracOpsMore(),
  ..._percentMore(),
  ..._ratesMore(),
  ..._scientificMore(),
  ..._angleMore(),
  ..._circleAreaMore(),
  ..._pythagMore(),
  ..._cylPrismMore(),
  ..._transformMore(),
];

List<MathExercise> _codingMore() {
  final out = <MathExercise>[];
  const topic = 'Coding and patterns';
  const sub = [(50, 4, 6), (40, 3, 7), (90, 5, 8), (36, 2, 9)];
  for (var i = 0; i < sub.length; i++) {
    final start = sub[i].$1, drop = sub[i].$2, loops = sub[i].$3;
    final answer = start - drop * loops;
    out.add(
      _num(
        'x8cod${i + 1}',
        Strand.algebra,
        topic,
        'A program starts a counter at $start. Each loop subtracts $drop. What is the counter after $loops loops?',
        answer.toDouble(),
        [
          'The loops subtract $drop × $loops = ${drop * loops} in total.',
          'Take that away from the start: $start $minus ${drop * loops} = $answer.',
          'The counter is $answer.',
        ],
        'Multiply the amount per loop by the number of loops, then subtract.',
      ),
    );
  }
  const invStart = [(4, 5, 37), (3, 6, 29), (5, 4, 48)];
  for (var i = 0; i < invStart.length; i++) {
    final add = invStart[i].$1, loops = invStart[i].$2, end = invStart[i].$3;
    final start = end - add * loops;
    out.add(
      _num(
        'x8cod${sub.length + i + 1}',
        Strand.algebra,
        topic,
        'A program adds $add to a counter on each loop. After $loops loops the counter shows $end. What did the counter start at?',
        start.toDouble(),
        [
          'The loops added $add × $loops = ${add * loops} in total.',
          'Work backwards from the end: $end $minus ${add * loops} = $start.',
          'The counter started at $start.',
        ],
        'Find the total added, then subtract it from the final value.',
      ),
    );
  }
  const loopsNeeded = [(10, 5, 40), (3, 4, 27), (8, 6, 50)];
  for (var i = 0; i < loopsNeeded.length; i++) {
    final start = loopsNeeded[i].$1,
        add = loopsNeeded[i].$2,
        end = loopsNeeded[i].$3;
    final loops = (end - start) ~/ add;
    out.add(
      _num(
        'x8cod${sub.length + invStart.length + i + 1}',
        Strand.algebra,
        topic,
        'A program starts a counter at $start and adds $add on each loop. How many loops does it take for the counter to reach $end?',
        loops.toDouble(),
        [
          'The counter must grow by $end $minus $start = ${end - start}.',
          'Divide by the amount per loop: ${end - start} ÷ $add = $loops.',
          'It takes $loops loops.',
        ],
        'Find how much the counter must grow, then divide by the amount per loop.',
      ),
    );
  }
  const downTerms = [(30, 4, 8), (25, 3, 10)];
  for (var i = 0; i < downTerms.length; i++) {
    final first = downTerms[i].$1,
        drop = downTerms[i].$2,
        termNo = downTerms[i].$3;
    final answer = first - drop * (termNo - 1);
    out.add(
      _num(
        'x8cod${sub.length + invStart.length + loopsNeeded.length + i + 1}',
        Strand.algebra,
        topic,
        'A number pattern starts at $first and subtracts $drop each term. What is the ${ordinal(termNo)} term?',
        answer.toDouble(),
        [
          'From the 1st term to the ${ordinal(termNo)} term there are ${termNo - 1} jumps of $drop: ${termNo - 1} × $drop = ${drop * (termNo - 1)}.',
          'Subtract that from the first term: $first $minus ${drop * (termNo - 1)} = ${_n(answer)}.',
          'The ${ordinal(termNo)} term is ${_n(answer)}.',
        ],
        'Count the jumps between the first term and the term you want.',
      ),
    );
  }
  return out;
}

List<MathExercise> _tableMore() {
  final out = <MathExercise>[];
  const topic = 'Equation from a table';
  const growth = [(4, 6), (3, 9), (5, 2), (2, 13)];
  for (var i = 0; i < growth.length; i++) {
    final m = growth[i].$1, b = growth[i].$2;
    final ys = [for (var x = 0; x <= 3; x++) m * x + b];
    out.add(
      _num(
        'x8tab${i + 1}',
        Strand.algebra,
        topic,
        'A table shows x: 0, 1, 2, 3 and y: ${ys.join(', ')}. The pattern is linear. By how much does y grow each time x grows by 1?',
        m.toDouble(),
        [
          'Compare neighbouring y values: ${ys[1]} $minus ${ys[0]} = $m and ${ys[2]} $minus ${ys[1]} = $m.',
          'y grows by $m each step.',
        ],
        'Subtract one y value from the next.',
      ),
    );
  }
  const starts = [(7, 4), (3, 15), (6, 8)];
  for (var i = 0; i < starts.length; i++) {
    final m = starts[i].$1, b = starts[i].$2;
    final ys = [for (var x = 0; x <= 3; x++) m * x + b];
    out.add(
      _num(
        'x8tab${growth.length + i + 1}',
        Strand.algebra,
        topic,
        'A table shows x: 0, 1, 2, 3 and y: ${ys.join(', ')}. The pattern is linear. What is the value of y when x = 0?',
        b.toDouble(),
        [
          'Read the table where x is 0.',
          'At x = 0 the table gives y = $b.',
          'The value is $b.',
        ],
        'The starting value sits in the table beside x = 0.',
      ),
    );
  }
  const inverse = [(3, 4, 9), (2, 5, 12), (4, 3, 8), (5, 6, 7)];
  for (var i = 0; i < inverse.length; i++) {
    final m = inverse[i].$1, b = inverse[i].$2, askX = inverse[i].$3;
    final ys = [for (var x = 0; x <= 3; x++) m * x + b];
    final target = m * askX + b;
    out.add(
      _num(
        'x8tab${growth.length + starts.length + i + 1}',
        Strand.algebra,
        topic,
        'A table shows x: 0, 1, 2, 3 and y: ${ys.join(', ')}. The pattern is linear. What value of x gives y = $target?',
        askX.toDouble(),
        [
          'Each step adds $m and the start is $b, so the equation is y = ${m}x + $b.',
          'Set y = $target: $target $minus $b = ${target - b}, and ${target - b} ÷ $m = $askX.',
          'x = $askX.',
        ],
        'Build the equation first, then work backwards from the y value.',
      ),
    );
  }
  const missing = [(3, 7), (4, 5), (2, 11)];
  for (var i = 0; i < missing.length; i++) {
    final m = missing[i].$1, b = missing[i].$2;
    final y0 = b, y1 = m + b, y2 = 2 * m + b, y3 = 3 * m + b;
    out.add(
      _num(
        'x8tab${growth.length + starts.length + inverse.length + i + 1}',
        Strand.algebra,
        topic,
        'A linear table shows x: 0, 1, 2, 3 and y: $y0, $y1, a missing value, $y3. What is the missing y value at x = 2?',
        y2.toDouble(),
        [
          'y grows by ${y1 - y0} each step, since $y1 $minus $y0 = ${y1 - y0}.',
          'Add that growth to the value at x = 1: $y1 + ${y1 - y0} = $y2.',
          'The missing value is $y2.',
        ],
        'Find the growth per step, then add it on once more.',
      ),
    );
  }
  return out;
}

List<MathExercise> _slopeMore() {
  final out = <MathExercise>[];
  const topic = 'Slope from two points';
  const rises = [(3, 4), (2, 7), (4, 5), (5, 3)];
  for (var i = 0; i < rises.length; i++) {
    final s = rises[i].$1, run = rises[i].$2;
    final rise = s * run;
    out.add(
      _num(
        'x8slp${i + 1}',
        Strand.algebra,
        topic,
        'The slope of a line is $s. As x increases by $run, by how much does y increase?',
        rise.toDouble(),
        [
          'Slope is rise over run, so rise is slope times run.',
          '$s × $run = $rise.',
          'y increases by $rise.',
        ],
        'Multiply the slope by the change in x.',
      ),
    );
  }
  const runs = [(12, 3), (18, 2), (20, 5)];
  for (var i = 0; i < runs.length; i++) {
    final rise = runs[i].$1, s = runs[i].$2;
    final run = rise ~/ s;
    out.add(
      _num(
        'x8slp${rises.length + i + 1}',
        Strand.algebra,
        topic,
        'A line has slope $s. As y increases by $rise, by how much does x increase?',
        run.toDouble(),
        [
          'Slope is rise over run, so run is rise divided by slope.',
          '$rise ÷ $s = $run.',
          'x increases by $run.',
        ],
        'Divide the change in y by the slope.',
      ),
    );
  }
  const missY = [(1, 2, 5, 3), (2, 4, 6, 2), (0, 3, 4, 4)];
  for (var i = 0; i < missY.length; i++) {
    final x1 = missY[i].$1, y1 = missY[i].$2, x2 = missY[i].$3, s = missY[i].$4;
    final y2 = y1 + s * (x2 - x1);
    out.add(
      _num(
        'x8slp${rises.length + runs.length + i + 1}',
        Strand.algebra,
        topic,
        'A line with slope $s passes through (${_n(x1)}, ${_n(y1)}) and (${_n(x2)}, y). What is the value of y?',
        y2.toDouble(),
        [
          'The change in x is ${_n(x2)} $minus ${_n(x1)} = ${_n(x2 - x1)}.',
          'The change in y is slope times that: $s × ${_n(x2 - x1)} = ${_n(s * (x2 - x1))}.',
          'Add it to the starting y: ${_n(y1)} + ${_n(s * (x2 - x1))} = ${_n(y2)}, so y = ${_n(y2)}.',
        ],
        'Use the slope to find the change in y, then add it on.',
      ),
    );
  }
  const steep = [(1, 1, 4, 7, 0, 2, 3, 5), (0, 0, 2, 8, 1, 3, 5, 9)];
  for (var i = 0; i < steep.length; i++) {
    final a = steep[i];
    final s1 = (a.$4 - a.$2) / (a.$3 - a.$1);
    final s2 = (a.$8 - a.$6) / (a.$7 - a.$5);
    final best = s1 > s2 ? s1 : s2;
    out.add(
      _num(
        'x8slp${rises.length + runs.length + missY.length + i + 1}',
        Strand.algebra,
        topic,
        'One line passes through (${_n(a.$1)}, ${_n(a.$2)}) and (${_n(a.$3)}, ${_n(a.$4)}). Another passes through (${_n(a.$5)}, ${_n(a.$6)}) and (${_n(a.$7)}, ${_n(a.$8)}). What is the slope of the steeper line?',
        best,
        [
          'First slope: (${_n(a.$4)} $minus ${_n(a.$2)}) ÷ (${_n(a.$3)} $minus ${_n(a.$1)}) = ${_n(s1)}.',
          'Second slope: (${_n(a.$8)} $minus ${_n(a.$6)}) ÷ (${_n(a.$7)} $minus ${_n(a.$5)}) = ${_n(s2)}.',
          'The larger slope is ${_n(best)}.',
        ],
        'Work out both slopes, then pick the larger one.',
      ),
    );
  }
  return out;
}

List<MathExercise> _equationsMore() {
  final out = <MathExercise>[];
  const topic = 'Solving multi step equations';
  const bracket = [(3, 2, 4), (2, 5, 6), (4, 1, 3), (5, 3, 2)];
  for (var i = 0; i < bracket.length; i++) {
    final a = bracket[i].$1, b = bracket[i].$2, x = bracket[i].$3;
    final c = a * (x + b);
    out.add(
      _num(
        'x8eq${i + 1}',
        Strand.algebra,
        topic,
        'Solve for x: $a(x + $b) = $c.',
        x.toDouble(),
        [
          'Divide both sides by $a: x + $b = ${c ~/ a}.',
          'Subtract $b from both sides: x = ${c ~/ a} $minus $b.',
          'x = ${_n(x)}.',
        ],
        'Undo the multiplying first this time, then undo the adding.',
      ),
    );
  }
  const overA = [(4, 3, 24), (3, 5, 15), (5, 2, 35), (6, 4, 30)];
  for (var i = 0; i < overA.length; i++) {
    final a = overA[i].$1, b = overA[i].$2, x = overA[i].$3;
    final c = x ~/ a + b;
    out.add(
      _num(
        'x8eq${bracket.length + i + 1}',
        Strand.algebra,
        topic,
        'Solve for x: x ÷ $a + $b = $c.',
        x.toDouble(),
        [
          'Subtract $b from both sides: x ÷ $a = ${c - b}.',
          'Multiply both sides by $a: x = ${c - b} × $a.',
          'x = ${_n(x)}.',
        ],
        'Undo the adding first, then undo the dividing.',
      ),
    );
  }
  const errorItems = [(3, 4, 5, 9), (2, 7, 8, 12)];
  for (var i = 0; i < errorItems.length; i++) {
    final a = errorItems[i].$1,
        b = errorItems[i].$2,
        x = errorItems[i].$3,
        wrong = errorItems[i].$4;
    final c = a * x + b;
    out.add(
      _num(
        'x8eq${bracket.length + overA.length + i + 1}',
        Strand.algebra,
        topic,
        'A student solved ${a}x + $b = $c and wrote x = $wrong. That answer is wrong. What should x be?',
        x.toDouble(),
        [
          'Subtract $b from both sides: ${a}x = ${c - b}.',
          'Divide both sides by $a: x = ${c - b} ÷ $a.',
          'x should be ${_n(x)}.',
        ],
        'Solve the equation yourself and compare with the student answer.',
      ),
    );
  }
  const coef = [(4, 3, 35), (6, 5, 47)];
  for (var i = 0; i < coef.length; i++) {
    final x = coef[i].$1, b = coef[i].$2, c = coef[i].$3;
    final a = (c - b) ~/ x;
    out.add(
      _num(
        'x8eq${bracket.length + overA.length + errorItems.length + i + 1}',
        Strand.algebra,
        topic,
        'In the equation kx + $b = $c, the solution is x = $x. What is the value of k?',
        a.toDouble(),
        [
          'Put x = $x in: ${x}k + $b = $c.',
          'Subtract $b: ${x}k = ${c - b}. Then divide by $x: k = ${c - b} ÷ $x.',
          'k = ${_n(a)}.',
        ],
        'Substitute the known solution, then solve for k.',
      ),
    );
  }
  return out;
}

List<MathExercise> _inequalitiesMore() {
  final out = <MathExercise>[];
  const topic = 'Solving simple inequalities';
  const boundsAsk = [
    (2, 3, '<', 6),
    (3, 2, '>', 5),
    (4, 1, '<', 9),
    (5, 4, '>', 3),
  ];
  for (var i = 0; i < boundsAsk.length; i++) {
    final a = boundsAsk[i].$1, b = boundsAsk[i].$2, op = boundsAsk[i].$3;
    final boundary = boundsAsk[i].$4;
    final c = a * boundary + b;
    final word = op == '<' ? 'less' : 'greater';
    out.add(
      _num(
        'x8inq${i + 1}',
        Strand.algebra,
        topic,
        'For the inequality ${a}x + $b $op ${_n(c)}, x must be $word than what number?',
        boundary.toDouble(),
        [
          'Solve the matching equation: ${a}x + $b = ${_n(c)} gives ${a}x = ${_n(c - b)}.',
          'Divide by $a: x = $boundary.',
          'x must be $word than ${_n(boundary)}.',
        ],
        'The endpoint comes from solving the matching equation.',
      ),
    );
  }
  const story = [(4, 5, '>', 29), (3, 2, '<', 26), (5, 10, '>', 55)];
  for (var i = 0; i < story.length; i++) {
    final a = story[i].$1, b = story[i].$2, op = story[i].$3, c = story[i].$4;
    final boundary = (c - b) ~/ a;
    final answer = op == '<' ? boundary - 1 : boundary + 1;
    final wording = op == '<' ? 'greatest' : 'smallest';
    final goalWord = op == '<' ? 'stays under' : 'gets past';
    out.add(
      _num(
        'x8inq${boundsAsk.length + i + 1}',
        Strand.algebra,
        topic,
        'Maya starts with \$$b and saves \$$a each week. Her total after w weeks is ${a}w + $b dollars, and she wants it to $goalWord \$$c, so ${a}w + $b $op $c. What is the $wording whole number of weeks that works?',
        answer.toDouble(),
        [
          'Solve the matching equation: ${a}w + $b = $c gives w = $boundary.',
          'w = $boundary itself does not work, because the statement is strict.',
          'The $wording whole number of weeks that works is ${_n(answer)}.',
        ],
        'Find the boundary number of weeks first, then step to the correct side.',
      ),
    );
  }
  const plain = [(7, '<', 20), (4, '>', 9), (11, '<', 35)];
  for (var i = 0; i < plain.length; i++) {
    final b = plain[i].$1, op = plain[i].$2, c = plain[i].$3;
    final boundary = c - b;
    final answer = op == '<' ? boundary - 1 : boundary + 1;
    final wording = op == '<' ? 'greatest' : 'smallest';
    out.add(
      _num(
        'x8inq${boundsAsk.length + story.length + i + 1}',
        Strand.algebra,
        topic,
        'What is the $wording whole number x that makes x + $b $op $c true?',
        answer.toDouble(),
        [
          'Solve the matching equation: x + $b = $c gives x = $boundary.',
          'x = $boundary itself does not work, because the statement is strict.',
          'The $wording whole number that works is ${_n(answer)}.',
        ],
        'The boundary number itself never works for a strict inequality.',
      ),
    );
  }
  return out;
}

List<MathExercise> _circleGraphsMore() {
  final out = <MathExercise>[];
  const topic = 'Circle graphs';
  const fromCount = [(200, 50), (400, 60), (150, 60), (240, 84)];
  for (var i = 0; i < fromCount.length; i++) {
    final total = fromCount[i].$1, count = fromCount[i].$2;
    final pct = count / total * 100;
    out.add(
      _pct(
        'x8cir${i + 1}',
        Strand.data,
        topic,
        'A circle graph is based on $total students. One sector holds $count students. What percent of the graph is that sector?',
        pct,
        [
          'Divide the sector count by the total: $count ÷ $total = ${_n(count / total)}.',
          'Multiply by 100: the sector is ${_n(pct)}% of the graph.',
        ],
        'Divide the part by the whole, then multiply by 100.',
      ),
    );
  }
  const angleFromCount = [(200, 50), (360, 90), (120, 40)];
  for (var i = 0; i < angleFromCount.length; i++) {
    final total = angleFromCount[i].$1, count = angleFromCount[i].$2;
    final angle = count / total * 360;
    out.add(
      _num(
        'x8cir${fromCount.length + i + 1}',
        Strand.data,
        topic,
        'A circle graph is based on $total people. One group has $count people. What is the angle of that group sector, in degrees?',
        angle,
        [
          'The group is the fraction $count/$total of the circle, which simplifies to ${fracStr(count, total)}.',
          'Multiply by 360 degrees: ${fracStr(count, total)} × 360 = ${_n(angle)}.',
          'The angle is ${_n(angle)} degrees.',
        ],
        'Find the fraction of the whole, then take that fraction of 360.',
        deltas: const [5, -5, 10, -10, 15],
      ),
    );
  }
  const rest = [(30, 45), (25, 35), (40, 22)];
  for (var i = 0; i < rest.length; i++) {
    final p1 = rest[i].$1, p2 = rest[i].$2;
    final answer = 100 - p1 - p2;
    out.add(
      _pct(
        'x8cir${fromCount.length + angleFromCount.length + i + 1}',
        Strand.data,
        topic,
        'A circle graph has three sectors. Two of them take $p1% and $p2% of the circle. What percent does the third sector take?',
        answer.toDouble(),
        [
          'The two given sectors add to $p1 + $p2 = ${p1 + p2}.',
          'Subtract from the whole circle: 100 $minus ${p1 + p2} = $answer.',
          'The third sector takes ${_n(answer)}%.',
        ],
        'All the sectors together make 100 percent.',
      ),
    );
  }
  return out;
}

List<MathExercise> _meanMedianModeMore() {
  final out = <MathExercise>[];
  const topic = 'Mean median and mode';
  const missingMean = [
    ([10, 14, 16, 20], 16),
    ([6, 9, 12, 13], 11),
    ([20, 25, 30, 35], 30),
    ([4, 8, 10, 18], 12),
    ([15, 15, 20, 30], 22),
  ];
  for (var i = 0; i < missingMean.length; i++) {
    final known = missingMean[i].$1;
    final mean = missingMean[i].$2;
    final sum = known.fold<int>(0, (s, v) => s + v);
    final total = mean * (known.length + 1);
    final answer = total - sum;
    out.add(
      _num(
        'x8mmm${i + 1}',
        Strand.data,
        topic,
        'Four values are ${known.join(', ')}. A fifth value is added and the mean of all five values is $mean. What is the fifth value?',
        answer.toDouble(),
        [
          'Five values with mean $mean must total 5 × $mean = $total.',
          'The four known values add to $sum.',
          'Subtract: $total $minus $sum = $answer. The fifth value is $answer.',
        ],
        'Use the mean to find the total first.',
      ),
    );
  }
  const addValue = [
    ([10, 20, 30, 40], 50),
    ([5, 15, 25, 35, 45], 55),
    ([8, 12, 16, 20, 24, 28], 36),
    ([3, 6, 9, 12], 30),
  ];
  for (var i = 0; i < addValue.length; i++) {
    final data = addValue[i].$1;
    final extra = addValue[i].$2;
    final sum = data.fold<int>(0, (s, v) => s + v) + extra;
    final count = data.length + 1;
    final answer = sum / count;
    out.add(
      _num(
        'x8mmm${missingMean.length + i + 1}',
        Strand.data,
        topic,
        'Data set: ${data.join(', ')}. The value $extra is added to the set. What is the mean of the new set? Round your answer to two decimal places.',
        answer,
        [
          'Add all the values including the new one: ${data.join(' + ')} + $extra = $sum.',
          'There are now $count values: $sum ÷ $count ${sum % count == 0 ? '=' : '≈'} ${_n(answer)}.',
          'The new mean is ${_n(answer)}.',
        ],
        'Add the new value into the total and count it as well.',
      ),
    );
  }
  const dropTop = [
    [4, 6, 9, 11, 20],
    [7, 10, 13, 18, 32],
    [5, 8, 14, 17, 26],
  ];
  for (var i = 0; i < dropTop.length; i++) {
    final data = dropTop[i];
    final restData = data.sublist(0, data.length - 1);
    final answer =
        (restData[restData.length ~/ 2 - 1] + restData[restData.length ~/ 2]) /
        2;
    out.add(
      _num(
        'x8mmm${missingMean.length + addValue.length + i + 1}',
        Strand.data,
        topic,
        'Data set: ${data.join(', ')}. The greatest value is removed. What is the median of the values that remain?',
        answer,
        [
          'Remove the greatest value, ${data.last}. The rest in order are ${restData.join(', ')}.',
          'The middle two are ${restData[restData.length ~/ 2 - 1]} and ${restData[restData.length ~/ 2]}, and their mean is ${_n(answer)}.',
          'The median is ${_n(answer)}.',
        ],
        'Remove the greatest value first, then find the middle of what is left.',
      ),
    );
  }
  return out;
}

List<MathExercise> _probMore() {
  final out = <MathExercise>[];
  const topic = 'Probability of independent and dependent events';
  const blueBags = [(3, 9), (2, 6), (4, 8)];
  for (var i = 0; i < blueBags.length; i++) {
    final blue = blueBags[i].$1, total = blueBags[i].$2;
    final rn = blue * blue, rd = total * total;
    final answer = fracStr(rn, rd);
    final id = 'x8prb${i + 1}';
    out.add(
      _txt(
        id,
        Strand.data,
        topic,
        'A bag has $total marbles and $blue are blue. You draw a marble, put it back, then draw again. What is the probability both draws are blue?',
        rn / rd,
        answer,
        [
          fracStr(blue, total),
          fracStr(rn + 1, rd),
          fracStr(blue * 2, total * 2 + 1),
        ],
        [
          'One draw: the probability of blue is ${fracStr(blue, total)}.',
          'The draws are independent, so multiply: ${fracStr(blue, total)} × ${fracStr(blue, total)} = $answer.',
          'The probability is $answer.',
        ],
        'Putting the marble back makes the draws independent. Multiply.',
      ),
    );
  }
  const redNoBack = [(5, 10), (4, 9), (6, 11)];
  for (var i = 0; i < redNoBack.length; i++) {
    final red = redNoBack[i].$1, total = redNoBack[i].$2;
    final rn = red * (red - 1), rd = total * (total - 1);
    final answer = fracStr(rn, rd);
    final id = 'x8prb${blueBags.length + i + 1}';
    out.add(
      _txt(
        id,
        Strand.data,
        topic,
        'A bag has $total marbles and $red are red. You draw a marble and keep it, then draw again. What is the probability both draws are red?',
        rn / rd,
        answer,
        [
          fracStr(red * red, total * total),
          fracStr(rn + 1, rd),
          fracStr(red, total),
        ],
        [
          'First draw: the probability of red is ${fracStr(red, total)}.',
          'One red marble is gone, so ${red - 1} red marbles remain out of ${total - 1}. The probability of red now is ${fracStr(red - 1, total - 1)}.',
          'Multiply: ${fracStr(red, total)} × ${fracStr(red - 1, total - 1)} = $answer. The probability is $answer.',
        ],
        'Keeping the marble changes both counts for the second draw.',
      ),
    );
  }
  const afterRemoval = [(4, 5, 12), (3, 6, 10)];
  for (var i = 0; i < afterRemoval.length; i++) {
    final red = afterRemoval[i].$1,
        blue = afterRemoval[i].$2,
        total = afterRemoval[i].$3;
    final answer = fracStr(blue, total - 1);
    final id = 'x8prb${blueBags.length + redNoBack.length + i + 1}';
    out.add(
      _txt(
        id,
        Strand.data,
        topic,
        'A bag has $total marbles: $red red and $blue blue, and the rest are green. One red marble is drawn and kept. What is the probability that a marble drawn now is blue?',
        blue / (total - 1),
        answer,
        [
          fracStr(blue, total),
          fracStr(blue + 1, total - 1),
          fracStr(red, total - 1),
        ],
        [
          'After the draw, ${total - 1} marbles remain and $blue of them are blue.',
          'The probability is ${fracStr(blue, total - 1)}, so the answer is $answer.',
        ],
        'Only the total changes when one marble is kept.',
      ),
    );
  }
  const diceSums = [(7, 6), (4, 3)];
  for (var i = 0; i < diceSums.length; i++) {
    final sumWanted = diceSums[i].$1, ways = diceSums[i].$2;
    final answer = fracStr(ways, 36);
    final id =
        'x8prb${blueBags.length + redNoBack.length + afterRemoval.length + i + 1}';
    out.add(
      _txt(
        id,
        Strand.data,
        topic,
        'You roll two standard dice. There are $ways ways to get a total of $sumWanted out of 36 equally likely outcomes. What is the probability of a total of $sumWanted?',
        ways / 36,
        answer,
        [fracStr(ways + 1, 36), fracStr(ways, 30), fracStr(1, sumWanted)],
        [
          'Probability is favourable outcomes over total outcomes.',
          'That is ${fracStr(ways, 36)} = $answer.',
          'The probability is $answer.',
        ],
        'Count the favourable outcomes and divide by 36.',
      ),
    );
  }
  return out;
}

List<MathExercise> _scatterMore() {
  final out = <MathExercise>[];
  const topic = 'Reading scatter plots';
  const sales = [
    (10, 20),
    (12, 26),
    (15, 32),
    (18, 38),
    (20, 45),
    (22, 49),
    (25, 58),
    (28, 64),
  ];
  final salesText = sales.map((p) => '(${p.$1}, ${p.$2})').join(', ');
  var n = 0;
  MathExercise makeSales(String q, double v, List<String> steps, String hint) {
    n++;
    return _num(
      'x8sct$n',
      Strand.data,
      topic,
      q,
      v,
      steps,
      hint,
      deltas: const [1, -1, 5, -5, 10],
    );
  }

  final warm = sales.where((p) => p.$1 >= 22).length;
  out.add(
    makeSales(
      'A scatter plot shows the temperature in degrees and lemonade sales for 8 days: $salesText. How many days had a temperature of 22 degrees or more?',
      warm.toDouble(),
      [
        'Look at the first number in each pair, the temperature.',
        'Count the pairs starting with 22, 25, or 28.',
        'That is $warm days.',
      ],
      'The first number in each pair is the temperature.',
    ),
  );
  final at20 = sales.firstWhere((p) => p.$1 == 20);
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. How many lemonades were sold on the day it was 20 degrees?',
      at20.$2.toDouble(),
      [
        'Find the pair that starts with 20: (${at20.$1}, ${at20.$2}).',
        'The sales that day were ${at20.$2}.',
      ],
      'Match the first number 20 to its pair.',
    ),
  );
  final saleVals = sales.map((p) => p.$2).toList()..sort();
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. What is the range of the lemonade sales?',
      (saleVals.last - saleVals.first).toDouble(),
      [
        'The highest sales are ${saleVals.last} and the lowest are ${saleVals.first}.',
        'Subtract: ${saleVals.last} $minus ${saleVals.first} = ${saleVals.last - saleVals.first}.',
        'The range is ${saleVals.last - saleVals.first}.',
      ],
      'Find the biggest and smallest second numbers.',
    ),
  );
  final totalSales = sales.fold<int>(0, (s, p) => s + p.$2);
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. What is the total number of lemonades sold over the 8 days?',
      totalSales.toDouble(),
      [
        'Add the second numbers: ${sales.map((p) => '${p.$2}').join(' + ')} = $totalSales.',
        'The total is $totalSales lemonades.',
      ],
      'Add up all the second numbers.',
    ),
  );
  final meanSales = totalSales / sales.length;
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. What is the mean number of lemonades sold per day?',
      meanSales,
      [
        'The total sales are $totalSales over ${sales.length} days.',
        'Divide: $totalSales ÷ ${sales.length} = ${_n(meanSales)}.',
        'The mean is ${_n(meanSales)} lemonades per day.',
      ],
      'Divide the total sales by the number of days.',
    ),
  );
  final bigDays = sales.where((p) => p.$2 >= 45).length;
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. On how many days were 45 or more lemonades sold?',
      bigDays.toDouble(),
      [
        'Count the pairs whose second number is 45 or more.',
        'Those pairs are ${sales.where((p) => p.$2 >= 45).map((p) => '(${p.$1}, ${p.$2})').join(', ')}.',
        'That is $bigDays days.',
      ],
      'The second number in each pair is the sales count.',
    ),
  );
  final diffDays =
      sales.firstWhere((p) => p.$1 == 28).$2 -
      sales.firstWhere((p) => p.$1 == 10).$2;
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. How many more lemonades were sold on the 28 degree day than on the 10 degree day?',
      diffDays.toDouble(),
      [
        'The 28 degree day sold ${sales.firstWhere((p) => p.$1 == 28).$2} and the 10 degree day sold ${sales.firstWhere((p) => p.$1 == 10).$2}.',
        'Subtract: ${sales.firstWhere((p) => p.$1 == 28).$2} $minus ${sales.firstWhere((p) => p.$1 == 10).$2} = $diffDays.',
        'The difference is $diffDays lemonades.',
      ],
      'Read both sales values, then subtract.',
    ),
  );
  final totalTemp = sales.fold<int>(0, (s, p) => s + p.$1);
  out.add(
    makeSales(
      'Using the same lemonade scatter plot data: $salesText. What is the total of the temperatures over the 8 days, in degrees?',
      totalTemp.toDouble(),
      [
        'Add the first numbers: ${sales.map((p) => '${p.$1}').join(' + ')} = $totalTemp.',
        'The total is $totalTemp degrees.',
      ],
      'Add up all the first numbers.',
    ),
  );
  const gym = [(1, 12), (2, 15), (3, 15), (4, 19), (5, 22), (6, 26)];
  final gymText = gym.map((p) => '(${p.$1}, ${p.$2})').join(', ');
  MathExercise makeGym(String q, double v, List<String> steps, String hint) {
    n++;
    return _num(
      'x8sct$n',
      Strand.data,
      topic,
      q,
      v,
      steps,
      hint,
      deltas: const [1, -1, 5, -5, 10],
    );
  }

  final gymOver = gym.where((p) => p.$2 >= 19).length;
  out.add(
    makeGym(
      'A scatter plot shows the week number and the push ups done by a student each week for 6 weeks: $gymText. In how many weeks did the student do 19 or more push ups?',
      gymOver.toDouble(),
      [
        'Count the pairs whose second number is 19 or more.',
        'That is $gymOver weeks.',
      ],
      'The second number in each pair is the push up count.',
    ),
  );
  final week4 = gym.firstWhere((p) => p.$1 == 4);
  out.add(
    makeGym(
      'Using the same push up scatter plot data: $gymText. How many push ups did the student do in week 4?',
      week4.$2.toDouble(),
      [
        'Find the pair that starts with 4: (${week4.$1}, ${week4.$2}).',
        'The student did ${week4.$2} push ups.',
      ],
      'Match the first number 4 to its pair.',
    ),
  );
  final gymTotal = gym.fold<int>(0, (s, p) => s + p.$2);
  out.add(
    makeGym(
      'Using the same push up scatter plot data: $gymText. What is the total number of push ups over the 6 weeks?',
      gymTotal.toDouble(),
      [
        'Add the second numbers: ${gym.map((p) => '${p.$2}').join(' + ')} = $gymTotal.',
        'The total is $gymTotal push ups.',
      ],
      'Add up all the second numbers.',
    ),
  );
  final gymMean = gymTotal / gym.length;
  out.add(
    makeGym(
      'Using the same push up scatter plot data: $gymText. What is the mean number of push ups per week? Round your answer to two decimal places.',
      gymMean,
      [
        'The total is $gymTotal over ${gym.length} weeks.',
        'Divide: $gymTotal ÷ ${gym.length} ≈ ${_n(gymMean)}.',
        'The mean is ${_n(gymMean)} push ups per week.',
      ],
      'Divide the total by the number of weeks.',
    ),
  );
  final gymDiff = gym.last.$2 - gym.first.$2;
  out.add(
    makeGym(
      'Using the same push up scatter plot data: $gymText. How many more push ups did the student do in week 6 than in week 1?',
      gymDiff.toDouble(),
      [
        'Week 6 shows ${gym.last.$2} push ups and week 1 shows ${gym.first.$2}.',
        'Subtract: ${gym.last.$2} $minus ${gym.first.$2} = $gymDiff.',
        'The difference is $gymDiff push ups.',
      ],
      'Read the first and last pairs, then subtract.',
    ),
  );
  final gymFifteen = gym.where((p) => p.$2 == 15).length;
  out.add(
    makeGym(
      'Using the same push up scatter plot data: $gymText. In how many weeks did the student do exactly 15 push ups?',
      gymFifteen.toDouble(),
      [
        'Count the pairs whose second number is exactly 15.',
        'That is $gymFifteen weeks.',
      ],
      'Look for pairs ending in 15.',
    ),
  );
  return out;
}

List<MathExercise> _simpleInterestMore() {
  final out = <MathExercise>[];
  const topic = 'Simple interest';
  const findP = [(120, 4, 3), (90, 3, 2), (200, 5, 4), (75, 5, 3)];
  for (var i = 0; i < findP.length; i++) {
    final interest = findP[i].$1, r = findP[i].$2, t = findP[i].$3;
    final p = interest * 100 / (r * t);
    out.add(
      _money(
        'x8int${i + 1}',
        Strand.financial,
        topic,
        'An investment earns \$$interest in simple interest at $r% per year over $t years. What was the principal, in dollars?',
        p,
        [
          'Simple interest is I = P × r × t, so P = I ÷ (r × t).',
          'P = $interest ÷ (${_n(r / 100)} × $t) = ${_n(p)}.',
          'The principal was \$${_n(p)}.',
        ],
        'Rearrange I = P × r × t to solve for P.',
      ),
    );
  }
  const findT = [(150, 1000, 5), (96, 800, 4), (180, 1500, 3)];
  for (var i = 0; i < findT.length; i++) {
    final interest = findT[i].$1, p = findT[i].$2, r = findT[i].$3;
    final t = interest * 100 / (p * r);
    out.add(
      _num(
        'x8int${findP.length + i + 1}',
        Strand.financial,
        topic,
        'You invest \$$p at $r% simple interest per year and earn \$$interest in interest. For how many years was the money invested?',
        t,
        [
          'Simple interest is I = P × r × t, so t = I ÷ (P × r).',
          't = $interest ÷ ($p × ${_n(r / 100)}) = ${_n(t)}.',
          'The money was invested for ${_n(t)} years.',
        ],
        'Rearrange I = P × r × t to solve for t.',
        deltas: const [1, -1, 2, -2, 5],
      ),
    );
  }
  const findR = [(60, 1000, 2), (45, 500, 3), (160, 2000, 4)];
  for (var i = 0; i < findR.length; i++) {
    final interest = findR[i].$1, p = findR[i].$2, t = findR[i].$3;
    final r = interest * 100 / (p * t);
    out.add(
      _pct(
        'x8int${findP.length + findT.length + i + 1}',
        Strand.financial,
        topic,
        'An investment of \$$p earns \$$interest in simple interest over $t years. What is the yearly interest rate?',
        r,
        [
          'Simple interest is I = P × r × t, so the rate as a decimal is I ÷ (P × t).',
          'That is $interest ÷ ($p × $t) = ${_n(r / 100)}, which is ${_n(r)}%.',
          'The rate is ${_n(r)}%.',
        ],
        'Rearrange I = P × r × t to solve for the rate.',
      ),
    );
  }
  const totals = [(600, 5, 2), (900, 4, 3)];
  for (var i = 0; i < totals.length; i++) {
    final p = totals[i].$1, r = totals[i].$2, t = totals[i].$3;
    final interest = p * r * t / 100;
    final total = p + interest;
    out.add(
      _money(
        'x8int${findP.length + findT.length + findR.length + i + 1}',
        Strand.financial,
        topic,
        'Liam invests \$$p at $r% simple interest per year for $t years. What is the value of his investment at the end, in dollars?',
        total,
        [
          'Interest: I = $p × ${_n(r / 100)} × $t = ${_n(interest)}.',
          'Add the interest to the principal: $p + ${_n(interest)} = ${_n(total)}.',
          'The investment is worth \$${_n(total)}.',
        ],
        'Work out the interest first, then add it to the principal.',
      ),
    );
  }
  return out;
}

List<MathExercise> _unitTaxMore() {
  final out = <MathExercise>[];
  const topic = 'Unit pricing and tax';
  const taxOnly = [40, 75, 110];
  for (var i = 0; i < taxOnly.length; i++) {
    final price = taxOnly[i];
    final tax = price * 13 / 100;
    out.add(
      _money(
        'x8utx${i + 1}',
        Strand.financial,
        topic,
        'A jacket is priced at \$$price before tax. HST in Ontario is 13%. How much tax is charged, in dollars?',
        tax,
        [
          'Tax is 13% of the price: 0.13 × $price = ${_n(tax)}.',
          'The tax is \$${_n(tax)}.',
        ],
        'Take 13 percent of the price. That amount alone is the tax.',
        deltas: const [0.5, -0.5, 1, -1, 2],
      ),
    );
  }
  const howMany = [(3, 24), (4, 36), (5, 45)];
  for (var i = 0; i < howMany.length; i++) {
    final unit = howMany[i].$1, money = howMany[i].$2;
    final count = money ~/ unit;
    out.add(
      _num(
        'x8utx${taxOnly.length + i + 1}',
        Strand.financial,
        topic,
        'One muffin costs \$$unit. How many muffins can you buy with \$$money?',
        count.toDouble(),
        [
          'Divide the money by the price of one muffin: $money ÷ $unit = $count.',
          'You can buy $count muffins.',
        ],
        'Divide the money you have by the unit price.',
      ),
    );
  }
  return out;
}

List<MathExercise> _exponentsMore() {
  final out = <MathExercise>[];
  const topic = 'Exponents and square roots';
  const powers = [(2, 5), (3, 4), (5, 3)];
  for (var i = 0; i < powers.length; i++) {
    final b = powers[i].$1, e = powers[i].$2;
    final value = _ipow(b, e);
    final chain = [for (var k = 0; k < e; k++) '$b'].join(' × ');
    out.add(
      _num(
        'x8exp${i + 1}',
        Strand.number,
        topic,
        'What is the value of $b to the power of $e?',
        value.toDouble(),
        [
          'The power tells how many copies of $b are multiplied: $chain.',
          '$chain = $value.',
          'The value is $value.',
        ],
        'Write the power out as repeated multiplication.',
        deltas: const [1, -1, 10, -10, 5],
      ),
    );
  }
  const inverseRoots = [121, 169, 289];
  for (var i = 0; i < inverseRoots.length; i++) {
    final v = inverseRoots[i];
    var r = 1;
    while (r * r < v) {
      r++;
    }
    out.add(
      _num(
        'x8exp${powers.length + i + 1}',
        Strand.number,
        topic,
        'A square has area $v square cm. What is the side length of the square, in cm?',
        r.toDouble(),
        [
          'The side length times itself gives the area, so find the square root of $v.',
          '$r × $r = $v.',
          'The side length is $r cm.',
        ],
        'The side length is the square root of the area.',
      ),
    );
  }
  return out;
}

List<MathExercise> _fracOpsMore() {
  final out = <MathExercise>[];
  const topic = 'Fraction operations review';
  const missingAdd = [(1, 4, 3, 4), (2, 5, 4, 5), (1, 3, 5, 6), (3, 8, 7, 8)];
  for (var i = 0; i < missingAdd.length; i++) {
    final n1 = missingAdd[i].$1, d1 = missingAdd[i].$2;
    final n2 = missingAdd[i].$3, d2 = missingAdd[i].$4;
    final common = d1 * d2 ~/ gcd(d1, d2);
    final rn = n2 * (common ~/ d2) - n1 * (common ~/ d1);
    final answer = mixedStr(rn, common);
    final id = 'x8fro${i + 1}';
    out.add(
      _txt(
        id,
        Strand.number,
        topic,
        'What fraction added to ${fracStr(n1, d1)} gives ${fracStr(n2, d2)}?',
        rn / common,
        answer,
        [
          fracStr(rn + 1, common),
          fracStr(n2, d2 + 1),
          mixedStr(rn + common, common),
        ],
        [
          'Subtract the starting fraction from the target: ${fracStr(n2, d2)} $minus ${fracStr(n1, d1)}.',
          'With a common bottom of $common, that is ${n2 * (common ~/ d2)}/$common $minus ${n1 * (common ~/ d1)}/$common = $rn/$common.',
          'Simplify: the fraction added is $answer.',
        ],
        'Subtract the fraction you start with from the fraction you want.',
      ),
    );
  }
  const greater = [(2, 3, 3, 5), (5, 6, 7, 8), (3, 4, 5, 7), (4, 9, 5, 11)];
  for (var i = 0; i < greater.length; i++) {
    final n1 = greater[i].$1, d1 = greater[i].$2;
    final n2 = greater[i].$3, d2 = greater[i].$4;
    final firstWins = n1 * d2 > n2 * d1;
    final answer = firstWins ? fracStr(n1, d1) : fracStr(n2, d2);
    final other = firstWins ? fracStr(n2, d2) : fracStr(n1, d1);
    final id = 'x8fro${missingAdd.length + i + 1}';
    out.add(
      _txt(
        id,
        Strand.number,
        topic,
        'Which is greater, ${fracStr(n1, d1)} or ${fracStr(n2, d2)}? Write the greater fraction as your answer.',
        firstWins ? n1 / d1 : n2 / d2,
        answer,
        [other, fracStr(1, 1), fracStr(n1 + n2, d1 + d2)],
        [
          'Cross multiply: $n1 × $d2 = ${n1 * d2} and $n2 × $d1 = ${n2 * d1}.',
          'The larger product belongs to the larger fraction.',
          'The greater fraction is $answer.',
        ],
        'Cross multiply to compare the two fractions.',
      ),
    );
  }
  const missingFactor = [(1, 2, 3, 8), (2, 3, 4, 9)];
  for (var i = 0; i < missingFactor.length; i++) {
    final n1 = missingFactor[i].$1, d1 = missingFactor[i].$2;
    final pn = missingFactor[i].$3, pd = missingFactor[i].$4;
    final rn = pn * d1, rd = pd * n1;
    final answer = mixedStr(rn, rd);
    final id = 'x8fro${missingAdd.length + greater.length + i + 1}';
    out.add(
      _txt(
        id,
        Strand.number,
        topic,
        '${fracStr(n1, d1)} multiplied by what fraction gives ${fracStr(pn, pd)}?',
        rn / rd,
        answer,
        [fracStr(rn + 1, rd), fracStr(pn, pd), mixedStr(rd, rn)],
        [
          'Divide the product by the known factor: ${fracStr(pn, pd)} ÷ ${fracStr(n1, d1)}.',
          'Flip and multiply: ${fracStr(pn, pd)} × ${fracStr(d1, n1)} = $rn/$rd.',
          'Simplify: the missing factor is $answer.',
        ],
        'Divide the product by the fraction you already know.',
      ),
    );
  }
  const middle = [(1, 4, 1, 2, 1, 3), (2, 5, 3, 5, 1, 2)];
  for (var i = 0; i < middle.length; i++) {
    final fr = [
      (middle[i].$1, middle[i].$2),
      (middle[i].$3, middle[i].$4),
      (middle[i].$5, middle[i].$6),
    ];
    final sorted = [...fr]
      ..sort((a, b) => (a.$1 * b.$2).compareTo(b.$1 * a.$2));
    final mid = sorted[1];
    final answer = fracStr(mid.$1, mid.$2);
    final id =
        'x8fro${missingAdd.length + greater.length + missingFactor.length + i + 1}';
    out.add(
      _txt(
        id,
        Strand.number,
        topic,
        'The fractions ${fracStr(fr[0].$1, fr[0].$2)}, ${fracStr(fr[1].$1, fr[1].$2)}, and ${fracStr(fr[2].$1, fr[2].$2)} are placed in order from smallest to largest. Which fraction is in the middle?',
        mid.$1 / mid.$2,
        answer,
        [
          fracStr(sorted[0].$1, sorted[0].$2),
          fracStr(sorted[2].$1, sorted[2].$2),
          fracStr(1, 1),
        ],
        [
          'Compare the fractions in pairs by cross multiplying.',
          'In order they are ${fracStr(sorted[0].$1, sorted[0].$2)}, ${fracStr(sorted[1].$1, sorted[1].$2)}, ${fracStr(sorted[2].$1, sorted[2].$2)}.',
          'The fraction in the middle is $answer.',
        ],
        'Order all three fractions, then read the middle one.',
      ),
    );
  }
  return out;
}

List<MathExercise> _percentMore() {
  final out = <MathExercise>[];
  const topic = 'Percent and percent change';
  const whatPct = [(45, 180), (18, 72), (56, 140)];
  for (var i = 0; i < whatPct.length; i++) {
    final part = whatPct[i].$1, whole = whatPct[i].$2;
    final pct = part / whole * 100;
    out.add(
      _pct(
        'x8pct${i + 1}',
        Strand.number,
        topic,
        '$part is what percent of $whole?',
        pct,
        [
          'Divide the part by the whole: $part ÷ $whole = ${_n(part / whole)}.',
          'Multiply by 100: $part is ${_n(pct)}% of $whole.',
        ],
        'Divide the part by the whole, then multiply by 100.',
      ),
    );
  }
  const findWhole = [(25, 60), (40, 96), (15, 45)];
  for (var i = 0; i < findWhole.length; i++) {
    final pct = findWhole[i].$1, part = findWhole[i].$2;
    final whole = part * 100 / pct;
    out.add(
      _num(
        'x8pct${whatPct.length + i + 1}',
        Strand.number,
        topic,
        '$pct% of a number is $part. What is the number?',
        whole,
        [
          'Write the percent as a decimal: $pct% = ${_n(pct / 100)}.',
          'Divide the part by that decimal: $part ÷ ${_n(pct / 100)} = ${_n(whole)}.',
          'The number is ${_n(whole)}.',
        ],
        'Divide the known part by the percent as a decimal.',
        deltas: const [5, -5, 10, -10, 20],
      ),
    );
  }
  return out;
}

List<MathExercise> _ratesMore() {
  final out = <MathExercise>[];
  const topic = 'Rates ratios and proportions';
  const distances = [(80, 3), (65, 4), (90, 2)];
  for (var i = 0; i < distances.length; i++) {
    final speed = distances[i].$1, time = distances[i].$2;
    final dist = speed * time;
    out.add(
      _num(
        'x8rat${i + 1}',
        Strand.number,
        topic,
        'A train travels at $speed km/h for $time hours at a steady speed. How far does it travel, in km?',
        dist.toDouble(),
        [
          'Distance is speed times time: $speed × $time = $dist.',
          'The train travels $dist km.',
        ],
        'Multiply the speed by the time.',
        deltas: const [5, -5, 10, -10, 20],
      ),
    );
  }
  const times = [(300, 60), (280, 70), (450, 90)];
  for (var i = 0; i < times.length; i++) {
    final dist = times[i].$1, speed = times[i].$2;
    final time = dist / speed;
    out.add(
      _num(
        'x8rat${distances.length + i + 1}',
        Strand.number,
        topic,
        'A car travels $dist km at a steady speed of $speed km/h. How long does the trip take, in hours?',
        time,
        [
          'Time is distance divided by speed: $dist ÷ $speed = ${_n(time)}.',
          'The trip takes ${_n(time)} hours.',
        ],
        'Divide the distance by the speed.',
      ),
    );
  }
  return out;
}

List<MathExercise> _scientificMore() {
  final out = <MathExercise>[];
  const topic = 'Scientific notation';
  const powerAsk = [(34000, 3.4), (670000, 6.7), (8200, 8.2), (9100000, 9.1)];
  for (var i = 0; i < powerAsk.length; i++) {
    final standard = powerAsk[i].$1;
    final coeff = powerAsk[i].$2;
    var power = 0;
    var scaled = standard.toDouble();
    while (scaled >= 10) {
      scaled /= 10;
      power++;
    }
    out.add(
      _num(
        'x8sci${i + 1}',
        Strand.number,
        topic,
        'When $standard is written in scientific notation as ${_n(coeff)} × 10 to a power, what is that power?',
        power.toDouble(),
        [
          'Move the decimal point in $standard until the number is between 1 and 10, giving ${_n(coeff)}.',
          'The point moves $power places.',
          'The power is $power.',
        ],
        'Count how many places the decimal point moves.',
      ),
    );
  }
  const larger = [(6, 5, 3), (4, 6, 4), (8, 4, 2)];
  for (var i = 0; i < larger.length; i++) {
    final coeff = larger[i].$1, p1 = larger[i].$2, p2 = larger[i].$3;
    final times = _ipow(10, p1 - p2);
    out.add(
      _num(
        'x8sci${powerAsk.length + i + 1}',
        Strand.number,
        topic,
        'How many times larger is $coeff × 10^$p1 than $coeff × 10^$p2?',
        times.toDouble(),
        [
          'The coefficients are the same, so compare the powers of ten.',
          'The powers differ by ${p1 - p2}, and 10 to that power is $times.',
          'It is $times times larger.',
        ],
        'Subtract the smaller power from the larger power.',
        deltas: const [10, -10, 100, -100, 1000],
      ),
    );
  }
  const storyNums = [(2.5, 4), (7.3, 3), (1.25, 5)];
  for (var i = 0; i < storyNums.length; i++) {
    final coeff = storyNums[i].$1, power = storyNums[i].$2;
    final standard = coeff * _ipow(10, power);
    out.add(
      _num(
        'x8sci${powerAsk.length + larger.length + i + 1}',
        Strand.number,
        topic,
        'A town has about ${_n(coeff)} × 10^$power people. Write this population as a standard number.',
        standard,
        [
          '10^$power is ${_n(_ipow(10, power))}.',
          'Multiply: ${_n(coeff)} × ${_n(_ipow(10, power))} = ${_n(standard)}.',
          'The population is ${_n(standard)}.',
        ],
        'Multiply the coefficient by the power of ten.',
        deltas: const [100, -100, 1000, -1000, 10],
      ),
    );
  }
  return out;
}

List<MathExercise> _angleMore() {
  final out = <MathExercise>[];
  const topic = 'Angle theorems with parallel lines';
  const comp = [35, 52, 68, 41];
  for (var i = 0; i < comp.length; i++) {
    final a = comp[i];
    final answer = 90 - a;
    out.add(
      _num(
        'x8ang${i + 1}',
        Strand.spatial,
        topic,
        'Two angles are complementary. One of them is $a degrees. What is the size of the other angle, in degrees?',
        answer.toDouble(),
        [
          'Complementary angles add to 90 degrees.',
          '90 $minus $a = $answer.',
          'The other angle is $answer degrees.',
        ],
        'Complementary angles add to 90.',
        deltas: const [5, -5, 10, -10, 15],
      ),
    );
  }
  const straight = [112, 97, 143, 76];
  for (var i = 0; i < straight.length; i++) {
    final a = straight[i];
    final answer = 180 - a;
    out.add(
      _num(
        'x8ang${comp.length + i + 1}',
        Strand.spatial,
        topic,
        'Two angles sit side by side on a straight line. One of them is $a degrees. What is the size of the other angle, in degrees?',
        answer.toDouble(),
        [
          'Angles on a straight line add to 180 degrees.',
          '180 $minus $a = $answer.',
          'The other angle is $answer degrees.',
        ],
        'Angles on a straight line add to 180.',
        deltas: const [5, -5, 10, -10, 15],
      ),
    );
  }
  const around = [(120, 95), (140, 110), (85, 160), (100, 130)];
  for (var i = 0; i < around.length; i++) {
    final a = around[i].$1, b = around[i].$2;
    final answer = 360 - a - b;
    out.add(
      _num(
        'x8ang${comp.length + straight.length + i + 1}',
        Strand.spatial,
        topic,
        'Three angles meet at a point. Two of them are $a degrees and $b degrees. What is the size of the third angle, in degrees?',
        answer.toDouble(),
        [
          'Angles around a point add to 360 degrees.',
          'Add the known angles: $a + $b = ${a + b}. Then subtract: 360 $minus ${a + b} = $answer.',
          'The third angle is $answer degrees.',
        ],
        'Angles around a point add to 360.',
        deltas: const [5, -5, 10, -10, 15],
      ),
    );
  }
  return out;
}

List<MathExercise> _circleAreaMore() {
  final out = <MathExercise>[];
  const topic = 'Area of circles';
  const semi = [6, 10, 8, 4];
  for (var i = 0; i < semi.length; i++) {
    final r = semi[i];
    final full = 3.14 * r * r;
    final area = full / 2;
    out.add(
      _num(
        'x8car${i + 1}',
        Strand.spatial,
        topic,
        'A semicircle has radius $r cm. Using 3.14 for pi, what is its area, in square cm?',
        area,
        [
          'A full circle with radius $r has area 3.14 × ${r * r} = ${_n(full)}.',
          'A semicircle is half of that: ${_n(full)} ÷ 2 = ${_n(area)}.',
          'The area is ${_n(area)} square cm.',
        ],
        'Find the full circle area, then halve it.',
        deltas: const [5, -5, 10, -10, 1],
      ),
    );
  }
  const fromArea = [5, 8, 11];
  for (var i = 0; i < fromArea.length; i++) {
    final r = fromArea[i];
    final area = 3.14 * r * r;
    out.add(
      _num(
        'x8car${semi.length + i + 1}',
        Strand.spatial,
        topic,
        'A circle has area ${_n(area)} square cm. Using 3.14 for pi, what is its radius, in cm?',
        r.toDouble(),
        [
          'Divide the area by 3.14: ${_n(area)} ÷ 3.14 = ${r * r}.',
          'The radius is the square root of ${r * r}, which is $r.',
          'The radius is $r cm.',
        ],
        'Divide by 3.14, then take the square root.',
      ),
    );
  }
  const storyR = [7, 5, 9];
  for (var i = 0; i < storyR.length; i++) {
    final r = storyR[i];
    final area = 3.14 * r * r;
    out.add(
      _num(
        'x8car${semi.length + fromArea.length + i + 1}',
        Strand.spatial,
        topic,
        'A round pizza has radius $r cm. Using 3.14 for pi, what is the area of the top of the pizza, in square cm?',
        area,
        [
          'Area is pi times the radius squared.',
          'The radius squared is $r × $r = ${r * r}.',
          'Multiply by 3.14: 3.14 × ${r * r} = ${_n(area)}. The area is ${_n(area)} square cm.',
        ],
        'Square the radius first, then multiply by 3.14.',
        deltas: const [5, -5, 10, -10, 1],
      ),
    );
  }
  return out;
}

List<MathExercise> _pythagMore() {
  final out = <MathExercise>[];
  const topic = 'Pythagorean theorem';
  const perim = [(6, 8, 10), (5, 12, 13), (9, 12, 15), (8, 15, 17)];
  for (var i = 0; i < perim.length; i++) {
    final a = perim[i].$1, b = perim[i].$2, c = perim[i].$3;
    final p = a + b + c;
    out.add(
      _num(
        'x8pyt${i + 1}',
        Strand.spatial,
        topic,
        'A right triangle has legs $a cm and $b cm. What is the perimeter of the triangle, in cm?',
        p.toDouble(),
        [
          'Find the hypotenuse: ${a * a} + ${b * b} = ${c * c}, so the hypotenuse is $c cm.',
          'Add all three sides: $a + $b + $c = $p.',
          'The perimeter is $p cm.',
        ],
        'Find the hypotenuse first, then add the three sides.',
      ),
    );
  }
  const diagonal = [(9, 12, 15), (8, 6, 10), (12, 5, 13), (20, 15, 25)];
  for (var i = 0; i < diagonal.length; i++) {
    final w = diagonal[i].$1, l = diagonal[i].$2, d = diagonal[i].$3;
    out.add(
      _num(
        'x8pyt${perim.length + i + 1}',
        Strand.spatial,
        topic,
        'A rectangular field is $w m long and $l m wide. What is the length of the diagonal across the field, in m?',
        d.toDouble(),
        [
          'The diagonal is the hypotenuse of a right triangle with legs $w and $l.',
          'Square and add: ${w * w} + ${l * l} = ${d * d}.',
          'Take the square root: the diagonal is $d m.',
        ],
        'The diagonal splits the rectangle into two right triangles.',
      ),
    );
  }
  const across = [(7, 24, 25), (10, 24, 26), (15, 8, 17), (12, 16, 20)];
  for (var i = 0; i < across.length; i++) {
    final a = across[i].$1, b = across[i].$2, c = across[i].$3;
    out.add(
      _num(
        'x8pyt${perim.length + diagonal.length + i + 1}',
        Strand.spatial,
        topic,
        'A support wire runs from the top of a pole to a stake in the ground. The pole is $a m tall and the stake is $b m from the foot of the pole. How long is the wire, in m?',
        c.toDouble(),
        [
          'The wire is the hypotenuse: square the two legs, ${a * a} and ${b * b}.',
          'Add them: ${a * a} + ${b * b} = ${c * c}.',
          'Take the square root: the wire is $c m.',
        ],
        'The wire, the pole, and the ground form a right triangle.',
      ),
    );
  }
  return out;
}

List<MathExercise> _cylPrismMore() {
  final out = <MathExercise>[];
  const topic = 'Surface area and volume of cylinders and prisms';
  const missH = [(3, 5), (2, 8), (5, 2)];
  for (var i = 0; i < missH.length; i++) {
    final r = missH[i].$1, h = missH[i].$2;
    final volume = 3.14 * r * r * h;
    out.add(
      _num(
        'x8cyl${i + 1}',
        Strand.spatial,
        topic,
        'A cylinder has radius $r cm and volume ${_n(volume)} cubic cm. Using 3.14 for pi, what is its height, in cm?',
        h.toDouble(),
        [
          'The base area is 3.14 × ${r * r} = ${_n(3.14 * r * r)}.',
          'Divide the volume by the base area: ${_n(volume)} ÷ ${_n(3.14 * r * r)} = ${_n(h)}.',
          'The height is ${_n(h)} cm.',
        ],
        'Divide the volume by the area of the circular base.',
      ),
    );
  }
  const triPrism = [(6, 4, 10), (8, 3, 7), (5, 6, 9), (10, 4, 6)];
  for (var i = 0; i < triPrism.length; i++) {
    final base = triPrism[i].$1, th = triPrism[i].$2, len = triPrism[i].$3;
    final triArea = base * th / 2;
    final volume = triArea * len;
    out.add(
      _num(
        'x8cyl${missH.length + i + 1}',
        Strand.spatial,
        topic,
        'A triangular prism has a triangular face with base $base cm and height $th cm, and the prism is $len cm long. What is its volume, in cubic cm?',
        volume,
        [
          'The triangular face has area $base × $th ÷ 2 = ${_n(triArea)}.',
          'Multiply by the length: ${_n(triArea)} × $len = ${_n(volume)}.',
          'The volume is ${_n(volume)} cubic cm.',
        ],
        'Find the area of the triangular face, then multiply by the length.',
        deltas: const [5, -5, 10, -10, 2],
      ),
    );
  }
  const missW = [(120, 5, 4), (168, 7, 3), (200, 8, 5)];
  for (var i = 0; i < missW.length; i++) {
    final volume = missW[i].$1, len = missW[i].$2, h = missW[i].$3;
    final w = volume ~/ (len * h);
    out.add(
      _num(
        'x8cyl${missH.length + triPrism.length + i + 1}',
        Strand.spatial,
        topic,
        'A rectangular prism has volume $volume cubic cm, length $len cm, and height $h cm. What is its width, in cm?',
        w.toDouble(),
        [
          'Volume is length times width times height, so width is volume divided by length and height.',
          '$volume ÷ ($len × $h) = $volume ÷ ${len * h} = $w.',
          'The width is $w cm.',
        ],
        'Divide the volume by the two edge lengths you know.',
      ),
    );
  }
  return out;
}

List<MathExercise> _transformMore() {
  final out = <MathExercise>[];
  const topic = 'Transformations and congruence';
  const rot180 = [(3, 4), (-2, 5), (6, -1)];
  for (var i = 0; i < rot180.length; i++) {
    final x = rot180[i].$1, y = rot180[i].$2;
    final answer = '(${_n(-x)}, ${_n(-y)})';
    out.add(
      _txt(
        'x8trn${i + 1}',
        Strand.spatial,
        topic,
        'A point at (${_n(x)}, ${_n(y)}) is rotated 180 degrees about the origin. What are the new coordinates?',
        0,
        answer,
        [
          '(${_n(x)}, ${_n(-y)})',
          '(${_n(-x)}, ${_n(y)})',
          '(${_n(y)}, ${_n(x)})',
        ],
        [
          'A rotation of 180 degrees about the origin flips the sign of both coordinates.',
          'The answer is $answer.',
        ],
        'Both coordinates change sign in a half turn about the origin.',
      ),
    );
  }
  const rotCcw = [(2, 5), (4, 1), (3, -2)];
  for (var i = 0; i < rotCcw.length; i++) {
    final x = rotCcw[i].$1, y = rotCcw[i].$2;
    final answer = '(${_n(-y)}, ${_n(x)})';
    out.add(
      _txt(
        'x8trn${rot180.length + i + 1}',
        Strand.spatial,
        topic,
        'A point at (${_n(x)}, ${_n(y)}) is rotated 90 degrees counterclockwise about the origin. What are the new coordinates?',
        0,
        answer,
        [
          '(${_n(y)}, ${_n(-x)})',
          '(${_n(x)}, ${_n(-y)})',
          '(${_n(-x)}, ${_n(-y)})',
        ],
        [
          'For a 90 degree counterclockwise rotation about the origin, (x, y) becomes (${minus}y, x).',
          'So (${_n(x)}, ${_n(y)}) becomes $answer.',
          'The answer is $answer.',
        ],
        'Swap the coordinates, then flip the sign of the new first one.',
      ),
    );
  }
  const scaleItems = [
    (
      'A shape is enlarged by a scale factor of 3. What happens to each side length?',
      'Each side is multiplied by 3',
      [
        'Each side grows by 3 cm',
        'Each side is divided by 3',
        'Each side stays the same',
      ],
      'A scale factor multiplies every length in the shape.',
    ),
    (
      'A shape is reduced by a scale factor of one half. What happens to each side length?',
      'Each side is halved',
      [
        'Each side is doubled',
        'Each side loses 2 cm',
        'Each side stays the same',
      ],
      'A scale factor of one half multiplies every length by one half.',
    ),
    (
      'Two shapes are congruent. One is moved by a translation and a reflection. What can you say about the moved shape?',
      'It is still congruent to the first',
      [
        'It is larger than the first',
        'It is smaller than the first',
        'It has different angles',
      ],
      'Translations and reflections keep size and shape, so congruence is kept.',
    ),
  ];
  for (var i = 0; i < scaleItems.length; i++) {
    final item = scaleItems[i];
    out.add(
      _txt(
        'x8trn${rot180.length + rotCcw.length + i + 1}',
        Strand.spatial,
        topic,
        item.$1,
        0,
        item.$2,
        item.$3,
        [item.$4, 'The answer is ${item.$2}.'],
        'Think about what the transformation does to lengths.',
      ),
    );
  }
  const congrItems = [
    (
      'Which statement about two congruent shapes is always true?',
      'Their areas are equal',
      [
        'Their positions are the same',
        'Their colours are the same',
        'They point the same way',
      ],
      'Congruent shapes match in size and shape, so their areas must match.',
    ),
    (
      'A triangle has side lengths 5 cm, 7 cm, and 9 cm. Which other triangle must be congruent to it?',
      'A triangle with sides 5 cm, 7 cm, and 9 cm',
      [
        'A triangle with sides 5 cm, 7 cm, and 10 cm',
        'A triangle with perimeter 21 cm and sides of your choice',
        'A triangle with one side of 9 cm',
      ],
      'Three matching side lengths force two triangles to match exactly.',
    ),
    (
      'Which transformation always gives an image that is congruent to the original shape?',
      'Reflection',
      [
        'Dilation by a scale factor of 2',
        'Dilation by a scale factor of one half',
        'Stretching one side only',
      ],
      'A reflection flips a shape without changing any of its lengths or angles.',
    ),
  ];
  for (var i = 0; i < congrItems.length; i++) {
    final item = congrItems[i];
    out.add(
      _txt(
        'x8trn${rot180.length + rotCcw.length + scaleItems.length + i + 1}',
        Strand.spatial,
        topic,
        item.$1,
        0,
        item.$2,
        item.$3,
        [item.$4, 'The answer is ${item.$2}.'],
        'Congruent means same size and same shape.',
      ),
    );
  }
  return out;
}
