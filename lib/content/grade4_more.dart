// Extra grade 4 drills that deepen every grade 4 topic pool.
// Answers are computed from the operands, never typed twice.
// All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade4MoreDrills => [
  ..._xAdd(),
  ..._xSub(),
  ..._xMultFacts(),
  ..._xMult1(),
  ..._xDiv1(),
  ..._xPlaceValue(),
  ..._xRounding(),
  ..._xDecimals(),
  ..._xEquiv(),
  ..._xCompareFrac(),
  ..._xFracLike(),
  ..._xPatterns(),
  ..._xEquations(),
  ..._xGraphs(),
  ..._xMean(),
  ..._xProbability(),
  ..._xAngles(),
  ..._xSymmetry(),
  ..._xAreaPerim(),
  ..._xMetric(),
  ..._xMoney(),
  ..._xUnitRates(),
];

MathExercise _numDrill(
  String id,
  Strand strand,
  String topic,
  String question,
  int ans,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.four,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: ans.toDouble(),
    options: numOptions(ans.toDouble(), [1, -1, 2, -2, 10], id),
    steps: steps,
    hint: hint,
  );
}

MathExercise _decDrill(
  String id,
  String topic,
  String question,
  double ans,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: topic,
    question: question,
    answerValue: ans,
    options: numOptions(ans, [0.1, -0.1, 1, -1, 0.5], id),
    steps: steps,
    hint: hint,
  );
}

MathExercise _moneyDrill(
  String id,
  Strand strand,
  String topic,
  String question,
  double dollars,
  List<String> steps,
  String hint,
) {
  final ansText = '\$${fmtNum(dollars)}';
  return drill(
    id: id,
    grade: GradeLevel.four,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: dollars,
    answerText: ansText,
    options: strOptions(ansText, [
      '\$${fmtNum(dollars + 1)}',
      '\$${fmtNum(dollars - 1)}',
      '\$${fmtNum(dollars + 5)}',
    ], id),
    steps: steps,
    hint: hint,
  );
}

/// Money text that keeps cents when the amount is not a whole
/// number of dollars, so one dollar and fifty cents shows $1.50.
String _moneyText(double v) => v == v.truncateToDouble()
    ? '\$${fmtNum(v)}'
    : '\$${v.toStringAsFixed(2)}';

MathExercise _fracDrill(
  String id,
  String topic,
  String question,
  int n,
  int d,
  List<String> distractors,
  List<String> steps,
  String hint, {
  Strand strand = Strand.number,
}) {
  final ansText = fracStr(n, d);
  return drill(
    id: id,
    grade: GradeLevel.four,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: n / d,
    answerText: ansText,
    options: strOptions(ansText, distractors, id),
    steps: steps,
    hint: hint,
  );
}

MathExercise _choiceDrill(
  String id,
  Strand strand,
  String topic,
  String question,
  String ansText,
  double ansValue,
  List<String> distractors,
  List<String> steps,
  String hint,
) {
  return drill(
    id: id,
    grade: GradeLevel.four,
    strand: strand,
    topic: topic,
    question: question,
    answerValue: ansValue,
    answerText: ansText,
    options: strOptions(ansText, distractors, id),
    steps: steps,
    hint: hint,
  );
}

List<String> _mult3Steps(int a, int b) {
  final hundreds = (a ~/ 100) * 100;
  final tens = ((a ~/ 10) % 10) * 10;
  final ones = a % 10;
  return [
    'Split $a into $hundreds, $tens, and $ones.',
    '$hundreds × $b = ${hundreds * b}.',
    '$tens × $b = ${tens * b}.',
    '$ones × $b = ${ones * b}.',
    '${hundreds * b} + ${tens * b} + ${ones * b} = ${a * b}, so $a × $b = ${a * b}.',
  ];
}

List<MathExercise> _xAdd() {
  final out = <MathExercise>[];
  const missEnd = [(1234, 5678), (2456, 6890), (3125, 7540)];
  for (var i = 0; i < missEnd.length; i++) {
    final a = missEnd[i].$1;
    final sum = missEnd[i].$2;
    final ans = sum - a;
    out.add(_numDrill(
      'x4add${i + 1}',
      Strand.number,
      'Adding numbers to 10,000',
      'What number completes this addition? ${fmtInt(a)} + ? = ${fmtInt(sum)}',
      ans,
      [
        'Take ${fmtInt(a)} away from ${fmtInt(sum)} to find the missing number.',
        '${fmtInt(sum)} $minus ${fmtInt(a)} = ${fmtInt(ans)}.',
        'The missing number is $ans.',
      ],
      'Use subtraction to undo the addition.',
    ));
  }
  const missStart = [(2315, 6980), (1548, 5230), (2874, 8105)];
  for (var i = 0; i < missStart.length; i++) {
    final b = missStart[i].$1;
    final sum = missStart[i].$2;
    final ans = sum - b;
    out.add(_numDrill(
      'x4add${i + 4}',
      Strand.number,
      'Adding numbers to 10,000',
      'A number plus ${fmtInt(b)} equals ${fmtInt(sum)}. What is the number?',
      ans,
      [
        'Take ${fmtInt(b)} away from ${fmtInt(sum)}.',
        '${fmtInt(sum)} $minus ${fmtInt(b)} = ${fmtInt(ans)}.',
        'The number is $ans.',
      ],
      'Use subtraction to undo the addition.',
    ));
  }
  const stories = [
    ('Maya', 1345, 2260),
    ('Ben', 2780, 1915),
    ('Zoe', 3425, 2874),
  ];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final a = stories[i].$2;
    final b = stories[i].$3;
    out.add(_numDrill(
      'x4add${i + 7}',
      Strand.number,
      'Adding numbers to 10,000',
      '$name has ${fmtInt(a)} marbles and buys ${fmtInt(b)} more marbles. How many marbles does $name have in all?',
      a + b,
      addSteps(a, b),
      'Add column by column from right to left.',
    ));
  }
  const greater = [(2345, 3120, 4000), (1876, 2954, 3500)];
  for (var i = 0; i < greater.length; i++) {
    final a = greater[i].$1;
    final b = greater[i].$2;
    final c = greater[i].$3;
    final ans = a + b - c;
    out.add(_numDrill(
      'x4add${i + 10}',
      Strand.number,
      'Adding numbers to 10,000',
      'How much greater is ${fmtInt(a)} + ${fmtInt(b)} than ${fmtInt(c)}?',
      ans,
      [
        '${fmtInt(a)} + ${fmtInt(b)} = ${fmtInt(a + b)}.',
        '${fmtInt(a + b)} $minus ${fmtInt(c)} = ${fmtInt(ans)}.',
        'It is $ans greater.',
      ],
      'Add first, then compare.',
    ));
  }
  const errors = [(2567, 3145), (4098, 2876)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final wrong = a + b + 100;
    out.add(_numDrill(
      'x4add${i + 12}',
      Strand.number,
      'Adding numbers to 10,000',
      'Sam said ${fmtInt(a)} + ${fmtInt(b)} = ${fmtInt(wrong)}. What is the correct sum?',
      a + b,
      addSteps(a, b),
      'Work the addition out column by column.',
    ));
  }
  const triples = [(1234, 2345, 3456), (2145, 1320, 2510), (3050, 1875, 2045)];
  for (var i = 0; i < triples.length; i++) {
    final a = triples[i].$1;
    final b = triples[i].$2;
    final c = triples[i].$3;
    final ans = a + b + c;
    out.add(_numDrill(
      'x4add${i + 14}',
      Strand.number,
      'Adding numbers to 10,000',
      'What is ${fmtInt(a)} + ${fmtInt(b)} + ${fmtInt(c)}?',
      ans,
      [
        'Add the first two numbers: ${fmtInt(a)} + ${fmtInt(b)} = ${fmtInt(a + b)}.',
        'Add the third number: ${fmtInt(a + b)} + ${fmtInt(c)} = ${fmtInt(ans)}.',
        'The total is $ans.',
      ],
      'Add two numbers at a time.',
    ));
  }
  return out;
}

List<MathExercise> _xSub() {
  final out = <MathExercise>[];
  const missTop = [(2316, 5227), (1478, 4305), (2850, 6940)];
  for (var i = 0; i < missTop.length; i++) {
    final b = missTop[i].$1;
    final diff = missTop[i].$2;
    final ans = diff + b;
    out.add(_numDrill(
      'x4sub${i + 1}',
      Strand.number,
      'Subtracting numbers to 10,000',
      'A number minus ${fmtInt(b)} equals ${fmtInt(diff)}. What is the number?',
      ans,
      [
        'Add the two numbers shown to undo the subtraction.',
        '${fmtInt(diff)} + ${fmtInt(b)} = ${fmtInt(ans)}.',
        'The number is $ans.',
      ],
      'Use addition to undo the subtraction.',
    ));
  }
  const missAway = [(7543, 2316), (6205, 3478), (8432, 2695)];
  for (var i = 0; i < missAway.length; i++) {
    final a = missAway[i].$1;
    final diff = missAway[i].$2;
    final ans = a - diff;
    out.add(_numDrill(
      'x4sub${i + 4}',
      Strand.number,
      'Subtracting numbers to 10,000',
      '${fmtInt(a)} minus a number equals ${fmtInt(diff)}. What is the number taken away?',
      ans,
      [
        'Take ${fmtInt(diff)} away from ${fmtInt(a)}.',
        '${fmtInt(a)} $minus ${fmtInt(diff)} = ${fmtInt(ans)}.',
        'The number taken away is $ans.',
      ],
      'Compare the starting number with what is left.',
    ));
  }
  const stories = [
    ('Liam', 5670, 2345),
    ('Ava', 7215, 3680),
    ('Noah', 9050, 4275),
  ];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final a = stories[i].$2;
    final b = stories[i].$3;
    out.add(_numDrill(
      'x4sub${i + 7}',
      Strand.number,
      'Subtracting numbers to 10,000',
      '$name had ${fmtInt(a)} stickers and gave ${fmtInt(b)} stickers away. How many stickers does $name have left?',
      a - b,
      subSteps(a, b),
      'Borrow when the top digit is smaller.',
    ));
  }
  const chains = [(8765, 2345, 1230), (6540, 1875, 2460)];
  for (var i = 0; i < chains.length; i++) {
    final a = chains[i].$1;
    final b = chains[i].$2;
    final c = chains[i].$3;
    final ans = a - b - c;
    out.add(_numDrill(
      'x4sub${i + 10}',
      Strand.number,
      'Subtracting numbers to 10,000',
      'What is ${fmtInt(a)} $minus ${fmtInt(b)} $minus ${fmtInt(c)}?',
      ans,
      [
        'Subtract the first number: ${fmtInt(a)} $minus ${fmtInt(b)} = ${fmtInt(a - b)}.',
        'Subtract the next number: ${fmtInt(a - b)} $minus ${fmtInt(c)} = ${fmtInt(ans)}.',
        'The answer is $ans.',
      ],
      'Subtract one number at a time.',
    ));
  }
  const errors = [(7543, 2316), (6205, 3478)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final wrong = a - b + 100;
    out.add(_numDrill(
      'x4sub${i + 12}',
      Strand.number,
      'Subtracting numbers to 10,000',
      'Sam said ${fmtInt(a)} $minus ${fmtInt(b)} = ${fmtInt(wrong)}. What is the correct difference?',
      a - b,
      subSteps(a, b),
      'Work the subtraction out column by column.',
    ));
  }
  const smaller = [(5230, 2145, 4000), (6840, 2975, 5000)];
  for (var i = 0; i < smaller.length; i++) {
    final a = smaller[i].$1;
    final b = smaller[i].$2;
    final c = smaller[i].$3;
    final ans = c - (a - b);
    out.add(_numDrill(
      'x4sub${i + 14}',
      Strand.number,
      'Subtracting numbers to 10,000',
      'How much smaller is ${fmtInt(a)} $minus ${fmtInt(b)} than ${fmtInt(c)}?',
      ans,
      [
        '${fmtInt(a)} $minus ${fmtInt(b)} = ${fmtInt(a - b)}.',
        '${fmtInt(c)} $minus ${fmtInt(a - b)} = ${fmtInt(ans)}.',
        'It is $ans smaller.',
      ],
      'Subtract first, then compare.',
    ));
  }
  return out;
}

List<MathExercise> _xMultFacts() {
  final out = <MathExercise>[];
  const missEnd = [(6, 42), (8, 72), (7, 56)];
  for (var i = 0; i < missEnd.length; i++) {
    final a = missEnd[i].$1;
    final prod = missEnd[i].$2;
    final ans = prod ~/ a;
    out.add(_numDrill(
      'x4mf${i + 1}',
      Strand.number,
      'Multiplication facts',
      '$a × ? = $prod. What is the missing factor?',
      ans,
      [
        'Think of the fact family for $a and $prod.',
        '$prod ÷ $a = $ans.',
        'The missing factor is $ans.',
      ],
      'Use division to find the missing factor.',
    ));
  }
  const missStart = [(9, 54), (12, 96), (7, 84)];
  for (var i = 0; i < missStart.length; i++) {
    final b = missStart[i].$1;
    final prod = missStart[i].$2;
    final ans = prod ~/ b;
    out.add(_numDrill(
      'x4mf${i + 4}',
      Strand.number,
      'Multiplication facts',
      'A number times $b equals $prod. What is the number?',
      ans,
      [
        'Divide the product by $b.',
        '$prod ÷ $b = $ans.',
        'The number is $ans.',
      ],
      'Use division to find the missing factor.',
    ));
  }
  const stories = [('Maya', 6, 8), ('Ben', 9, 7), ('Emma', 12, 6)];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final a = stories[i].$2;
    final b = stories[i].$3;
    out.add(_numDrill(
      'x4mf${i + 7}',
      Strand.number,
      'Multiplication facts',
      '$name has $a bags with $b candies in each bag. How many candies does $name have in all?',
      a * b,
      [
        '$a × $b means $a groups of $b.',
        'Count by ${b}s $a times to reach ${a * b}.',
        '$name has ${a * b} candies in all, so the answer is ${a * b}.',
      ],
      'Multiply the number of bags by the candies in each bag.',
    ));
  }
  const errors = [(7, 8), (9, 6)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final wrong = a * b + a;
    out.add(_numDrill(
      'x4mf${i + 10}',
      Strand.number,
      'Multiplication facts',
      'Sam said $a × $b = $wrong. What is the correct product?',
      a * b,
      [
        '$a × $b means $a groups of $b.',
        'Count by ${b}s: ${List.generate(a, (n) => b * (n + 1)).join(', ')}.',
        'The correct product is ${a * b}.',
      ],
      'Count by the second number.',
    ));
  }
  const compares = [(8, 9, 6, 7), (12, 6, 8, 8)];
  for (var i = 0; i < compares.length; i++) {
    final a = compares[i].$1;
    final b = compares[i].$2;
    final c = compares[i].$3;
    final d = compares[i].$4;
    final ans = a * b - c * d;
    out.add(_numDrill(
      'x4mf${i + 12}',
      Strand.number,
      'Multiplication facts',
      'How much greater is $a × $b than $c × $d?',
      ans,
      [
        '$a × $b = ${a * b} and $c × $d = ${c * d}.',
        '${a * b} $minus ${c * d} = $ans.',
        'It is $ans greater.',
      ],
      'Work out both products first.',
    ));
  }
  const triples = [(3, 4, 5), (2, 6, 7), (4, 3, 8)];
  for (var i = 0; i < triples.length; i++) {
    final a = triples[i].$1;
    final b = triples[i].$2;
    final c = triples[i].$3;
    final ans = a * b * c;
    out.add(_numDrill(
      'x4mf${i + 14}',
      Strand.number,
      'Multiplication facts',
      'What is $a × $b × $c?',
      ans,
      [
        'Multiply the first two numbers: $a × $b = ${a * b}.',
        'Multiply by the third number: ${a * b} × $c = $ans.',
        'The product is $ans.',
      ],
      'Multiply two numbers at a time.',
    ));
  }
  return out;
}

List<MathExercise> _xMult1() {
  final out = <MathExercise>[];
  const missMult = [(34, 6), (47, 5), (125, 4)];
  for (var i = 0; i < missMult.length; i++) {
    final a = missMult[i].$1;
    final b = missMult[i].$2;
    out.add(_numDrill(
      'x4m1${i + 1}',
      Strand.number,
      'Multiplying by a 1 digit number',
      '$a × ? = ${a * b}. What is the missing multiplier?',
      b,
      [
        'Divide the product by $a.',
        '${a * b} ÷ $a = $b.',
        'The missing multiplier is $b.',
      ],
      'Use division to find the missing multiplier.',
    ));
  }
  const missBig = [(56, 8), (234, 3), (83, 4)];
  for (var i = 0; i < missBig.length; i++) {
    final a = missBig[i].$1;
    final b = missBig[i].$2;
    out.add(_numDrill(
      'x4m1${i + 4}',
      Strand.number,
      'Multiplying by a 1 digit number',
      'A number times $b equals ${a * b}. What is the number?',
      a,
      [
        'Divide the product by $b.',
        '${a * b} ÷ $b = $a.',
        'The number is $a.',
      ],
      'Use division to find the missing number.',
    ));
  }
  const stories = [('Maya', 45, 6), ('Liam', 132, 5), ('Zoe', 78, 4)];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final a = stories[i].$2;
    final b = stories[i].$3;
    out.add(_numDrill(
      'x4m1${i + 7}',
      Strand.number,
      'Multiplying by a 1 digit number',
      '$name buys $b packs with $a stickers in each pack. How many stickers does $name buy in all?',
      a * b,
      a < 100 ? multSteps2x1(a, b) : _mult3Steps(a, b),
      'Split the bigger number into place value parts.',
    ));
  }
  const errors = [(68, 3), (247, 5)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final wrong = a * b + 10;
    out.add(_numDrill(
      'x4m1${i + 10}',
      Strand.number,
      'Multiplying by a 1 digit number',
      'Sam said $a × $b = $wrong. What is the correct product?',
      a * b,
      a < 100 ? multSteps2x1(a, b) : _mult3Steps(a, b),
      'Split the bigger number into place value parts.',
    ));
  }
  const greater = [(56, 8, 300), (125, 4, 350)];
  for (var i = 0; i < greater.length; i++) {
    final a = greater[i].$1;
    final b = greater[i].$2;
    final c = greater[i].$3;
    final ans = a * b - c;
    out.add(_numDrill(
      'x4m1${i + 12}',
      Strand.number,
      'Multiplying by a 1 digit number',
      'How much greater is $a × $b than $c?',
      ans,
      [
        '$a × $b = ${a * b}.',
        '${a * b} $minus $c = $ans.',
        'It is $ans greater.',
      ],
      'Multiply first, then compare.',
    ));
  }
  return out;
}

List<MathExercise> _xDiv1() {
  final out = <MathExercise>[];
  const missTop = [(4, 21), (6, 16), (5, 25)];
  for (var i = 0; i < missTop.length; i++) {
    final d = missTop[i].$1;
    final q = missTop[i].$2;
    final ans = q * d;
    out.add(_numDrill(
      'x4dv${i + 1}',
      Strand.number,
      'Dividing by a 1 digit number',
      'A number divided by $d equals $q. What is the number?',
      ans,
      [
        'Multiply the quotient by the divisor to undo the division.',
        '$q × $d = $ans.',
        'The number is $ans.',
      ],
      'Use multiplication to undo the division.',
    ));
  }
  const missDivisor = [(84, 21), (96, 16), (125, 25)];
  for (var i = 0; i < missDivisor.length; i++) {
    final n = missDivisor[i].$1;
    final q = missDivisor[i].$2;
    final ans = n ~/ q;
    out.add(_numDrill(
      'x4dv${i + 4}',
      Strand.number,
      'Dividing by a 1 digit number',
      '$n divided by a number equals $q. What is the number?',
      ans,
      [
        'Divide $n by $q to find the missing divisor.',
        '$n ÷ $q = $ans.',
        'The number is $ans.',
      ],
      'Think of the fact family for the division.',
    ));
  }
  const stories = [('Maya', 96, 6), ('Ben', 147, 7), ('Ava', 125, 5)];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final n = stories[i].$2;
    final d = stories[i].$3;
    out.add(_numDrill(
      'x4dv${i + 7}',
      Strand.number,
      'Dividing by a 1 digit number',
      '$name shares $n cookies equally among $d friends. How many cookies does each friend get?',
      n ~/ d,
      longDivSteps(n, d),
      'Divide, multiply, subtract, then bring down.',
    ));
  }
  const leftOver = [('Emma', 100, 6), ('Liam', 83, 4), ('Zoe', 157, 5)];
  for (var i = 0; i < leftOver.length; i++) {
    final name = leftOver[i].$1;
    final n = leftOver[i].$2;
    final d = leftOver[i].$3;
    final r = n % d;
    out.add(_numDrill(
      'x4dv${i + 10}',
      Strand.number,
      'Dividing by a 1 digit number',
      '$name packs $n apples into boxes of $d apples. How many apples are left over after the boxes are filled?',
      r,
      [
        '$d × ${n ~/ d} = ${d * (n ~/ d)}, which fills ${n ~/ d} boxes.',
        '$n $minus ${d * (n ~/ d)} = $r.',
        'The number of apples left over is $r.',
      ],
      'Find how many full boxes fit, then see what remains.',
    ));
  }
  const errors = [(84, 4), (96, 6)];
  for (var i = 0; i < errors.length; i++) {
    final n = errors[i].$1;
    final d = errors[i].$2;
    final wrong = (n ~/ d) + 1;
    out.add(_numDrill(
      'x4dv${i + 13}',
      Strand.number,
      'Dividing by a 1 digit number',
      'Sam said $n ÷ $d = $wrong. What is the correct quotient?',
      n ~/ d,
      longDivSteps(n, d),
      'Divide, multiply, subtract, then bring down.',
    ));
  }
  const groups = [(96, 6), (147, 7)];
  for (var i = 0; i < groups.length; i++) {
    final n = groups[i].$1;
    final d = groups[i].$2;
    out.add(_numDrill(
      'x4dv${i + 15}',
      Strand.number,
      'Dividing by a 1 digit number',
      'How many groups of $d are in $n?',
      n ~/ d,
      longDivSteps(n, d),
      'Count how many times $d fits into $n.',
    ));
  }
  return out;
}

List<MathExercise> _xPlaceValue() {
  final out = <MathExercise>[];
  const buildNums = [(7, 3, 4, 5), (2, 6, 8, 1), (9, 0, 5, 4)];
  for (var i = 0; i < buildNums.length; i++) {
    final t = buildNums[i].$1;
    final h = buildNums[i].$2;
    final te = buildNums[i].$3;
    final o = buildNums[i].$4;
    final ans = t * 1000 + h * 100 + te * 10 + o;
    out.add(_numDrill(
      'x4pv${i + 1}',
      Strand.number,
      'Place value to 10,000',
      'A number has $t thousands, $h hundreds, $te tens, and $o ones. What is the number?',
      ans,
      [
        '$t thousands is ${t * 1000}, $h hundreds is ${h * 100}, $te tens is ${te * 10}, and $o ones is $o.',
        '${t * 1000} + ${h * 100} + ${te * 10} + $o = $ans.',
        'The number is $ans.',
      ],
      'Give each digit its place value, then add.',
    ));
  }
  const digitIn = [(7345, 100, 'hundreds', 3), (2681, 10, 'tens', 8), (9054, 1000, 'thousands', 9)];
  for (var i = 0; i < digitIn.length; i++) {
    final n = digitIn[i].$1;
    final place = digitIn[i].$2;
    final placeName = digitIn[i].$3;
    final ans = digitIn[i].$4;
    out.add(_numDrill(
      'x4pv${i + 4}',
      Strand.number,
      'Place value to 10,000',
      'What digit sits in the $placeName place of ${fmtInt(n)}?',
      ans,
      [
        'Read the digits of ${fmtInt(n)} from the left: thousands, hundreds, tens, ones.',
        'The digit in the $placeName place is the one worth $place for each count.',
        'The digit in the $placeName place is $ans.',
      ],
      'Name each place from the left.',
    ));
  }
  const sums = [(4000, 800, 20, 5), (6000, 200, 90, 3)];
  for (var i = 0; i < sums.length; i++) {
    final a = sums[i].$1;
    final b = sums[i].$2;
    final c = sums[i].$3;
    final d = sums[i].$4;
    final ans = a + b + c + d;
    out.add(_numDrill(
      'x4pv${i + 7}',
      Strand.number,
      'Place value to 10,000',
      'A number is made from ${fmtInt(a)} + ${fmtInt(b)} + $c + $d. What is the number?',
      ans,
      [
        'Each part shows the value of one place.',
        '${fmtInt(a)} + ${fmtInt(b)} + $c + $d = ${fmtInt(ans)}.',
        'The number is $ans.',
      ],
      'Add the value of each place.',
    ));
  }
  const largest = [(4821, 4281, 4812), (7350, 7305, 7530)];
  for (var i = 0; i < largest.length; i++) {
    final a = largest[i].$1;
    final b = largest[i].$2;
    final c = largest[i].$3;
    final ans = [a, b, c].reduce((x, y) => x > y ? x : y);
    out.add(_numDrill(
      'x4pv${i + 9}',
      Strand.number,
      'Place value to 10,000',
      'Which is the largest number: ${fmtInt(a)}, ${fmtInt(b)}, or ${fmtInt(c)}? Write the largest number.',
      ans,
      [
        'Compare the thousands first, then the hundreds, then the tens.',
        'The largest value among ${fmtInt(a)}, ${fmtInt(b)}, and ${fmtInt(c)} is ${fmtInt(ans)}.',
        'The largest number is $ans.',
      ],
      'Compare place by place from the left.',
    ));
  }
  const errors = [(5873, 100, 'hundreds', 800, 80), (6209, 1000, 'thousands', 6000, 600)];
  for (var i = 0; i < errors.length; i++) {
    final n = errors[i].$1;
    final place = errors[i].$2;
    final placeName = errors[i].$3;
    final ans = errors[i].$4;
    final wrong = errors[i].$5;
    final digit = (n ~/ place) % 10;
    out.add(_numDrill(
      'x4pv${i + 11}',
      Strand.number,
      'Place value to 10,000',
      'Sam said the digit $digit in ${fmtInt(n)} has the value $wrong. What is its correct value?',
      ans,
      [
        'The digit $digit sits in the $placeName place of ${fmtInt(n)}.',
        'Its value is $digit × $place = $ans.',
        'The correct value is $ans.',
      ],
      'Look at which place the digit sits in.',
    ));
  }
  const diffs = [(4821, 4281), (9012, 6540)];
  for (var i = 0; i < diffs.length; i++) {
    final a = diffs[i].$1;
    final b = diffs[i].$2;
    final ans = a - b;
    out.add(_numDrill(
      'x4pv${i + 13}',
      Strand.number,
      'Place value to 10,000',
      'What is the difference between ${fmtInt(a)} and ${fmtInt(b)}?',
      ans,
      [
        '${fmtInt(a)} is the bigger number.',
        '${fmtInt(a)} $minus ${fmtInt(b)} = ${fmtInt(ans)}.',
        'The difference is $ans.',
      ],
      'Subtract the smaller number from the bigger number.',
    ));
  }
  return out;
}

int _roundedTo(int n, int place) => ((n + place ~/ 2) ~/ place) * place;

List<MathExercise> _xRounding() {
  final out = <MathExercise>[];
  const stories = [('Maya', 347, 100, 'hundred'), ('Ben', 682, 10, 'ten'), ('Zoe', 4893, 100, 'hundred')];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final n = stories[i].$2;
    final place = stories[i].$3;
    final placeName = stories[i].$4;
    final ans = _roundedTo(n, place);
    out.add(_numDrill(
      'x4rnd${i + 1}',
      Strand.number,
      'Rounding whole numbers',
      '$name counted ${fmtInt(n)} beads. Rounded to the nearest $placeName, how many beads is that about?',
      ans,
      [
        'Look at the digit just after the ${placeName}s place in ${fmtInt(n)}.',
        'Use that digit to decide whether to round up or stay.',
        '${fmtInt(n)} rounds to $ans, so that is about $ans beads.',
      ],
      'Look at the digit just after the place you round to.',
    ));
  }
  const which = [(347, 352, 300, 100, 'hundred'), (1250, 1280, 1300, 100, 'hundred'), (7649, 7612, 8000, 1000, 'thousand')];
  for (var i = 0; i < which.length; i++) {
    final a = which[i].$1;
    final b = which[i].$2;
    final target = which[i].$3;
    final place = which[i].$4;
    final placeName = which[i].$5;
    final ans = _roundedTo(a, place) == target ? a : b;
    final other = ans == a ? b : a;
    out.add(_numDrill(
      'x4rnd${i + 4}',
      Strand.number,
      'Rounding whole numbers',
      'One of these numbers rounds to ${fmtInt(target)} to the nearest $placeName: ${fmtInt(a)} and ${fmtInt(b)}. Which number is it? Write that number.',
      ans,
      [
        '${fmtInt(a)} rounds to ${fmtInt(_roundedTo(a, place))} and ${fmtInt(b)} rounds to ${fmtInt(_roundedTo(b, place))}.',
        'Only one of them rounds to ${fmtInt(target)}, and it is not ${fmtInt(other)}.',
        'The number is $ans.',
      ],
      'Round both numbers, then match the target.',
    ));
  }
  const errors = [(956, 100, 'hundred', 900), (5432, 10, 'ten', 5400)];
  for (var i = 0; i < errors.length; i++) {
    final n = errors[i].$1;
    final place = errors[i].$2;
    final placeName = errors[i].$3;
    final wrong = errors[i].$4;
    final ans = _roundedTo(n, place);
    out.add(_numDrill(
      'x4rnd${i + 7}',
      Strand.number,
      'Rounding whole numbers',
      'Sam rounded ${fmtInt(n)} to the nearest $placeName and got ${fmtInt(wrong)}. What is the correct rounded value?',
      ans,
      [
        'Look at the digit just after the ${placeName}s place in ${fmtInt(n)}.',
        'Use that digit to decide whether to round up or stay.',
        '${fmtInt(n)} rounds to $ans, so the correct rounded value is $ans.',
      ],
      'Look at the digit just after the place you round to.',
    ));
  }
  const roundAdd = [(347, 682), (1256, 874)];
  for (var i = 0; i < roundAdd.length; i++) {
    final a = roundAdd[i].$1;
    final b = roundAdd[i].$2;
    final ans = _roundedTo(a, 10) + _roundedTo(b, 10);
    out.add(_numDrill(
      'x4rnd${i + 9}',
      Strand.number,
      'Rounding whole numbers',
      'Round ${fmtInt(a)} and ${fmtInt(b)} to the nearest ten, then add the rounded numbers. What is the total?',
      ans,
      [
        '${fmtInt(a)} rounds to ${_roundedTo(a, 10)} and ${fmtInt(b)} rounds to ${_roundedTo(b, 10)}.',
        '${_roundedTo(a, 10)} + ${_roundedTo(b, 10)} = $ans.',
        'The total is $ans.',
      ],
      'Round each number first, then add.',
    ));
  }
  const dists = [(347,), (682,)];
  for (var i = 0; i < dists.length; i++) {
    final n = dists[i].$1;
    final low = (n ~/ 100) * 100;
    final ans = n - low < low + 100 - n ? n - low : low + 100 - n;
    final near = n - low < low + 100 - n ? low : low + 100;
    out.add(_numDrill(
      'x4rnd${i + 11}',
      Strand.number,
      'Rounding whole numbers',
      'How far is $n from the nearest hundred?',
      ans,
      [
        'The hundreds near $n are $low and ${low + 100}.',
        '$n is closest to $near, and the gap is $ans.',
        'The distance is $ans.',
      ],
      'Compare the number with the hundreds on both sides.',
    ));
  }
  return out;
}

List<MathExercise> _xDecimals() {
  final out = <MathExercise>[];
  const miss = [(325, 465), (140, 605), (480, 750)];
  for (var i = 0; i < miss.length; i++) {
    final a = miss[i].$1;
    final total = miss[i].$2;
    final ans = (total - a) / 100;
    out.add(_decDrill(
      'x4dec${i + 1}',
      'Decimals to hundredths',
      'What decimal added to ${fmtNum(a / 100)} gives ${fmtNum(total / 100)}?',
      ans,
      [
        'Subtract to find the missing part: ${fmtNum(total / 100)} $minus ${fmtNum(a / 100)}.',
        '${fmtNum(total / 100)} $minus ${fmtNum(a / 100)} = ${fmtNum(ans)}.',
        'The missing decimal is ${fmtNum(ans)}.',
      ],
      'Subtract the part you know from the total.',
    ));
  }
  const storyAdd = [('Maya', 215, 365), ('Ben', 480, 275)];
  for (var i = 0; i < storyAdd.length; i++) {
    final name = storyAdd[i].$1;
    final a = storyAdd[i].$2;
    final b = storyAdd[i].$3;
    final ans = (a + b) / 100;
    out.add(_decDrill(
      'x4dec${i + 4}',
      'Decimals to hundredths',
      '$name ran ${fmtNum(a / 100)} kilometres in the morning and ${fmtNum(b / 100)} kilometres in the afternoon. How many kilometres did $name run in all?',
      ans,
      [
        'Line the decimal points up so tenths are under tenths.',
        '${fmtNum(a / 100)} + ${fmtNum(b / 100)} = ${fmtNum(ans)}.',
        '$name ran ${fmtNum(ans)} kilometres in all.',
      ],
      'Add the two distances like decimals.',
    ));
  }
  const errors = [(325, 140, true), (605, 320, false)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final isAdd = errors[i].$3;
    final result = isAdd ? a + b : a - b;
    final ans = result / 100;
    final wrong = (result + 10) / 100;
    out.add(_decDrill(
      'x4dec${i + 6}',
      'Decimals to hundredths',
      isAdd
          ? 'Sam said ${fmtNum(a / 100)} + ${fmtNum(b / 100)} = ${fmtNum(wrong)}. What is the correct sum?'
          : 'Sam said ${fmtNum(a / 100)} $minus ${fmtNum(b / 100)} = ${fmtNum(wrong)}. What is the correct difference?',
      ans,
      [
        'Line the decimal points up so tenths are under tenths and hundredths are under hundredths.',
        isAdd
            ? '${fmtNum(a / 100)} + ${fmtNum(b / 100)} = ${fmtNum(ans)}.'
            : '${fmtNum(a / 100)} $minus ${fmtNum(b / 100)} = ${fmtNum(ans)}.',
        isAdd ? 'The correct sum is ${fmtNum(ans)}.' : 'The correct difference is ${fmtNum(ans)}.',
      ],
      'Line the decimal points up first.',
    ));
  }
  const largestDec = [(247, 274, 242), (609, 690, 619)];
  for (var i = 0; i < largestDec.length; i++) {
    final vals = [largestDec[i].$1, largestDec[i].$2, largestDec[i].$3];
    final maxV = vals.reduce((x, y) => x > y ? x : y);
    final ans = maxV / 100;
    out.add(_decDrill(
      'x4dec${i + 8}',
      'Decimals to hundredths',
      'Which decimal is largest: ${fmtNum(vals[0] / 100)}, ${fmtNum(vals[1] / 100)}, or ${fmtNum(vals[2] / 100)}? Write the largest decimal.',
      ans,
      [
        'Compare the ones, then the tenths, then the hundredths.',
        'The biggest value among the three decimals is ${fmtNum(ans)}.',
        'The largest decimal is ${fmtNum(ans)}.',
      ],
      'Compare place by place from the left.',
    ));
  }
  const hundredths = [47, 9, 135];
  for (var i = 0; i < hundredths.length; i++) {
    final k = hundredths[i];
    final ans = k / 100;
    out.add(_decDrill(
      'x4dec${i + 10}',
      'Decimals to hundredths',
      'Write $k hundredths as a decimal.',
      ans,
      [
        'Hundredths go in the second place after the decimal point, spilling into tenths when there are ten or more.',
        '$k hundredths is ${fmtNum(ans)} as a decimal.',
        'The decimal is ${fmtNum(ans)}.',
      ],
      'Count how many hundredths fit in the tenths place.',
    ));
  }
  const storySub = [('Ava', 750, 485), ('Noah', 920, 675)];
  for (var i = 0; i < storySub.length; i++) {
    final name = storySub[i].$1;
    final a = storySub[i].$2;
    final b = storySub[i].$3;
    final ans = (a - b) / 100;
    out.add(_decDrill(
      'x4dec${i + 13}',
      'Decimals to hundredths',
      '$name had a rope ${fmtNum(a / 100)} metres long and cut off ${fmtNum(b / 100)} metres. How many metres of rope are left?',
      ans,
      [
        'Line the decimal points up so tenths are under tenths.',
        '${fmtNum(a / 100)} $minus ${fmtNum(b / 100)} = ${fmtNum(ans)}.',
        'There are ${fmtNum(ans)} metres of rope left.',
      ],
      'Subtract the part cut off from the whole rope.',
    ));
  }
  return out;
}

List<MathExercise> _xEquiv() {
  final out = <MathExercise>[];
  const missBottom = [(1, 2, 4), (2, 3, 3), (3, 5, 2), (1, 4, 5)];
  for (var i = 0; i < missBottom.length; i++) {
    final n = missBottom[i].$1;
    final d = missBottom[i].$2;
    final k = missBottom[i].$3;
    final ans = d * k;
    out.add(_choiceDrill(
      'x4ef${i + 1}',
      Strand.number,
      'Equivalent fractions',
      '$n/$d = ${n * k}/?. What number goes on the bottom?',
      '$ans',
      ans.toDouble(),
      ['${ans + 1}', '${ans + 2 + d}', '${ans * 2}'],
      [
        'The top was multiplied by $k, since $n × $k = ${n * k}.',
        'Multiply the bottom by $k as well: $d × $k = $ans.',
        'The missing bottom number is $ans.',
      ],
      'The top tells you what to multiply by.',
    ));
  }
  const simplify = [(6, 8), (4, 6), (9, 12)];
  for (var i = 0; i < simplify.length; i++) {
    final n = simplify[i].$1;
    final d = simplify[i].$2;
    final ansText = fracStr(n, d);
    out.add(_fracDrill(
      'x4ef${i + 5}',
      'Equivalent fractions',
      'Which fraction in lowest terms is equal to $n/$d?',
      n,
      d,
      [fracStr(n, d + 4), fracStr(n + 1, d), fracStr(n, d + 2)],
      [
        'Divide the top and the bottom by ${gcd(n, d)}, the biggest number that divides both.',
        '$n ÷ ${gcd(n, d)} = ${n ~/ gcd(n, d)} and $d ÷ ${gcd(n, d)} = ${d ~/ gcd(n, d)}.',
        'In lowest terms, $n/$d is $ansText.',
      ],
      'Divide the top and the bottom by the same number.',
    ));
  }
  const stories = [('Maya', 1, 2, 2), ('Ben', 2, 3, 3), ('Zoe', 3, 4, 3)];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final n = stories[i].$2;
    final d = stories[i].$3;
    final k = stories[i].$4;
    final ansText = '${n * k}/${d * k}';
    out.add(_choiceDrill(
      'x4ef${i + 8}',
      Strand.number,
      'Equivalent fractions',
      '$name ate $n/$d of a pizza. Which fraction shows the same amount of pizza?',
      ansText,
      n / d,
      ['${n + k}/${d + k}', '${n * k}/$d', '$n/${d * k}'],
      [
        'Multiply the top and the bottom by the same number, $k.',
        '$n × $k = ${n * k}, and $d × $k = ${d * k}.',
        'The same amount of pizza is $ansText.',
      ],
      'Do the same thing to the top and the bottom.',
    ));
  }
  const errors = [(1, 3, 3), (2, 5, 2), (3, 4, 2)];
  for (var i = 0; i < errors.length; i++) {
    final n = errors[i].$1;
    final d = errors[i].$2;
    final k = errors[i].$3;
    final wrong = '${n + k}/${d + k}';
    final ansText = '${n * k}/${d * k}';
    out.add(_choiceDrill(
      'x4ef${i + 11}',
      Strand.number,
      'Equivalent fractions',
      'Sam said $n/$d is equivalent to $wrong. Which fraction really is equivalent to $n/$d?',
      ansText,
      n / d,
      [wrong, '${n * k}/$d', '$n/${d * k}'],
      [
        'Adding the same number to the top and the bottom does not keep the value. Multiply instead, by $k.',
        '$n × $k = ${n * k}, and $d × $k = ${d * k}.',
        'The fraction equivalent to $n/$d is $ansText.',
      ],
      'Multiply the top and the bottom, do not add.',
    ));
  }
  return out;
}

List<MathExercise> _xCompareFrac() {
  final out = <MathExercise>[];
  const half = [(3, 5, 2, 5), (5, 8, 3, 8), (4, 7, 3, 7)];
  for (var i = 0; i < half.length; i++) {
    final a = half[i].$1;
    final b = half[i].$2;
    final c = half[i].$3;
    final d = half[i].$4;
    final bigN = a * d > c * b ? a : c;
    final bigD = a * d > c * b ? b : d;
    final ansText = '$bigN/$bigD';
    final smallText = a * d > c * b ? '$c/$d' : '$a/$b';
    out.add(_fracDrill(
      'x4cf${i + 1}',
      'Comparing fractions',
      'Which fraction is greater than one half, $a/$b or $c/$d?',
      bigN,
      bigD,
      [smallText, 'They are equal', 'Neither one'],
      [
        'One half of $b parts is ${b / 2} parts, and one half of $d parts is ${d / 2} parts.',
        'Compare each top with half of its bottom.',
        'The fraction greater than one half is $ansText.',
      ],
      'Check each fraction against one half of its whole.',
    ));
  }
  const middle = [(1, 4, 1, 2, 3, 4), (2, 6, 3, 6, 5, 6), (1, 5, 3, 5, 4, 5)];
  for (var i = 0; i < middle.length; i++) {
    final a = middle[i].$1;
    final b = middle[i].$2;
    final c = middle[i].$3;
    final d = middle[i].$4;
    final e = middle[i].$5;
    final f = middle[i].$6;
    final ansText = '$c/$d';
    out.add(_choiceDrill(
      'x4cf${i + 4}',
      Strand.number,
      'Comparing fractions',
      'Three fractions are $a/$b, $c/$d, and $e/$f. Which fraction is in the middle when they are ordered from smallest to largest?',
      ansText,
      c / d,
      ['$a/$b', '$e/$f', 'They are equal'],
      [
        'Give all three fractions the same bottom and compare the tops.',
        'In order they are $a/$b, then $c/$d, then $e/$f.',
        'The fraction in the middle is $ansText.',
      ],
      'Order the fractions, then pick the one in the middle.',
    ));
  }
  const stories = [('Maya', 3, 5, 'Ben', 2, 5), ('Ava', 5, 8, 'Zoe', 3, 8), ('Liam', 2, 3, 'Noah', 1, 3)];
  for (var i = 0; i < stories.length; i++) {
    final n1 = stories[i].$1;
    final a = stories[i].$2;
    final b = stories[i].$3;
    final n2 = stories[i].$4;
    final c = stories[i].$5;
    final d = stories[i].$6;
    final bigN = a * d > c * b ? a : c;
    final bigD = a * d > c * b ? b : d;
    final ansText = '$bigN/$bigD';
    final smallText = a * d > c * b ? '$c/$d' : '$a/$b';
    out.add(_fracDrill(
      'x4cf${i + 7}',
      'Comparing fractions',
      '$n1 ate $a/$b of a cake and $n2 ate $c/$d of the same cake. Which fraction is the larger amount eaten?',
      bigN,
      bigD,
      [smallText, 'They are equal', 'Neither one'],
      [
        'Give both fractions the same bottom: ${b * d}.',
        '$a/$b becomes ${a * d}/${b * d}, and $c/$d becomes ${c * b}/${b * d}.',
        'The larger amount eaten is $ansText.',
      ],
      'Make the bottoms the same, then compare the tops.',
    ));
  }
  const errors = [(1, 3, 1, 2), (3, 4, 2, 3), (2, 5, 3, 5)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final c = errors[i].$3;
    final d = errors[i].$4;
    final bigN = a * d > c * b ? a : c;
    final bigD = a * d > c * b ? b : d;
    final ansText = '$bigN/$bigD';
    final smallText = a * d > c * b ? '$c/$d' : '$a/$b';
    out.add(_fracDrill(
      'x4cf${i + 10}',
      'Comparing fractions',
      'Sam said $smallText is bigger than $ansText. Which fraction is really bigger?',
      bigN,
      bigD,
      [smallText, 'They are equal', 'Neither one'],
      [
        'Give both fractions the same bottom: ${b * d}.',
        '$a/$b becomes ${a * d}/${b * d}, and $c/$d becomes ${c * b}/${b * d}.',
        'The fraction that is really bigger is $ansText.',
      ],
      'Make the bottoms the same, then compare the tops.',
    ));
  }
  const closest = [(7, 8, 3, 4), (5, 6, 4, 5)];
  for (var i = 0; i < closest.length; i++) {
    final a = closest[i].$1;
    final b = closest[i].$2;
    final c = closest[i].$3;
    final d = closest[i].$4;
    final gapA = b - a;
    final gapB = d - c;
    final closeN = gapA * d < gapB * b ? a : c;
    final closeD = gapA * d < gapB * b ? b : d;
    final ansText = '$closeN/$closeD';
    final farText = gapA * d < gapB * b ? '$c/$d' : '$a/$b';
    out.add(_fracDrill(
      'x4cf${i + 13}',
      'Comparing fractions',
      'Which fraction is closer to 1, $a/$b or $c/$d?',
      closeN,
      closeD,
      [farText, 'They are equal', 'Neither one'],
      [
        '$a/$b is $gapA part away from a whole, out of $b parts.',
        '$c/$d is $gapB parts away from a whole, out of $d parts. Compare the gaps with the same bottom.',
        'The fraction closer to 1 is $ansText.',
      ],
      'Look at how much each fraction needs to reach a whole.',
    ));
  }
  return out;
}

List<MathExercise> _xFracLike() {
  final out = <MathExercise>[];
  const missTop = [(1, 4, 3), (2, 5, 4), (3, 8, 6)];
  for (var i = 0; i < missTop.length; i++) {
    final a = missTop[i].$1;
    final d = missTop[i].$2;
    final total = missTop[i].$3;
    final ans = total - a;
    out.add(_choiceDrill(
      'x4fl${i + 1}',
      Strand.number,
      'Fractions with like denominators',
      '$a/$d + ?/$d = $total/$d. What number goes on top of the missing fraction?',
      '$ans',
      ans / d,
      ['${ans + 1}', ans > 1 ? '${ans - 1}' : '${ans + 2}', '${total + 1}'],
      [
        'When the bottoms match, the tops add to the total top.',
        '$total $minus $a = $ans.',
        'The missing top number is $ans.',
      ],
      'Work backwards from the total top.',
    ));
  }
  const storyAdd = [('Maya', 2, 6, 3), ('Ben', 1, 8, 4)];
  for (var i = 0; i < storyAdd.length; i++) {
    final name = storyAdd[i].$1;
    final a = storyAdd[i].$2;
    final d = storyAdd[i].$3;
    final b = storyAdd[i].$4;
    final ansText = fracStr(a + b, d);
    out.add(_fracDrill(
      'x4fl${i + 4}',
      'Fractions with like denominators',
      '$name ate $a/$d of a melon in the morning and $b/$d of the same melon later. How much melon did $name eat in all?',
      a + b,
      d,
      [fracStr(a + b + 1, d), fracStr(a + b, d * 2), fracStr(b, d)],
      [
        'When the bottoms match, add the tops only.',
        '$a + $b = ${a + b}, and the bottom stays $d.',
        'In all, $name ate $ansText of the melon.',
      ],
      'Only the top number changes.',
    ));
  }
  const storySub = [('Ava', 7, 8, 3), ('Zoe', 5, 6, 2)];
  for (var i = 0; i < storySub.length; i++) {
    final name = storySub[i].$1;
    final a = storySub[i].$2;
    final d = storySub[i].$3;
    final b = storySub[i].$4;
    final ansText = fracStr(a - b, d);
    out.add(_fracDrill(
      'x4fl${i + 6}',
      'Fractions with like denominators',
      '$name had $a/$d of a litre of juice and drank $b/$d of a litre. How much juice is left?',
      a - b,
      d,
      [fracStr(a - b + 1, d), fracStr(a - b, d * 2), fracStr(a, d)],
      [
        'When the bottoms match, subtract the tops only.',
        '$a $minus $b = ${a - b}, and the bottom stays $d.',
        'The juice left is $ansText of a litre.',
      ],
      'Only the top number changes.',
    ));
  }
  const errors = [(1, 2, 4), (2, 3, 5), (3, 1, 8)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final b = errors[i].$2;
    final d = errors[i].$3;
    final wrong = fracStr(a + b, d * 2);
    final ansText = fracStr(a + b, d);
    out.add(_fracDrill(
      'x4fl${i + 8}',
      'Fractions with like denominators',
      'Sam said $a/$d + $b/$d = $wrong. What is the correct sum?',
      a + b,
      d,
      [wrong, fracStr(a + b + 1, d), fracStr(a + b + 2, d)],
      [
        'When the bottoms match, add the tops only and keep the bottom.',
        '$a + $b = ${a + b}, and the bottom stays $d.',
        'The correct sum is $ansText.',
      ],
      'The bottom does not change when it already matches.',
    ));
  }
  const taken = [(7, 3, 8), (9, 4, 10)];
  for (var i = 0; i < taken.length; i++) {
    final a = taken[i].$1;
    final c = taken[i].$2;
    final d = taken[i].$3;
    final ansText = fracStr(a - c, d);
    out.add(_fracDrill(
      'x4fl${i + 11}',
      'Fractions with like denominators',
      '$a/$d minus a fraction gives $c/$d. What fraction was taken away?',
      a - c,
      d,
      [fracStr(a - c + 1, d), fracStr(a - c, d * 2), fracStr(c, d)],
      [
        'When the bottoms match, subtract the tops to find the part taken away.',
        '$a $minus $c = ${a - c}, and the bottom stays $d.',
        'The fraction taken away is $ansText.',
      ],
      'Work backwards from the amount left.',
    ));
  }
  const oneMinus = [(3, 8), (2, 5)];
  for (var i = 0; i < oneMinus.length; i++) {
    final a = oneMinus[i].$1;
    final d = oneMinus[i].$2;
    final ansText = fracStr(d - a, d);
    out.add(_fracDrill(
      'x4fl${i + 13}',
      'Fractions with like denominators',
      'What is 1 $minus $a/$d?',
      d - a,
      d,
      [fracStr(d - a + 1, d), fracStr(d - a, d * 2), fracStr(a, d)],
      [
        'Write 1 as $d/$d so the bottoms match.',
        '$d $minus $a = ${d - a}, and the bottom stays $d.',
        'The answer is $ansText.',
      ],
      'Turn the whole into a fraction with the same bottom.',
    ));
  }
  return out;
}

List<MathExercise> _xPatterns() {
  final out = <MathExercise>[];
  const missing = [(3, 4), (5, 6), (40, -5)];
  for (var i = 0; i < missing.length; i++) {
    final start = missing[i].$1;
    final change = missing[i].$2;
    final terms = List.generate(5, (k) => start + change * k);
    final ans = terms[2];
    out.add(_numDrill(
      'x4pat${i + 1}',
      Strand.algebra,
      'Growing and shrinking patterns',
      'What number is missing from this pattern? ${terms[0]}, ${terms[1]}, ?, ${terms[3]}, ${terms[4]}',
      ans,
      [
        change > 0
            ? 'Each number grows by $change.'
            : 'Each number shrinks by ${change.abs()}.',
        change > 0
            ? '${terms[1]} + $change = $ans.'
            : '${terms[1]} $minus ${change.abs()} = $ans.',
        'The missing number is $ans.',
      ],
      'Find how much each number changes by.',
    ));
  }
  const stories = [('Maya', 5, 4, 4), ('Ben', 10, 5, 5), ('Zoe', 50, -6, 4)];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final start = stories[i].$2;
    final change = stories[i].$3;
    final week = stories[i].$4;
    final ans = start + change * (week - 1);
    out.add(_numDrill(
      'x4pat${i + 4}',
      Strand.algebra,
      'Growing and shrinking patterns',
      change > 0
          ? '$name had $start points in week 1 and gains $change points every week after that. How many points does $name have in week $week?'
          : '$name had $start points in week 1 and loses ${change.abs()} points every week after that. How many points does $name have in week $week?',
      ans,
      [
        'Start at $start. The change is used ${week - 1} times to reach week $week.',
        change > 0
            ? '$start + $change × ${week - 1} = $ans.'
            : '$start $minus ${change.abs()} × ${week - 1} = $ans.',
        'In week $week, $name has $ans points.',
      ],
      'Count how many changes happen after week 1.',
    ));
  }
  const errors = [(4, 3, 5), (7, 5, 6)];
  for (var i = 0; i < errors.length; i++) {
    final start = errors[i].$1;
    final change = errors[i].$2;
    final term = errors[i].$3;
    final ans = start + change * (term - 1);
    final wrong = ans + change;
    out.add(_numDrill(
      'x4pat${i + 7}',
      Strand.algebra,
      'Growing and shrinking patterns',
      'A pattern starts at $start and the rule is add $change each time. Sam said the ${ordinal(term)} term is $wrong. What is the ${ordinal(term)} term really?',
      ans,
      [
        'Start at $start. The rule is used ${term - 1} times to reach the ${ordinal(term)} term.',
        '$start + $change × ${term - 1} = $ans.',
        'The ${ordinal(term)} term really is $ans.',
      ],
      'Count how many steps it takes to reach that term.',
    ));
  }
  const rules = [(3, 4, true), (5, 6, true), (40, -5, false), (96, -8, false)];
  for (var i = 0; i < rules.length; i++) {
    final start = rules[i].$1;
    final change = rules[i].$2;
    final growing = rules[i].$3;
    final terms = List.generate(4, (k) => start + change * k);
    final ans = change.abs();
    out.add(_numDrill(
      'x4pat${i + 9}',
      Strand.algebra,
      'Growing and shrinking patterns',
      growing
          ? 'By how much does each number grow in this pattern? ${terms.join(', ')}'
          : 'By how much does each number shrink in this pattern? ${terms.join(', ')}',
      ans,
      [
        growing
            ? 'Compare two neighbours: ${terms[1]} $minus ${terms[0]} = $ans.'
            : 'Compare two neighbours: ${terms[0]} $minus ${terms[1]} = $ans.',
        growing
            ? 'Each number grows by $ans.'
            : 'Each number shrinks by $ans, so the amount is $ans.',
      ],
      'Compare two numbers that sit side by side.',
    ));
  }
  const reverse = [(4, 13), (-5, 30)];
  for (var i = 0; i < reverse.length; i++) {
    final change = reverse[i].$1;
    final second = reverse[i].$2;
    final ans = second - change;
    out.add(_numDrill(
      'x4pat${i + 13}',
      Strand.algebra,
      'Growing and shrinking patterns',
      change > 0
          ? 'A pattern adds $change each time. The second term is $second. What is the first term?'
          : 'A pattern subtracts ${change.abs()} each time. The second term is $second. What is the first term?',
      ans,
      [
        change > 0
            ? 'Undo the addition: $second $minus $change = $ans.'
            : 'Undo the subtraction: $second + ${change.abs()} = $ans.',
        'The first term is $ans.',
      ],
      'Work backwards from the second term.',
    ));
  }
  return out;
}

List<MathExercise> _xEquations() {
  final out = <MathExercise>[];
  const swappedAdd = [(7, 8), (9, 13)];
  for (var i = 0; i < swappedAdd.length; i++) {
    final a = swappedAdd[i].$1;
    final x = swappedAdd[i].$2;
    out.add(_numDrill(
      'x4eq${i + 1}',
      Strand.algebra,
      'One step equations',
      'Solve for x. $a + x = ${a + x}',
      x,
      [
        'Undo the addition by subtracting $a from both sides.',
        'x = ${a + x} $minus $a.',
        'x = $x.',
      ],
      'Do the opposite operation to both sides.',
    ));
  }
  const swappedSub = [(22, 11), (30, 17)];
  for (var i = 0; i < swappedSub.length; i++) {
    final total = swappedSub[i].$1;
    final diff = swappedSub[i].$2;
    final x = total - diff;
    out.add(_numDrill(
      'x4eq${i + 3}',
      Strand.algebra,
      'One step equations',
      'Solve for x. $total $minus x = $diff',
      x,
      [
        'The part taken away is the total minus what is left.',
        'x = $total $minus $diff.',
        'x = $x.',
      ],
      'Compare the total with what is left.',
    ));
  }
  const stories = [('Maya', 8, 23), ('Ben', 15, 34), ('Zoe', 6, 19)];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final added = stories[i].$2;
    final total = stories[i].$3;
    final ans = total - added;
    out.add(_numDrill(
      'x4eq${i + 5}',
      Strand.algebra,
      'One step equations',
      '$name had some marbles. After buying $added more marbles, $name has $total marbles. How many marbles did $name start with?',
      ans,
      [
        'The starting amount plus $added equals $total.',
        'Undo the addition: $total $minus $added = $ans.',
        '$name started with $ans marbles.',
      ],
      'Work backwards from the total.',
    ));
  }
  const errors = [(6, 7), (4, 9)];
  for (var i = 0; i < errors.length; i++) {
    final a = errors[i].$1;
    final x = errors[i].$2;
    final wrong = x + 1;
    out.add(_numDrill(
      'x4eq${i + 8}',
      Strand.algebra,
      'One step equations',
      'Sam said x = $wrong solves $a × x = ${a * x}. What is the correct value of x?',
      x,
      [
        'Undo the multiplication by dividing both sides by $a.',
        'x = ${a * x} ÷ $a.',
        'x = $x.',
      ],
      'Do the opposite operation to both sides.',
    ));
  }
  const swappedMult = [(7, 6), (12, 5)];
  for (var i = 0; i < swappedMult.length; i++) {
    final x = swappedMult[i].$1;
    final a = swappedMult[i].$2;
    out.add(_numDrill(
      'x4eq${i + 10}',
      Strand.algebra,
      'One step equations',
      'Solve for x. x × $a = ${x * a}',
      x,
      [
        'Undo the multiplication by dividing both sides by $a.',
        'x = ${x * a} ÷ $a.',
        'x = $x.',
      ],
      'Do the opposite operation to both sides.',
    ));
  }
  return out;
}

List<MathExercise> _xGraphs() {
  final out = <MathExercise>[];
  const picto = [
    ('Maya', 5, 2),
    ('Ben', 3, 2),
    ('Zoe', 7, 2),
    ('Liam', 4, 2),
  ];
  final pictoQs = <(String, int, List<String>)>[
    (
      'How many books did Maya read?',
      picto[0].$2 * picto[0].$3,
      [
        'Each picture stands for ${picto[0].$3} books, and Maya has ${picto[0].$2} pictures.',
        '${picto[0].$2} × ${picto[0].$3} = ${picto[0].$2 * picto[0].$3}.',
        'Maya read ${picto[0].$2 * picto[0].$3} books.',
      ],
    ),
    (
      'How many books did Zoe and Liam read together?',
      picto[2].$2 * picto[2].$3 + picto[3].$2 * picto[3].$3,
      [
        'Zoe read ${picto[2].$2 * picto[2].$3} books and Liam read ${picto[3].$2 * picto[3].$3} books.',
        '${picto[2].$2 * picto[2].$3} + ${picto[3].$2 * picto[3].$3} = ${picto[2].$2 * picto[2].$3 + picto[3].$2 * picto[3].$3}.',
        'Together they read ${picto[2].$2 * picto[2].$3 + picto[3].$2 * picto[3].$3} books.',
      ],
    ),
    (
      'How many more books did Zoe read than Ben?',
      picto[2].$2 * picto[2].$3 - picto[1].$2 * picto[1].$3,
      [
        'Zoe read ${picto[2].$2 * picto[2].$3} books and Ben read ${picto[1].$2 * picto[1].$3} books.',
        '${picto[2].$2 * picto[2].$3} $minus ${picto[1].$2 * picto[1].$3} = ${picto[2].$2 * picto[2].$3 - picto[1].$2 * picto[1].$3}.',
        'Zoe read ${picto[2].$2 * picto[2].$3 - picto[1].$2 * picto[1].$3} more books.',
      ],
    ),
    (
      'How many books were read in all?',
      38,
      [
        'The readers read 10, 6, 14, and 8 books.',
        '10 + 6 + 14 + 8 = 38.',
        'In all, 38 books were read.',
      ],
    ),
  ];
  for (var i = 0; i < pictoQs.length; i++) {
    out.add(_numDrill(
      'x4gr${i + 1}',
      Strand.data,
      'Reading graphs and tables',
      'A pictograph shows books read, and each picture stands for 2 books. Maya has 5 pictures, Ben has 3 pictures, Zoe has 7 pictures, and Liam has 4 pictures. ${pictoQs[i].$1}',
      pictoQs[i].$2,
      pictoQs[i].$3,
      'Multiply the pictures by the value of each picture first.',
    ));
  }
  const sportIntro = 'Votes for a favourite sport: soccer 12, hockey 9, dance 6, swimming 9.';
  const sportVals = [12, 9, 6, 9];
  final sportQs = <(String, int, List<String>)>[
    (
      'How many more votes did soccer get than dance?',
      sportVals[0] - sportVals[2],
      [
        'Soccer got ${sportVals[0]} votes and dance got ${sportVals[2]} votes.',
        '${sportVals[0]} $minus ${sportVals[2]} = ${sportVals[0] - sportVals[2]}.',
        'Soccer got ${sportVals[0] - sportVals[2]} more votes.',
      ],
    ),
    (
      'How many votes did hockey and swimming get together?',
      sportVals[1] + sportVals[3],
      [
        'Hockey got ${sportVals[1]} votes and swimming got ${sportVals[3]} votes.',
        '${sportVals[1]} + ${sportVals[3]} = ${sportVals[1] + sportVals[3]}.',
        'Together they got ${sportVals[1] + sportVals[3]} votes.',
      ],
    ),
    (
      'How many votes were cast in all?',
      36,
      [
        'Add all the values: ${sportVals.join(' + ')}.',
        'The sum is 36.',
        'In all, 36 votes were cast.',
      ],
    ),
    (
      'How many fewer votes did dance get than hockey?',
      sportVals[1] - sportVals[2],
      [
        'Hockey got ${sportVals[1]} votes and dance got ${sportVals[2]} votes.',
        '${sportVals[1]} $minus ${sportVals[2]} = ${sportVals[1] - sportVals[2]}.',
        'Dance got ${sportVals[1] - sportVals[2]} fewer votes.',
      ],
    ),
  ];
  for (var i = 0; i < sportQs.length; i++) {
    out.add(_numDrill(
      'x4gr${i + 5}',
      Strand.data,
      'Reading graphs and tables',
      'A tally table shows this data. $sportIntro ${sportQs[i].$1}',
      sportQs[i].$2,
      sportQs[i].$3,
      'Read each value from the data first.',
    ));
  }
  const busIntro = 'Bus trips each day: Monday 14, Tuesday 11, Wednesday 17, Thursday 11.';
  const busVals = [14, 11, 17, 11];
  final busQs = <(String, int, List<String>)>[
    (
      'By how many trips did the count grow from Monday to Wednesday?',
      busVals[2] - busVals[0],
      [
        'Monday had ${busVals[0]} trips and Wednesday had ${busVals[2]} trips.',
        '${busVals[2]} $minus ${busVals[0]} = ${busVals[2] - busVals[0]}.',
        'The count grew by ${busVals[2] - busVals[0]} trips.',
      ],
    ),
    (
      'How many trips were made on Tuesday and Thursday together?',
      busVals[1] + busVals[3],
      [
        'Tuesday had ${busVals[1]} trips and Thursday had ${busVals[3]} trips.',
        '${busVals[1]} + ${busVals[3]} = ${busVals[1] + busVals[3]}.',
        'Together there were ${busVals[1] + busVals[3]} trips.',
      ],
    ),
    (
      'How many trips were made in all over the four days?',
      53,
      [
        'Add all the values: ${busVals.join(' + ')}.',
        'The sum is 53.',
        'In all, 53 trips were made.',
      ],
    ),
  ];
  for (var i = 0; i < busQs.length; i++) {
    out.add(_numDrill(
      'x4gr${i + 9}',
      Strand.data,
      'Reading graphs and tables',
      'A line graph shows this data. $busIntro ${busQs[i].$1}',
      busQs[i].$2,
      busQs[i].$3,
      'Read each value from the data first.',
    ));
  }
  return out;
}

List<MathExercise> _xMean() {
  final out = <MathExercise>[];
  const missingMean = [
    ([4, 6, 8], 7),
    ([10, 20, 30], 25),
    ([5, 5, 10], 10),
    ([12, 8, 10], 11),
  ];
  for (var i = 0; i < missingMean.length; i++) {
    final known = missingMean[i].$1;
    final mean = missingMean[i].$2;
    final sumKnown = known.fold<int>(0, (s, e) => s + e);
    final ans = mean * 4 - sumKnown;
    out.add(_numDrill(
      'x4mean${i + 1}',
      Strand.data,
      'Finding the mean',
      'The mean of four numbers is $mean. Three of the numbers are ${known.join(', ')}. What is the fourth number?',
      ans,
      [
        'Four numbers with a mean of $mean have a total of $mean × 4 = ${mean * 4}.',
        'The three known numbers add to $sumKnown, so the fourth number is ${mean * 4} $minus $sumKnown = $ans.',
        'The fourth number is $ans.',
      ],
      'Find the total first, then take away the known numbers.',
    ));
  }
  const sumFromMean = [(6, 4), (15, 5), (9, 3)];
  for (var i = 0; i < sumFromMean.length; i++) {
    final mean = sumFromMean[i].$1;
    final count = sumFromMean[i].$2;
    final ans = mean * count;
    out.add(_numDrill(
      'x4mean${i + 5}',
      Strand.data,
      'Finding the mean',
      'The mean of $count numbers is $mean. What is the sum of the numbers?',
      ans,
      [
        'The mean is the total divided by how many numbers there are, so the total is the mean times the count.',
        '$mean × $count = $ans.',
        'The sum of the numbers is $ans.',
      ],
      'Multiply the mean by how many numbers there are.',
    ));
  }
  const stories = [
    ('Maya', [6, 8, 10, 8]),
    ('Ben', [12, 16, 14, 18]),
    ('Zoe', [20, 10, 30, 20]),
  ];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final values = stories[i].$2;
    final sum = values.fold<int>(0, (s, e) => s + e);
    final ans = sum ~/ values.length;
    out.add(_numDrill(
      'x4mean${i + 8}',
      Strand.data,
      'Finding the mean',
      '$name scored ${values.join(', ')} points in four games. What is the mean score per game?',
      ans,
      [
        'Add all the scores: ${values.join(' + ')} = $sum.',
        'There are ${values.length} games, so divide: $sum ÷ ${values.length} = $ans.',
        'The mean score per game is $ans.',
      ],
      'Add them all, then divide by how many there are.',
    ));
  }
  const errorSets = [
    [4, 6, 8, 6],
    [10, 20, 30, 40],
  ];
  for (var i = 0; i < errorSets.length; i++) {
    final values = errorSets[i];
    final sum = values.fold<int>(0, (s, e) => s + e);
    final ans = sum ~/ values.length;
    final wrong = ans + 1;
    out.add(_numDrill(
      'x4mean${i + 11}',
      Strand.data,
      'Finding the mean',
      'Sam said the mean of ${values.join(', ')} is $wrong. What is the correct mean?',
      ans,
      [
        'Add all the numbers: ${values.join(' + ')} = $sum.',
        'There are ${values.length} numbers, so divide: $sum ÷ ${values.length} = $ans.',
        'The correct mean is $ans.',
      ],
      'Add them all, then divide by how many there are.',
    ));
  }
  const threeSets = [
    [6, 9, 12],
    [14, 20, 17],
  ];
  for (var i = 0; i < threeSets.length; i++) {
    final values = threeSets[i];
    final sum = values.fold<int>(0, (s, e) => s + e);
    final ans = sum ~/ values.length;
    out.add(_numDrill(
      'x4mean${i + 13}',
      Strand.data,
      'Finding the mean',
      'What is the mean of these numbers? ${values.join(', ')}',
      ans,
      [
        'Add all the numbers: ${values.join(' + ')} = $sum.',
        'There are ${values.length} numbers, so divide: $sum ÷ ${values.length} = $ans.',
        'The mean is $ans.',
      ],
      'Add them all, then divide by how many there are.',
    ));
  }
  const sixSet = [5, 10, 15, 20, 25, 15];
  final sixSum = sixSet.fold<int>(0, (s, e) => s + e);
  final sixAns = sixSum ~/ sixSet.length;
  out.add(_numDrill(
    'x4mean15',
    Strand.data,
    'Finding the mean',
    'What is the mean of these numbers? ${sixSet.join(', ')}',
    sixAns,
    [
      'Add all the numbers: ${sixSet.join(' + ')} = $sixSum.',
      'There are ${sixSet.length} numbers, so divide: $sixSum ÷ ${sixSet.length} = $sixAns.',
      'The mean is $sixAns.',
    ],
    'Add them all, then divide by how many there are.',
  ));
  return out;
}

List<MathExercise> _xProbability() {
  final out = <MathExercise>[];
  const notItems = [
    ('A bag has 3 red marbles and 5 blue marbles. What is the probability of not picking a red marble?', 3, 8),
    ('A spinner has 8 equal parts and 2 of them are orange. What is the probability of not landing on orange?', 2, 8),
    ('A jar has 4 black pens and 2 blue pens. What is the probability of not picking a black pen?', 4, 6),
    ('A bag has 1 gold coin and 3 silver coins. What is the probability of not picking the gold coin?', 1, 4),
    ('A spinner has 6 equal parts and 5 of them are green. What is the probability of not landing on green?', 5, 6),
  ];
  for (var i = 0; i < notItems.length; i++) {
    final wanted = notItems[i].$2;
    final total = notItems[i].$3;
    final ansText = fracStr(total - wanted, total);
    out.add(_fracDrill(
      'x4prob${i + 1}',
      'Probability',
      notItems[i].$1,
      total - wanted,
      total,
      [
        fracStr(wanted, total),
        fracStr(total - wanted + 1, total),
        fracStr(total - wanted, total + 1),
      ],
      [
        'Not picking the named outcome leaves $total $minus $wanted = ${total - wanted} other outcomes.',
        'There are ${total - wanted} other outcomes out of $total outcomes in all.',
        'In lowest terms, the probability is $ansText.',
      ],
      'Count the outcomes that are not the named one.',
      strand: Strand.data,
    ));
  }
  const wordItems = [
    ('A bag has only blue marbles. What word describes the chance of picking a blue marble?', 'Certain', ['Likely', 'Unlikely', 'Impossible']),
    ('A bag has only blue marbles. What word describes the chance of picking a red marble?', 'Impossible', ['Certain', 'Likely', 'Unlikely']),
    ('A bag has 9 red marbles and 1 blue marble. What word describes the chance of picking a red marble?', 'Likely', ['Certain', 'Unlikely', 'Impossible']),
    ('A bag has 1 red marble and 9 blue marbles. What word describes the chance of picking a red marble?', 'Unlikely', ['Certain', 'Likely', 'Impossible']),
  ];
  for (var i = 0; i < wordItems.length; i++) {
    final ansText = wordItems[i].$2;
    out.add(_choiceDrill(
      'x4prob${i + 6}',
      Strand.data,
      'Probability',
      wordItems[i].$1,
      ansText,
      1,
      wordItems[i].$3,
      [
        'Compare the number of wanted outcomes with the total number of outcomes.',
        'The wanted outcome fills all, none, most, or only a small part of the outcomes.',
        'The word that describes the chance is $ansText: $ansText.',
      ],
      'Think about how many outcomes match what you want.',
    ));
  }
  const bags = [
    ('Bag A has 2 red marbles out of 4 marbles in all. Bag B has 1 red marble out of 4 marbles in all.', 'Bag A', 2, 4, 1, 4),
    ('Bag A has 1 red marble out of 6 marbles in all. Bag B has 3 red marbles out of 6 marbles in all.', 'Bag B', 1, 6, 3, 6),
    ('Bag A has 3 red marbles out of 8 marbles in all. Bag B has 2 red marbles out of 8 marbles in all.', 'Bag A', 3, 8, 2, 8),
  ];
  for (var i = 0; i < bags.length; i++) {
    final ansText = bags[i].$2;
    final other = ansText == 'Bag A' ? 'Bag B' : 'Bag A';
    out.add(_choiceDrill(
      'x4prob${i + 10}',
      Strand.data,
      'Probability',
      '${bags[i].$1} Which bag gives a greater probability of picking a red marble?',
      ansText,
      1,
      [other, 'They are equal', 'Neither bag'],
      [
        'Bag A gives the probability ${bags[i].$3}/${bags[i].$4} and Bag B gives ${bags[i].$5}/${bags[i].$6}.',
        'Compare the two fractions with the same bottom.',
        'The bag with the greater probability is $ansText: $ansText.',
      ],
      'Compare the fraction of red marbles in each bag.',
    ));
  }
  const probErrors = [
    ('A bag has 2 red marbles and 6 blue marbles. Sam said the probability of picking a red marble is 2/6. What is the correct probability of picking a red marble?', 2, 8),
    ('A spinner has 8 equal parts and 3 of them are orange. Sam said the probability of landing on orange is 3/5. What is the correct probability of landing on orange?', 3, 8),
    ('A jar has 4 black pens and 2 blue pens. Sam said the probability of picking a black pen is 4/2. What is the correct probability of picking a black pen?', 4, 6),
  ];
  for (var i = 0; i < probErrors.length; i++) {
    final wanted = probErrors[i].$2;
    final total = probErrors[i].$3;
    final ansText = fracStr(wanted, total);
    out.add(_fracDrill(
      'x4prob${i + 13}',
      'Probability',
      probErrors[i].$1,
      wanted,
      total,
      [
        fracStr(total - wanted, total),
        fracStr(wanted + 1, total),
        fracStr(wanted, total + 1),
      ],
      [
        'Probability is the number of ways it can happen over the total number of outcomes.',
        'There are $wanted wanted outcomes out of $total outcomes in all.',
        'In lowest terms, the correct probability is $ansText.',
      ],
      'Count the wanted outcomes, then count all outcomes.',
      strand: Strand.data,
    ));
  }
  return out;
}

String _xAngleKind(int a) {
  if (a < 90) return 'Acute angle';
  if (a == 90) return 'Right angle';
  if (a < 180) return 'Obtuse angle';
  return 'Straight angle';
}

const List<String> _angleKinds = [
  'Acute angle',
  'Right angle',
  'Obtuse angle',
  'Straight angle',
];

MathExercise _angleDrill(
  String id,
  String question,
  int angle,
  List<String> steps,
) {
  final kind = _xAngleKind(angle);
  return _choiceDrill(
    id,
    Strand.spatial,
    'Angles',
    question,
    kind,
    angle.toDouble(),
    [for (final k in _angleKinds) if (k != kind) k],
    steps,
    'Compare the angle to 90 degrees.',
  );
}

List<MathExercise> _xAngles() {
  final out = <MathExercise>[];
  const doorAngles = [40, 110, 90, 65, 170];
  for (var i = 0; i < doorAngles.length; i++) {
    final a = doorAngles[i];
    out.add(_angleDrill(
      'x4ang${i + 1}',
      'A door opens to make an angle of $a°. What kind of angle is it?',
      a,
      [
        'A right angle measures 90°. Angles smaller than 90° are acute, angles between 90° and 180° are obtuse, and 180° is a straight angle.',
        a < 90
            ? '$a° is smaller than 90°.'
            : a == 90
            ? '$a° is exactly 90°.'
            : '$a° is between 90° and 180°.',
        'The angle of $a° is an ${_xAngleKind(a).toLowerCase()} in full: ${_xAngleKind(a)}.',
      ],
    ));
  }
  const errorAngles = [55, 130, 180];
  for (var i = 0; i < errorAngles.length; i++) {
    final a = errorAngles[i];
    out.add(_angleDrill(
      'x4ang${i + 6}',
      'Sam calls an angle of $a° a right angle. What kind of angle is it really?',
      a,
      [
        'A right angle measures exactly 90°, and $a° is not 90°.',
        a < 90
            ? '$a° is smaller than 90°.'
            : a < 180
            ? '$a° is between 90° and 180°.'
            : '$a° is exactly 180°.',
        'The angle of $a° really is classified as ${_xAngleKind(a)}.',
      ],
    ));
  }
  const descriptions = [
    ('Which kind of angle is greater than a right angle and less than a straight angle?', 120),
    ('Which kind of angle is smaller than a right angle?', 45),
    ('Which kind of angle forms a straight line?', 180),
  ];
  for (var i = 0; i < descriptions.length; i++) {
    final a = descriptions[i].$2;
    out.add(_angleDrill(
      'x4ang${i + 9}',
      descriptions[i].$1,
      a,
      [
        'A right angle measures 90° and a straight angle measures 180°.',
        'The description matches an angle of about $a°.',
        'The kind of angle described is ${_xAngleKind(a)}.',
      ],
    ));
  }
  const clockAngles = [150, 85];
  for (var i = 0; i < clockAngles.length; i++) {
    final a = clockAngles[i];
    out.add(_angleDrill(
      'x4ang${i + 12}',
      'The hands of a clock show an angle of $a°. What kind of angle is shown?',
      a,
      [
        'Compare $a° with 90° and 180°.',
        a < 90 ? '$a° is smaller than 90°.' : '$a° is between 90° and 180°.',
        'The angle shown is classified as ${_xAngleKind(a)}.',
      ],
    ));
  }
  return out;
}

List<MathExercise> _xSymmetry() {
  final out = <MathExercise>[];
  const shapes = [
    ('a regular hexagon', 6),
    ('an isosceles triangle', 1),
    ('the letter A', 1),
    ('the letter M', 1),
    ('a rhombus', 2),
    ('a scalene triangle', 0),
    ('a parallelogram', 0),
  ];
  for (var i = 0; i < shapes.length; i++) {
    final count = shapes[i].$2;
    out.add(_choiceDrill(
      'x4sym${i + 1}',
      Strand.spatial,
      'Symmetry and transformations',
      'How many lines of symmetry does ${shapes[i].$1} have?',
      '$count',
      count.toDouble(),
      ['${count + 1}', count > 1 ? '${count - 1}' : '${count + 2}', '${count + 3}'],
      [
        'A line of symmetry folds a shape so the two halves match exactly.',
        'Count every fold line that makes the halves match on ${shapes[i].$1}.',
        'It has $count lines of symmetry, so the answer is $count.',
      ],
      'Picture folding the shape so the halves match.',
    ));
  }
  const moves = [
    ('A shape is reflected in a calm pond, making a mirror image below it.', 'Flip'),
    ('A shape turns a quarter turn around its centre point.', 'Turn'),
    ('A shape glides 4 squares to the left and points the same way as before.', 'Slide'),
    ('A shape is flipped over a horizontal line.', 'Flip'),
    ('A shape spins halfway around a point.', 'Turn'),
    ('A shape moves 6 squares up without turning or flipping.', 'Slide'),
  ];
  for (var i = 0; i < moves.length; i++) {
    final ansText = moves[i].$2;
    out.add(_choiceDrill(
      'x4sym${i + 8}',
      Strand.spatial,
      'Symmetry and transformations',
      '${moves[i].$1} What is this transformation called?',
      ansText,
      (i + 1).toDouble(),
      [for (final t in ['Slide', 'Flip', 'Turn', 'Grow']) if (t != ansText) t],
      [
        'A slide moves a shape without turning it. A flip mirrors it. A turn spins it.',
        moves[i].$1,
        'This transformation is called a ${ansText.toLowerCase()}: $ansText.',
      ],
      'Did the shape move, mirror, or spin?',
    ));
  }
  return out;
}

List<MathExercise> _xAreaPerim() {
  final out = <MathExercise>[];
  const missWidth = [(40, 8), (54, 9)];
  for (var i = 0; i < missWidth.length; i++) {
    final area = missWidth[i].$1;
    final l = missWidth[i].$2;
    final ans = area ~/ l;
    out.add(_numDrill(
      'x4ap${i + 1}',
      Strand.spatial,
      'Area perimeter and volume',
      'The area of a rectangle is $area square units. Its length is $l units. What is its width, in units?',
      ans,
      [
        'Area is length times width, so divide the area by the length.',
        '$area ÷ $l = $ans.',
        'The width is $ans units.',
      ],
      'Divide the area by the side you know.',
    ));
  }
  const missLength = [(30, 4), (36, 5)];
  for (var i = 0; i < missLength.length; i++) {
    final per = missLength[i].$1;
    final w = missLength[i].$2;
    final ans = per ~/ 2 - w;
    out.add(_numDrill(
      'x4ap${i + 3}',
      Strand.spatial,
      'Area perimeter and volume',
      'The perimeter of a rectangle is $per units. Its width is $w units. What is its length, in units?',
      ans,
      [
        'Half of the perimeter is one length plus one width: $per ÷ 2 = ${per ~/ 2}.',
        '${per ~/ 2} $minus $w = $ans.',
        'The length is $ans units.',
      ],
      'Half the perimeter holds one length and one width.',
    ));
  }
  const squarePer = [7, 9];
  for (var i = 0; i < squarePer.length; i++) {
    final s = squarePer[i];
    final ans = 4 * s;
    out.add(_numDrill(
      'x4ap${i + 5}',
      Strand.spatial,
      'Area perimeter and volume',
      'What is the perimeter of a square with side $s units?',
      ans,
      [
        'A square has four equal sides, so multiply the side by 4.',
        '$s × 4 = $ans.',
        'The perimeter is $ans units.',
      ],
      'Add all four equal sides.',
    ));
  }
  const squareArea = [6, 8];
  for (var i = 0; i < squareArea.length; i++) {
    final s = squareArea[i];
    final ans = s * s;
    out.add(_numDrill(
      'x4ap${i + 7}',
      Strand.spatial,
      'Area perimeter and volume',
      'What is the area of a square with side $s units, in square units?',
      ans,
      [
        'Area of a square is side times side.',
        '$s × $s = $ans.',
        'The area is $ans square units.',
      ],
      'Multiply the side by itself.',
    ));
  }
  const garden = [(9, 5)];
  for (var i = 0; i < garden.length; i++) {
    final l = garden[i].$1;
    final w = garden[i].$2;
    final ans = 2 * (l + w);
    out.add(_numDrill(
      'x4ap${i + 9}',
      Strand.spatial,
      'Area perimeter and volume',
      'Maya puts a fence all the way around a garden that is $l metres long and $w metres wide. How many metres of fencing does Maya need?',
      ans,
      [
        'Fencing goes all the way around, so find the perimeter.',
        '$l + $w + $l + $w = $ans.',
        'Maya needs $ans metres of fencing.',
      ],
      'Add all four sides of the garden.',
    ));
  }
  const tiles = [(7, 6)];
  for (var i = 0; i < tiles.length; i++) {
    final l = tiles[i].$1;
    final w = tiles[i].$2;
    final ans = l * w;
    out.add(_numDrill(
      'x4ap${i + 10}',
      Strand.spatial,
      'Area perimeter and volume',
      'Ben covers a floor that is $l units long and $w units wide with square tiles. How many tiles does Ben need if each tile covers one square unit?',
      ans,
      [
        'The number of tiles matches the area in square units.',
        '$l × $w = $ans.',
        'Ben needs $ans tiles.',
      ],
      'Multiply the length by the width.',
    ));
  }
  const errorRect = [(8, 5)];
  for (var i = 0; i < errorRect.length; i++) {
    final l = errorRect[i].$1;
    final w = errorRect[i].$2;
    final wrong = 2 * (l + w);
    final ans = l * w;
    out.add(_numDrill(
      'x4ap${i + 11}',
      Strand.spatial,
      'Area perimeter and volume',
      'Sam said the area of a rectangle that is $l units long and $w units wide is $wrong square units. What is the correct area, in square units?',
      ans,
      [
        'Area is length times width, not the distance around.',
        '$l × $w = $ans.',
        'The correct area is $ans square units.',
      ],
      'Multiply the length by the width.',
    ));
  }
  const layers = [(24, 4), (60, 5)];
  for (var i = 0; i < layers.length; i++) {
    final total = layers[i].$1;
    final layerCount = layers[i].$2;
    final ans = total ~/ layerCount;
    out.add(_numDrill(
      'x4ap${i + 12}',
      Strand.spatial,
      'Area perimeter and volume',
      'A box shape made of unit cubes has $total cubes in all and $layerCount equal layers. How many cubes are in one layer?',
      ans,
      [
        'Share the cubes equally among the layers.',
        '$total ÷ $layerCount = $ans.',
        'One layer has $ans cubes.',
      ],
      'Divide the total cubes by the number of layers.',
    ));
  }
  return out;
}

List<MathExercise> _xMetric() {
  final out = <MathExercise>[];
  const equalForm = [
    (7, 100, 'metres', 'centimetres'),
    (3, 1000, 'kilometres', 'metres'),
    (9, 10, 'centimetres', 'millimetres'),
    (5, 1000, 'litres', 'millilitres'),
    (4, 1000, 'kilograms', 'grams'),
  ];
  for (var i = 0; i < equalForm.length; i++) {
    final v = equalForm[i].$1;
    final factor = equalForm[i].$2;
    final from = equalForm[i].$3;
    final to = equalForm[i].$4;
    final ans = v * factor;
    out.add(_numDrill(
      'x4met${i + 1}',
      Strand.spatial,
      'Metric conversions',
      '$v $from is equal to how many $to?',
      ans,
      [
        'To change $from to $to, multiply by $factor.',
        '$v × $factor = $ans.',
        '$v $from is $ans $to.',
      ],
      'Think of how the two units compare in size.',
    ));
  }
  const stories = [
    ('Maya', 3, 100, 'metres', 'centimetres', 'ribbon'),
    ('Ben', 2, 1000, 'kilometres', 'metres', 'trail'),
    ('Zoe', 6, 10, 'centimetres', 'millimetres', 'ribbon'),
  ];
  for (var i = 0; i < stories.length; i++) {
    final name = stories[i].$1;
    final v = stories[i].$2;
    final factor = stories[i].$3;
    final from = stories[i].$4;
    final to = stories[i].$5;
    final thing = stories[i].$6;
    final ans = v * factor;
    out.add(_numDrill(
      'x4met${i + 6}',
      Strand.spatial,
      'Metric conversions',
      '$name has a $thing that is $v $from long. How many $to is that?',
      ans,
      [
        'To change $from to $to, multiply by $factor.',
        '$v × $factor = $ans.',
        'The $thing is $ans $to long.',
      ],
      'Think of how the two units compare in size.',
    ));
  }
  const metricErrors = [(5, 100, 'metres', 'centimetres', 50), (8, 10, 'centimetres', 'millimetres', 800)];
  for (var i = 0; i < metricErrors.length; i++) {
    final v = metricErrors[i].$1;
    final factor = metricErrors[i].$2;
    final from = metricErrors[i].$3;
    final to = metricErrors[i].$4;
    final wrong = metricErrors[i].$5;
    final ans = v * factor;
    out.add(_numDrill(
      'x4met${i + 9}',
      Strand.spatial,
      'Metric conversions',
      'Sam said $v $from is $wrong $to. What is the correct number of $to?',
      ans,
      [
        'To change $from to $to, multiply by $factor.',
        '$v × $factor = $ans.',
        'The correct number of $to is $ans.',
      ],
      'Think of how the two units compare in size.',
    ));
  }
  const combined = [(2, 350), (4, 275), (1, 500)];
  for (var i = 0; i < combined.length; i++) {
    final m = combined[i].$1;
    final cm = combined[i].$2;
    final ans = m * 100 + cm;
    out.add(_numDrill(
      'x4met${i + 11}',
      Strand.spatial,
      'Metric conversions',
      'Add $m metres and $cm centimetres. Give the answer in centimetres.',
      ans,
      [
        'Change the metres to centimetres first: $m × 100 = ${m * 100}.',
        '${m * 100} + $cm = $ans.',
        'The answer in centimetres is $ans.',
      ],
      'Change both amounts to the same unit first.',
    ));
  }
  return out;
}

List<MathExercise> _xMoney() {
  final out = <MathExercise>[];
  const missingCost = [(2550, 1275), (4000, 1550), (6025, 3225)];
  for (var i = 0; i < missingCost.length; i++) {
    final total = missingCost[i].$1;
    final known = missingCost[i].$2;
    final ans = (total - known) / 100;
    out.add(_moneyDrill(
      'x4mon${i + 1}',
      Strand.financial,
      'Money and making change',
      'Two toys cost \$${fmtNum(total / 100)} in all. One toy costs \$${fmtNum(known / 100)}. What does the other toy cost?',
      ans,
      [
        'Take the cost you know away from the total.',
        '\$${fmtNum(total / 100)} $minus \$${fmtNum(known / 100)} = \$${fmtNum(ans)}.',
        'The other toy costs \$${fmtNum(ans)}.',
      ],
      'Subtract the known cost from the total.',
    ));
  }
  const storyChange = [('Maya', 50, 3275), ('Ben', 20, 1275)];
  for (var i = 0; i < storyChange.length; i++) {
    final name = storyChange[i].$1;
    final paid = storyChange[i].$2;
    final cost = storyChange[i].$3;
    final ans = (paid * 100 - cost) / 100;
    out.add(_moneyDrill(
      'x4mon${i + 4}',
      Strand.financial,
      'Money and making change',
      '$name buys a game for \$${fmtNum(cost / 100)} and pays with a \$$paid bill. How much change does $name get?',
      ans,
      [
        'Change is what is left after paying: subtract the cost from the money handed over.',
        '\$$paid $minus \$${fmtNum(cost / 100)} = \$${fmtNum(ans)}.',
        '$name gets \$${fmtNum(ans)} in change.',
      ],
      'Subtract the cost from the amount paid.',
    ));
  }
  const discounts = [(50, 60), (25, 80)];
  for (var i = 0; i < discounts.length; i++) {
    final p = discounts[i].$1;
    final dollars = discounts[i].$2;
    final ans = (dollars * p ~/ 100).toDouble();
    out.add(_moneyDrill(
      'x4mon${i + 6}',
      Strand.financial,
      'Money and making change',
      'A jacket costs \$$dollars and it is $p% off. How much money is taken off the price?',
      ans,
      [
        p == 50
            ? '50% means one half, so find half of \$$dollars.'
            : '25% means one quarter, so find one quarter of \$$dollars.',
        '\$$dollars gives $p% as \$${fmtNum(ans)}.',
        'The money taken off is \$${fmtNum(ans)}.',
      ],
      'Think of the percent as a fraction of 100.',
    ));
  }
  const moneyErrors = [(100, 6840), (50, 2140)];
  for (var i = 0; i < moneyErrors.length; i++) {
    final paid = moneyErrors[i].$1;
    final cost = moneyErrors[i].$2;
    final ans = (paid * 100 - cost) / 100;
    final wrong = ans + 1;
    out.add(_moneyDrill(
      'x4mon${i + 8}',
      Strand.financial,
      'Money and making change',
      'Sam paid for a \$${fmtNum(cost / 100)} item with a \$$paid bill and said the change is \$${fmtNum(wrong)}. What is the correct change?',
      ans,
      [
        'Change is what is left after paying: subtract the cost from the money handed over.',
        '\$$paid $minus \$${fmtNum(cost / 100)} = \$${fmtNum(ans)}.',
        'The correct change is \$${fmtNum(ans)}.',
      ],
      'Subtract the cost from the amount paid.',
    ));
  }
  const coins = [('Maya', 4, 3), ('Ben', 6, 5)];
  for (var i = 0; i < coins.length; i++) {
    final name = coins[i].$1;
    final quarters = coins[i].$2;
    final dimes = coins[i].$3;
    final cents = quarters * 25 + dimes * 10;
    final ans = cents / 100;
    out.add(_moneyDrill(
      'x4mon${i + 10}',
      Strand.financial,
      'Money and making change',
      '$name has $quarters quarters and $dimes dimes. How much money does $name have?',
      ans,
      [
        'Quarters are worth 25 cents each: $quarters × 25 = ${quarters * 25} cents. Dimes are worth 10 cents each: $dimes × 10 = ${dimes * 10} cents.',
        'In all that is $cents cents, which is \$${fmtNum(ans)}.',
        '$name has \$${fmtNum(ans)}.',
      ],
      'Find the value of each kind of coin, then add.',
    ));
  }
  const priceDiff = [(4575, 3225), (6890, 4350)];
  for (var i = 0; i < priceDiff.length; i++) {
    final a = priceDiff[i].$1;
    final b = priceDiff[i].$2;
    final ans = (a - b) / 100;
    out.add(_moneyDrill(
      'x4mon${i + 12}',
      Strand.financial,
      'Money and making change',
      'How much more does a \$${fmtNum(a / 100)} bike helmet cost than a \$${fmtNum(b / 100)} bike helmet?',
      ans,
      [
        'Subtract the smaller cost from the bigger cost.',
        '\$${fmtNum(a / 100)} $minus \$${fmtNum(b / 100)} = \$${fmtNum(ans)}.',
        'It costs \$${fmtNum(ans)} more.',
      ],
      'Subtract the smaller price from the bigger price.',
    ));
  }
  return out;
}

List<MathExercise> _xUnitRates() {
  final out = <MathExercise>[];
  const totals = [(3, 6), (5, 4), (2, 9)];
  for (var i = 0; i < totals.length; i++) {
    final each = totals[i].$1;
    final count = totals[i].$2;
    final ans = (each * count).toDouble();
    out.add(_moneyDrill(
      'x4ur${i + 1}',
      Strand.financial,
      'Unit rates and budgets',
      'One notebook costs \$$each. How much do $count notebooks cost?',
      ans,
      [
        'Multiply the cost of one notebook by the number of notebooks.',
        '\$$each × $count = \$${fmtNum(ans)}.',
        '$count notebooks cost \$${fmtNum(ans)}.',
      ],
      'Multiply the cost of one by how many you buy.',
    ));
  }
  const earnings = [('Maya', 12, 5), ('Ben', 15, 4), ('Zoe', 10, 7)];
  for (var i = 0; i < earnings.length; i++) {
    final name = earnings[i].$1;
    final rate = earnings[i].$2;
    final hours = earnings[i].$3;
    final ans = (rate * hours).toDouble();
    out.add(_moneyDrill(
      'x4ur${i + 4}',
      Strand.financial,
      'Unit rates and budgets',
      '$name earns \$$rate for each hour of yard work. How much does $name earn for $hours hours of yard work?',
      ans,
      [
        'Multiply the pay for one hour by the number of hours.',
        '\$$rate × $hours = \$${fmtNum(ans)}.',
        '$name earns \$${fmtNum(ans)}.',
      ],
      'Multiply the hourly pay by the hours worked.',
    ));
  }
  const bestErrors = [(4, 8, 6, 9), (5, 10, 4, 12)];
  for (var i = 0; i < bestErrors.length; i++) {
    final countA = bestErrors[i].$1;
    final costA = bestErrors[i].$2;
    final countB = bestErrors[i].$3;
    final costB = bestErrors[i].$4;
    final eachA = costA / countA;
    final eachB = costB / countB;
    final lower = eachA < eachB ? eachA : eachB;
    final higher = eachA < eachB ? eachB : eachA;
    final ansText = _moneyText(lower);
    out.add(
      drill(
        id: 'x4ur${i + 7}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Unit rates and budgets',
        question:
            'Pack A has $countA items for \$$costA. Pack B has $countB items for \$$costB. Sam said the lower cost for one item is ${_moneyText(higher)}. What is the lower cost for one item really?',
        answerValue: lower,
        answerText: ansText,
        options: strOptions(ansText, [
          _moneyText(lower + 1),
          _moneyText(lower - 1),
          _moneyText(lower + 5),
        ], 'x4ur${i + 7}'),
        steps: [
          'Pack A costs \$$costA ÷ $countA = ${_moneyText(eachA)} for one item.',
          'Pack B costs \$$costB ÷ $countB = ${_moneyText(eachB)} for one item.',
          'The lower cost for one item really is ${_moneyText(lower)}.',
        ],
        hint: 'Find the cost of one item in each pack.',
      ),
    );
  }
  const budgetStories = [('Maya', 80, 35, 28), ('Liam', 120, 47, 39)];
  for (var i = 0; i < budgetStories.length; i++) {
    final name = budgetStories[i].$1;
    final budget = budgetStories[i].$2;
    final spendA = budgetStories[i].$3;
    final spendB = budgetStories[i].$4;
    final ans = (budget - spendA - spendB).toDouble();
    out.add(_moneyDrill(
      'x4ur${i + 9}',
      Strand.financial,
      'Unit rates and budgets',
      '$name saves \$$budget for a school trip, then spends \$$spendA on a backpack and \$$spendB on shoes. How much money does $name have left for the trip?',
      ans,
      [
        'Add the spending first: \$$spendA + \$$spendB = \$${spendA + spendB}.',
        'Take that away from the saved money: \$$budget $minus \$${spendA + spendB} = \$${fmtNum(ans)}.',
        '$name has \$${fmtNum(ans)} left for the trip.',
      ],
      'Add the spending, then subtract it from the saved money.',
    ));
  }
  const rateStories = [
    ('apples', 15, 5),
    ('oranges', 18, 6),
    ('peaches', 14, 7),
  ];
  for (var i = 0; i < rateStories.length; i++) {
    final item = rateStories[i].$1;
    final total = rateStories[i].$2;
    final count = rateStories[i].$3;
    final ans = (total ~/ count).toDouble();
    out.add(_moneyDrill(
      'x4ur${i + 11}',
      Strand.financial,
      'Unit rates and budgets',
      'A bag of $count $item costs \$$total. What does one of the $item cost?',
      ans,
      [
        'Divide the total cost by the number in the bag.',
        '\$$total ÷ $count = \$${fmtNum(ans)}.',
        'One costs \$${fmtNum(ans)}.',
      ],
      'Share the total cost equally.',
    ));
  }
  return out;
}
