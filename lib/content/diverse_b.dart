// Diverse drills B: new question shapes for grade 6 topics
// whose pools leaned too hard on one template. Every item
// uses a sentence frame that its topic did not have before,
// so each pool gains distinct skeletons and its most common
// skeleton drops to at most 40 percent of the pool. Answers
// are computed from the operands shown in the steps, and all
// user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

MathExercise _d({
  required String id,
  required Strand strand,
  required String topic,
  required String q,
  required double v,
  String? ans,
  List<double>? deltas,
  List<String>? distractors,
  required List<String> steps,
  required String hint,
}) {
  final a = ans ?? fmtNum(v);
  final opts = distractors != null
      ? strOptions(a, distractors, id)
      : numOptions(v, deltas ?? const [1, -1, 2, -2, 10], id);
  return drill(
    id: id,
    grade: GradeLevel.six,
    strand: strand,
    topic: topic,
    question: q,
    answerValue: v,
    answerText: a,
    options: opts,
    steps: [...steps, 'So the answer is $a.'],
    hint: hint,
  );
}

List<MathExercise> get diverseBDrills => [
      ..._prB(),
      ..._eqB(),
      ..._intB(),
      ..._dfB(),
      ..._dtB(),
      ..._ddB(),
      ..._fnB(),
      ..._fuB(),
      ..._ldB(),
      ..._mpB(),
      ..._m3B(),
      ..._mtB(),
      ..._mdB(),
      ..._mfB(),
      ..._pfB(),
      ..._raB(),
      ..._urB(),
      ..._wnB(),
      ..._apB(),
      ..._atB(),
      ..._saB(),
      ..._vpB(),
    ];

// Algebra: Pattern rules with equations. dvb1 to dvb7.
List<MathExercise> _prB() {
  const t = 'Pattern rules with equations';
  const hint =
      'Find the step size first, then count the steps from the first term.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.algebra, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb1',
        'A pattern is shown in a table. Term 1 is 4, term 2 is 9, and term 3 is 14. What is term 8?',
        39, [
      'The pattern grows by 9 $minus 4 = 5 each time.',
      'From term 1 to term 8 there are 7 steps: 4 + 7 × 5 = 39.'
    ]),
    add('dvb2',
        'The rule for a pattern is t = 3n + 2, where n is the term number. What is the value of the 12th term?',
        38, [
      'Put n = 12 into the rule.',
      '3 × 12 + 2 = 36 + 2 = 38.'
    ]),
    add('dvb3',
        'A pattern starts at 50 and goes down by 4 each time. What is the 9th term?',
        18, [
      'From the 1st term to the 9th term there are 8 drops of 4.',
      '50 $minus 8 × 4 = 50 $minus 32 = 18.'
    ]),
    add('dvb4',
        'In the rule t = an + 3, the 5th term is 23. What is the value of a?',
        4, [
      'The 5th term gives 5 × a + 3 = 23, so 5 × a = 23 $minus 3 = 20.',
      '20 ÷ 5 = 4.'
    ]),
    add('dvb5',
        'Pattern A starts at 2 and grows by 5 each time. Pattern B starts at 20 and grows by 2 each time. At which term do the two patterns have the same value? Give the term number.',
        7, [
      'Pattern B starts 20 $minus 2 = 18 ahead, and Pattern A gains 5 $minus 2 = 3 on B at each step.',
      '18 ÷ 3 = 6 steps after the first term, so the patterns match at term 1 + 6 = 7.'
    ]),
    add('dvb6',
        'Three terms of a pattern that grows by the same amount each time are 7, a missing term, and 23, in that order. What is the missing term?',
        15, [
      'The jump from 7 to 23 is 23 $minus 7 = 16 over two equal steps.',
      'Each step is 16 ÷ 2 = 8, so the missing term is 7 + 8 = 15.'
    ]),
    add('dvb7',
        'A taxi charges a starting fee of \$4 plus \$2 for each kilometre travelled. What is the cost of a 13 kilometre ride, in dollars?',
        30, [
      'The distance part costs 13 × \$2 = \$26.',
      'Add the starting fee: \$4 + \$26 = \$30, and the answer in dollars is 30.'
    ]),
  ];
}

// Algebra: Two step equations. dvb8 to dvb13.
List<MathExercise> _eqB() {
  const t = 'Two step equations';
  const hint = 'Undo the operations in reverse order.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.algebra, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb8', 'Solve for x. x ÷ 3 + 4 = 9', 15, [
      'Undo the adding: 9 $minus 4 = 5, so x ÷ 3 = 5.',
      'Undo the dividing: x = 5 × 3 = 15.'
    ]),
    add('dvb9', 'Solve for x. 2(x + 3) = 14', 4, [
      'Divide both sides by 2: x + 3 = 14 ÷ 2 = 7.',
      'Subtract 3: x = 7 $minus 3 = 4.'
    ]),
    add('dvb10',
        'A number is multiplied by 4 and then 7 is added. The result is 35. What is the number?',
        7, [
      'Work backwards from 35: 35 $minus 7 = 28.',
      '28 ÷ 4 = 7.'
    ]),
    add('dvb11',
        'Three equal groups of marbles plus 5 extra marbles make 29 marbles in all. How many marbles are in each group?',
        8, [
      'Take away the extra marbles: 29 $minus 5 = 24.',
      'Share 24 into 3 equal groups: 24 ÷ 3 = 8.'
    ]),
    add('dvb12',
        'A student solved 5x $minus 3 = 22 and wrote x = 4. What is the correct value of x?',
        5, [
      'Add 3 to both sides: 5x = 22 + 3 = 25.',
      'Divide by 5: x = 25 ÷ 5 = 5.'
    ]),
    add('dvb13', 'Solve for x. 12 = 3x + 3', 3, [
      'Subtract 3 from both sides: 12 $minus 3 = 9, so 3x = 9.',
      'Divide by 3: x = 9 ÷ 3 = 3.'
    ]),
  ];
}

// Financial: Simple interest. dvb14 to dvb19.
List<MathExercise> _intB() {
  const t = 'Simple interest';
  const hint = 'Turn the percent into a decimal first.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id,
      strand: Strand.financial,
      topic: t,
      q: q,
      v: v,
      ans: '\$${fmtNum(v)}',
      distractors: [
        '\$${fmtNum(v + 5)}',
        '\$${fmtNum(v - 5)}',
        '\$${fmtNum(v * 2)}'
      ],
      steps: steps,
      hint: hint);
  return [
    add('dvb14',
        'Dan borrows \$800 from a bank at 5% simple interest per year. How much interest does he owe after 2 years, in dollars?',
        80, [
      'One year of interest is \$800 × 0.05 = \$40.',
      'For 2 years: \$40 × 2 = \$80.'
    ]),
    add('dvb15',
        'How much simple interest is earned on \$900 at 4% for 6 months?',
        18, [
      'One full year would earn \$900 × 0.04 = \$36.',
      'Six months is half a year, so the interest is \$36 ÷ 2 = \$18.'
    ]),
    add('dvb16',
        'Account A pays 4% simple interest on \$600 for 1 year. Account B pays 6% simple interest on \$500 for 1 year. How much more interest does Account B earn than Account A, in dollars?',
        6, [
      'Account A earns \$600 × 0.04 = \$24 and Account B earns \$500 × 0.06 = \$30.',
      'The difference is \$30 $minus \$24 = \$6.'
    ]),
    add('dvb17',
        'Mia invests \$1500 at 6% simple interest for 1 year. The interest is earned evenly over the year. How much interest does she earn in one month, in dollars?',
        7.5, [
      'One year earns \$1500 × 0.06 = \$90.',
      'One month earns \$90 ÷ 12 = \$7.5.'
    ]),
    add('dvb18',
        'Zoe puts \$750 in an account that pays 4% simple interest each year. How much money is in her account after 3 years, in dollars?',
        840, [
      'The interest is \$750 × 0.04 × 3 = \$90.',
      'Add the principal: \$750 + \$90 = \$840.'
    ]),
    add('dvb19',
        'Sam earns \$45 of simple interest in 1 year on \$900. His friend invests \$600 at the same rate for 1 year. How much interest does his friend earn, in dollars?',
        30, [
      'The rate is \$45 ÷ \$900 = 0.05, which is 5%.',
      'The friend earns \$600 × 0.05 = \$30.'
    ]),
  ];
}

// Number: Dividing by a fraction. dvb20 to dvb42.
List<MathExercise> _dfB() {
  const t = 'Dividing by a fraction';
  const hint = 'Dividing by a fraction is the same as multiplying by its flip.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb20',
        'A recipe uses 1/4 of a cup of oil for each batch of muffins. How many batches can be made from 3 cups of oil?',
        12, [
      'Each batch needs 1/4 of a cup, so count how many quarters are in 3.',
      '3 ÷ 1/4 = 3 × 4 = 12.'
    ]),
    add('dvb21',
        'How many pieces of ribbon 2/3 of a metre long can be cut from a ribbon that is 8 metres long?',
        12, [
      'Count how many groups of 2/3 fit into 8.',
      '8 ÷ 2/3 = 8 × 3/2 = 24/2 = 12.'
    ]),
    add('dvb22',
        'A tank holds 6 litres of water. Each serving poured from it is 3/4 of a litre. How many servings can be poured from a full tank?',
        8, [
      'Count how many groups of 3/4 fit into 6.',
      '6 ÷ 3/4 = 6 × 4/3 = 24/3 = 8.'
    ]),
    add('dvb23',
        'Pizzas are shared so that each person gets 2/5 of a pizza. How many people can be fed from 4 whole pizzas?',
        10, [
      'Count how many groups of 2/5 fit into 4.',
      '4 ÷ 2/5 = 4 × 5/2 = 20/2 = 10.'
    ]),
    add('dvb24',
        'A rectangle has an area of 9 square metres. Its width is 3/4 of a metre. What is its length, in metres?',
        12, [
      'Length is area divided by width.',
      '9 ÷ 3/4 = 9 × 4/3 = 36/3 = 12.'
    ]),
    add('dvb25',
        'A rope that is 10 metres long is cut into equal pieces. Each piece is 5/6 of a metre long. How many pieces are cut?',
        12, [
      'Count how many groups of 5/6 fit into 10.',
      '10 ÷ 5/6 = 10 × 6/5 = 60/5 = 12.'
    ]),
    add('dvb26',
        'How many glasses of 3/8 of a litre can be filled from a jug holding 6 litres?',
        16, [
      'Count how many groups of 3/8 fit into 6.',
      '6 ÷ 3/8 = 6 × 8/3 = 48/3 = 16.'
    ]),
    add('dvb27',
        'Jay walks 1/4 of a kilometre in one minute. How many minutes does Jay take to walk 5 kilometres?',
        20, [
      'Count how many quarters of a kilometre are in 5 kilometres.',
      '5 ÷ 1/4 = 5 × 4 = 20.'
    ]),
    add('dvb28',
        'One serving of trail mix is 2/3 of a cup. How many servings are in a bag that holds 8 cups of trail mix?',
        12, [
      'Count how many groups of 2/3 fit into 8.',
      '8 ÷ 2/3 = 8 × 3/2 = 24/2 = 12.'
    ]),
    add('dvb29', 'A number divided by 1/3 gives 21. What is the number?', 7, [
      'The number is 21 groups of 1/3 put back together: 21 × 1/3.',
      '21 × 1/3 = 21/3 = 7.'
    ]),
    add('dvb30',
        'Which is larger, 6 ÷ 1/2 or 6 ÷ 1/3? Give the larger value.', 18, [
      '6 ÷ 1/2 = 6 × 2 = 12.',
      '6 ÷ 1/3 = 6 × 3 = 18, and 18 is larger than 12.'
    ]),
    add('dvb31',
        'A student worked out 4 ÷ 2/3 and got 8/3. What is the correct answer?',
        6, [
      'Flip the fraction and multiply instead of multiplying straight across.',
      '4 ÷ 2/3 = 4 × 3/2 = 12/2 = 6.'
    ]),
    add('dvb32',
        'A bakery has 9 kilograms of flour. Each loaf of bread uses 3/4 of a kilogram. How many loaves can the bakery bake?',
        12, [
      'Count how many groups of 3/4 fit into 9.',
      '9 ÷ 3/4 = 9 × 4/3 = 36/3 = 12.'
    ]),
    add('dvb33',
        'Each practice drill takes 1/6 of an hour. How many drills can be done in 4 hours?',
        24, [
      'Count how many sixths of an hour are in 4 hours.',
      '4 ÷ 1/6 = 4 × 6 = 24.'
    ]),
    add('dvb34',
        'Maya has 5 metres of string. She cuts it into pieces that are each 5/8 of a metre long. How many pieces does she cut?',
        8, [
      'Count how many groups of 5/8 fit into 5.',
      '5 ÷ 5/8 = 5 × 8/5 = 40/5 = 8.'
    ]),
    add('dvb35', 'How many halves are in 7 wholes?', 14, [
      'Each whole holds 2 halves.',
      '7 × 2 = 14, which matches 7 ÷ 1/2 = 14.'
    ]),
    add('dvb36',
        'A bottle holds 3/4 of a litre of juice. How many bottles are needed to hold 6 litres of juice?',
        8, [
      'Count how many groups of 3/4 fit into 6.',
      '6 ÷ 3/4 = 6 × 4/3 = 24/3 = 8.'
    ]),
    add('dvb37',
        'One bag of feed covers 1/5 of a field. How many bags are needed to cover 3 whole fields?',
        15, [
      'Count how many fifths are in 3 wholes.',
      '3 ÷ 1/5 = 3 × 5 = 15.'
    ]),
    add('dvb38',
        'It takes 3/4 of an hour to paint one fence panel. How many panels can be painted in 6 hours?',
        8, [
      'Count how many groups of 3/4 fit into 6.',
      '6 ÷ 3/4 = 6 × 4/3 = 24/3 = 8.'
    ]),
    add('dvb39',
        'Chocolate bars are shared so that each child gets 1/3 of a bar. How many children can share 9 bars?',
        27, [
      'Each bar feeds 3 children, since each child gets a third.',
      '9 × 3 = 27, which matches 9 ÷ 1/3 = 27.'
    ]),
    add('dvb40',
        'A jug holding 5 litres of water is emptied into cups. Each cup holds 1/8 of a litre. How many cups are filled?',
        40, [
      'Count how many eighths of a litre are in 5 litres.',
      '5 ÷ 1/8 = 5 × 8 = 40.'
    ]),
    add('dvb41',
        'One lap of a track is 2/5 of a kilometre. How many laps make a run of 6 kilometres?',
        15, [
      'Count how many groups of 2/5 fit into 6.',
      '6 ÷ 2/5 = 6 × 5/2 = 30/2 = 15.'
    ]),
    add('dvb42',
        'Twelve divided by a fraction gives 24. The fraction has a top of 1. What is the bottom of the fraction?',
        2, [
      'Doubling 12 gives 24, so the dividing fraction must be one half: 12 ÷ 1/2 = 24.',
      'The bottom of 1/2 is 2.'
    ]),
  ];
}

// Number: Dividing by decimal tenths. dvb43 to dvb49.
List<MathExercise> _dtB() {
  const t = 'Dividing by decimal tenths';
  const hint = 'Move the decimal point to make the divisor a whole number.';
  MathExercise add(String id, String q, double v, List<String> steps,
          {List<double>? deltas}) =>
      _d(
          id: id,
          strand: Strand.number,
          topic: t,
          q: q,
          v: v,
          deltas: deltas,
          steps: steps,
          hint: hint);
  return [
    add('dvb43',
        'A rope 9.6 metres long is cut into pieces of 0.4 metres. How many pieces are there?',
        24, [
      'Make the divisor whole: 9.6 ÷ 0.4 is the same as 96 ÷ 4.',
      '96 ÷ 4 = 24.'
    ]),
    add('dvb44',
        'How many cups of 0.3 litres can be filled from 7.5 litres of juice?',
        25, [
      'Make the divisor whole: 7.5 ÷ 0.3 is the same as 75 ÷ 3.',
      '75 ÷ 3 = 25.'
    ]),
    add('dvb45',
        'A plant grows 0.2 centimetres each day. How many days does it take to grow 6 centimetres?',
        30, [
      'Make the divisor whole: 6 ÷ 0.2 is the same as 60 ÷ 2.',
      '60 ÷ 2 = 30.'
    ]),
    add('dvb46', 'Eight divided by a decimal gives 40. What is the decimal?',
        0.2, [
      'The decimal is 8 ÷ 40.',
      '8 ÷ 40 = 0.2, and checking gives 8 ÷ 0.2 = 40.'
    ], deltas: [0.1, -0.1, 0.3, 0.2]),
    add('dvb47',
        'A student worked out 4.5 ÷ 0.3 and got 1.5. What is the correct answer?',
        15, [
      'Make the divisor whole: 4.5 ÷ 0.3 is the same as 45 ÷ 3.',
      '45 ÷ 3 = 15.'
    ]),
    add('dvb48',
        'Pencils cost \$0.6 each. How many pencils can be bought with \$10.8?',
        18, [
      'Make the divisor whole: 10.8 ÷ 0.6 is the same as 108 ÷ 6.',
      '108 ÷ 6 = 18.'
    ]),
    add('dvb49', 'Divide 8.4 by 0.7.', 12, [
      'Make the divisor whole: 8.4 ÷ 0.7 is the same as 84 ÷ 7.',
      '84 ÷ 7 = 12.'
    ]),
  ];
}

// Number: Dividing decimals. dvb50 to dvb56.
List<MathExercise> _ddB() {
  const t = 'Dividing decimals';
  const hint = 'Share the amount into equal groups.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb50', 'Divide 15.6 by 4.', 3.9, [
      'Share 15.6 into 4 equal parts: 15.6 ÷ 4.',
      '4 × 3.9 = 15.6, so 15.6 ÷ 4 = 3.9.'
    ]),
    add('dvb51',
        'Four friends split a bill of \$37.2 equally. How many dollars does each friend pay?',
        9.3, [
      'Share 37.2 into 4 equal parts: 37.2 ÷ 4.',
      '4 × 9.3 = 37.2, so each friend pays 9.3 dollars.'
    ]),
    add('dvb52',
        'A rope 22.5 metres long is cut into 5 equal pieces. How long is each piece, in metres?',
        4.5, [
      'Share 22.5 into 5 equal parts: 22.5 ÷ 5.',
      '5 × 4.5 = 22.5, so each piece is 4.5 metres.'
    ]),
    add('dvb53',
        'A student worked out 9.6 ÷ 3 and got 0.32. What is the correct answer?',
        3.2, [
      'Share 9.6 into 3 equal parts: 9.6 ÷ 3.',
      '3 × 3.2 = 9.6, so 9.6 ÷ 3 = 3.2.'
    ]),
    add('dvb54',
        'When a number is divided by 6, the answer is 2.7. What is the number?',
        16.2, [
      'Undo the division by multiplying: 6 × 2.7.',
      '6 × 2.7 = 16.2.'
    ]),
    add('dvb55',
        'Rice weighing 14.4 kilograms is packed equally into 6 bags. How many kilograms of rice are in each bag?',
        2.4, [
      'Share 14.4 into 6 equal parts: 14.4 ÷ 6.',
      '6 × 2.4 = 14.4, so each bag holds 2.4 kilograms.'
    ]),
    add('dvb56',
        'A car travels 51.6 kilometres in 4 hours at a steady speed. How many kilometres does it travel in one hour?',
        12.9, [
      'Share 51.6 into 4 equal parts: 51.6 ÷ 4.',
      '4 × 12.9 = 51.6, so the car travels 12.9 kilometres in one hour.'
    ]),
  ];
}

// Number: Fraction of a whole number. dvb57 to dvb72.
List<MathExercise> _fnB() {
  const t = 'Fraction of a whole number';
  const hint = 'Divide the whole by the bottom, then multiply by the top.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb57',
        'Sam has 32 dollars. He spends 3/8 of his money on a game. How many dollars does he spend?',
        12, [
      'One eighth of 32 is 32 ÷ 8 = 4.',
      'Three eighths is 3 × 4 = 12.'
    ]),
    add('dvb58',
        'A book has 45 pages. Zoe reads 2/5 of the book on Monday. How many pages does she read?',
        18, [
      'One fifth of 45 is 45 ÷ 5 = 9.',
      'Two fifths is 2 × 9 = 18.'
    ]),
    add('dvb59',
        'A tank holds 60 litres of water. 1/4 of the water is used in the morning. How many litres of water are left in the tank?',
        45, [
      'The part used is 1/4 of 60, which is 60 ÷ 4 = 15.',
      'The part left is 60 $minus 15 = 45.'
    ]),
    add('dvb60',
        'Which is greater, 1/2 of 30 or 1/3 of 36? Give the greater value.',
        15, [
      '1/2 of 30 is 30 ÷ 2 = 15.',
      '1/3 of 36 is 36 ÷ 3 = 12, and 15 is greater than 12.'
    ]),
    add('dvb61', 'What is 1/4 of 20 plus 1/2 of 20?', 15, [
      '1/4 of 20 is 20 ÷ 4 = 5.',
      '1/2 of 20 is 20 ÷ 2 = 10, and 5 + 10 = 15.'
    ]),
    add('dvb62',
        'A trip is 90 kilometres long. A family drives 2/3 of the trip before lunch. How many kilometres do they drive before lunch?',
        60, [
      'One third of 90 is 90 ÷ 3 = 30.',
      'Two thirds is 2 × 30 = 60.'
    ]),
    add('dvb63',
        'After finding 3/4 of a number, the result is 27. What was the number?',
        36, [
      'Three quarters is 27, so one quarter is 27 ÷ 3 = 9.',
      'Four quarters is 4 × 9 = 36.'
    ]),
    add('dvb64',
        'A farmer collects 48 eggs. He sells 5/6 of the eggs. How many eggs does he sell?',
        40, [
      'One sixth of 48 is 48 ÷ 6 = 8.',
      'Five sixths is 5 × 8 = 40.'
    ]),
    add('dvb65', 'How many minutes are there in 3/4 of an hour?', 45, [
      'One hour is 60 minutes, and one quarter of 60 is 60 ÷ 4 = 15.',
      'Three quarters is 3 × 15 = 45.'
    ]),
    add('dvb66',
        'A class has 36 students. 5/9 of the students are girls. How many girls are in the class?',
        20, [
      'One ninth of 36 is 36 ÷ 9 = 4.',
      'Five ninths is 5 × 4 = 20.'
    ]),
    add('dvb67',
        'In a group of 28 children, 3/7 of them wear hats. How many children do not wear hats?',
        16, [
      'One seventh of 28 is 28 ÷ 7 = 4, so 3 × 4 = 12 children wear hats.',
      'The rest is 28 $minus 12 = 16.'
    ]),
    add('dvb68',
        'Emma had 40 dollars. She spent 1/5 of her money. How many dollars does she have left?',
        32, [
      'She spent 1/5 of 40, which is 40 ÷ 5 = 8.',
      'She has 40 $minus 8 = 32 dollars left.'
    ]),
    add('dvb69',
        'A ribbon is 36 centimetres long. Ava cuts off 1/6 of the ribbon. How long is the piece she cuts off, in centimetres?',
        6, [
      'One sixth of 36 is 36 ÷ 6 = 6.',
      'The piece is 6 centimetres long.'
    ]),
    add('dvb70', 'One ninth of 54 is 6. Use this to find two ninths of 54.',
        12, [
      'Two ninths is two lots of one ninth.',
      '2 × 6 = 12.'
    ]),
    add('dvb71',
        'A school has 120 students. 3/10 of the students walk to school. How many students walk to school?',
        36, [
      'One tenth of 120 is 120 ÷ 10 = 12.',
      'Three tenths is 3 × 12 = 36.'
    ]),
    add('dvb72',
        'A student found 3/5 of 35 by working out 35 ÷ 3. What is the correct answer?',
        21, [
      'Divide by the bottom first: 35 ÷ 5 = 7.',
      'Multiply by the top: 3 × 7 = 21.'
    ]),
  ];
}

// Number: Fractions with unlike denominators. dvb73 to dvb77.
List<MathExercise> _fuB() {
  const t = 'Fractions with unlike denominators';
  const hint = 'Find a common bottom first.';
  MathExercise add(String id, String q, double v, String ans,
          List<String> distractors, List<String> steps) =>
      _d(
          id: id,
          strand: Strand.number,
          topic: t,
          q: q,
          v: v,
          ans: ans,
          distractors: distractors,
          steps: steps,
          hint: hint);
  return [
    add(
        'dvb73',
        'A jug holds 5/6 of a litre of juice. Dan pours out 1/3 of a litre. How much juice is left in the jug, in litres?',
        0.5,
        '1/2',
        ['1/3', '2/3', '1/6'], [
      'Use a common bottom of 6: 1/3 = 2/6.',
      '5/6 $minus 2/6 = 3/6, which simplifies to 1/2.'
    ]),
    add(
        'dvb74',
        'Which fraction is larger, 3/4 or 5/8? Give the larger fraction.',
        0.75,
        '3/4',
        ['5/8', '7/8', '2/3'], [
      'Write 3/4 with a bottom of 8: 3/4 = 6/8.',
      '6/8 is larger than 5/8, so the larger fraction is 3/4.'
    ]),
    add(
        'dvb75',
        'A fraction added to 2/5 gives 9/10. What is the fraction?',
        0.5,
        '1/2',
        ['3/5', '2/5', '7/10'], [
      'Subtract: 9/10 $minus 2/5.',
      '2/5 = 4/10, and 9/10 $minus 4/10 = 5/10, which simplifies to 1/2.'
    ]),
    add(
        'dvb76',
        'Liam walks 1/4 of a kilometre in the morning and 1/3 of a kilometre in the evening. How far does Liam walk in all, in kilometres?',
        7 / 12,
        '7/12',
        ['5/12', '1/2', '7/24'], [
      'Use a common bottom of 12: 1/4 = 3/12 and 1/3 = 4/12.',
      '3/12 + 4/12 = 7/12.'
    ]),
    add(
        'dvb77',
        'Sara has 7/8 of a metre of ribbon. She uses 1/2 of a metre for a gift. How much ribbon does she have left, in metres?',
        0.375,
        '3/8',
        ['1/4', '5/8', '1/2'], [
      'Use a common bottom of 8: 1/2 = 4/8.',
      '7/8 $minus 4/8 = 3/8.'
    ]),
  ];
}

// Number: Long division. dvb78 to dvb93.
List<MathExercise> _ldB() {
  const t = 'Long division';
  const hint =
      'Divide, multiply, subtract, bring down. Repeat until no digits are left.';
  MathExercise addPlain(String id, String q, int dividend, int divisor) {
    final qq = dividend ~/ divisor;
    final rr = dividend % divisor;
    return _d(
      id: id,
      strand: Strand.number,
      topic: t,
      q: q,
      v: qq.toDouble(),
      ans: rr == 0 ? '$qq' : '$qq remainder $rr',
      distractors: rr == 0
          ? null
          : [
              '$qq remainder ${rr + 1}',
              '${qq + 1} remainder $rr',
              '${qq - 1} remainder $rr'
            ],
      deltas: const [1, -1, 10, -10, 2],
      steps: longDivSteps(dividend, divisor),
      hint: hint,
    );
  }

  return [
    addPlain('dvb78',
        'A warehouse packs 738 toys into boxes of 24 toys. How many full boxes are packed and how many toys are left over? Give the answer as a quotient or as a quotient and remainder.',
        738, 24),
    addPlain('dvb79',
        'Buses hold 38 students each. How many buses are needed to carry 912 students?',
        912, 38),
    addPlain('dvb80',
        'A book has 585 pages. Jay reads 45 pages each day. In how many days does Jay finish the book?',
        585, 45),
    _d(
        id: 'dvb81',
        strand: Strand.number,
        topic: t,
        q: 'A number divided by another number gives 26 remainder 4. The number being divided is 498. What is the divisor?',
        v: 19,
        steps: [
          'Take away the remainder: 498 $minus 4 = 494.',
          'The divisor is 494 ÷ 26 = 19.'
        ],
        hint: hint),
    addPlain('dvb82',
        'Check this division: 437 ÷ 23 = 18 remainder 23. What should the answer be? Give the answer as a quotient or as a quotient and remainder.',
        437, 23),
    addPlain('dvb83',
        'A prize of \$1248 is shared equally among 16 winners. How many dollars does each winner get?',
        1248, 16),
    addPlain('dvb84',
        'A theatre seats 1152 people in rows of 36 seats. How many rows are there?',
        1152, 36),
    addPlain('dvb85', 'What is the quotient when 2916 is divided by 54?',
        2916, 54),
    addPlain('dvb86', 'Divide 2028 by 39. Give the quotient.', 2028, 39),
    addPlain('dvb87',
        'A baker puts 659 muffins into trays of 28. How many full trays are there and how many muffins are left over? Give the answer as a quotient or as a quotient and remainder.',
        659, 28),
    addPlain('dvb88',
        'There are 874 students. Teams of 26 students are made. How many teams are made and how many students are left over? Give the answer as a quotient or as a quotient and remainder.',
        874, 26),
    _d(
        id: 'dvb89',
        strand: Strand.number,
        topic: t,
        q: 'A number divided by 17 gives exactly 43 with nothing left over. What is the number?',
        v: 731,
        steps: [
          'Multiply the divisor by the quotient: 17 × 43 = 731.',
          'Check: 731 ÷ 17 = 43 with nothing left over.'
        ],
        hint: hint),
    addPlain('dvb90',
        'A factory made 3312 bottles. The bottles fill crates of 48. How many crates are filled?',
        3312, 48),
    addPlain('dvb91',
        'How many whole weeks are in 500 days and how many days are left over? Give the answer as a quotient or as a quotient and remainder.',
        500, 7),
    addPlain('dvb92',
        'A rope 925 centimetres long is cut into pieces of 25 centimetres. How many pieces are cut?',
        925, 25),
    addPlain('dvb93',
        'Is 846 ÷ 18 equal to 46 or to 47? Give the correct quotient.',
        846, 18),
  ];
}

// Number: Mental math percents. dvb94 to dvb111.
List<MathExercise> _mpB() {
  const t = 'Mental math percents';
  const hint = 'Find 10% first, then build the percent you need.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb94',
        'A shirt costs \$80. It is on sale for 25% off. What is the sale price, in dollars?',
        60, [
      '25% of 80 is 80 ÷ 4 = 20.',
      'The sale price is 80 $minus 20 = 60 dollars.'
    ]),
    add('dvb95',
        'A meal costs \$40. A tip of 15% is added. How many dollars is the tip?',
        6, [
      '10% of 40 is 4 and 5% of 40 is 2.',
      '15% is 4 + 2 = 6 dollars.'
    ]),
    add('dvb96', 'What percent of 50 is 10? Give the percent as a number.',
        20, [
      '10 out of 50 is the same as 20 out of 100.',
      '20 out of 100 is 20 percent.'
    ]),
    add('dvb97',
        'In a class of 30 students, 10% are absent. How many students are absent?',
        3, [
      '10% of 30 is 30 ÷ 10 = 3.',
      'So 3 students are absent.'
    ]),
    add('dvb98',
        'A test has 40 questions. Mia gets 75% of them right. How many questions does she get right?',
        30, [
      '50% of 40 is 20 and 25% of 40 is 10.',
      '75% is 20 + 10 = 30 questions.'
    ]),
    add('dvb99',
        'A plant was 20 centimetres tall. It grows by 50%. How tall is it now, in centimetres?',
        30, [
      '50% of 20 is 20 ÷ 2 = 10.',
      'The new height is 20 + 10 = 30 centimetres.'
    ]),
    add('dvb100',
        'Ten percent of 300 is 30. Use this to find ninety percent of 300.',
        270, [
      'Ninety percent is 100% take away 10%.',
      '300 $minus 30 = 270.'
    ]),
    add('dvb101',
        'A bicycle costs \$250. It is reduced by 20% in a sale. How many dollars are taken off?',
        50, [
      '10% of 250 is 25.',
      '20% is 2 × 25 = 50 dollars.'
    ]),
    add('dvb102',
        'Noah saves 30% of the 90 dollars he earns. How many dollars does he save?',
        27, [
      '10% of 90 is 9.',
      '30% is 3 × 9 = 27 dollars.'
    ]),
    add('dvb103',
        'After a 50% discount, a toy costs \$15. What was its price before the discount, in dollars?',
        30, [
      'After half is taken off, half of the price is left, and that half is 15 dollars.',
      'The full price was 2 × 15 = 30 dollars.'
    ]),
    add('dvb104',
        'Of the 200 marbles in a jar, 45% are red. How many marbles are red?',
        90, [
      '10% of 200 is 20, so 40% is 4 × 20 = 80.',
      '5% of 200 is 10, so 45% is 80 + 10 = 90 marbles.'
    ]),
    add('dvb105', 'What is 5% of 60 plus 5% of 40?', 5, [
      '5% of 60 is 3 and 5% of 40 is 2.',
      '3 + 2 = 5.'
    ]),
    add('dvb106',
        'A school has 400 students. 25% of the students ride a bus. How many students ride a bus?',
        100, [
      '25% is one quarter.',
      '400 ÷ 4 = 100 students.'
    ]),
    add('dvb107',
        'Ben scored 80% on a test marked out of 25. How many marks did Ben get?',
        20, [
      '10% of 25 is 2.5.',
      '80% is 8 × 2.5 = 20 marks.'
    ]),
    add('dvb108',
        'A battery starts fully charged. After some use, 35% of the charge is gone. What percent of the charge is left?',
        65, [
      'A full battery is 100%.',
      '100 $minus 35 = 65 percent left.'
    ]),
    add('dvb109',
        'Two shirts cost \$50 each. Both are on sale for 20% off. How many dollars are saved in total?',
        20, [
      '20% of 50 is 10, so 10 dollars are saved on one shirt.',
      'Two shirts save 2 × 10 = 20 dollars.'
    ]),
    add('dvb110',
        'What percent of one dollar is 25 cents? Give the percent as a number.',
        25, [
      'One dollar is 100 cents.',
      '25 out of 100 is 25 percent.'
    ]),
    add('dvb111',
        'A rope is 80 metres long. 15% of the rope is cut off. How many metres are cut off?',
        12, [
      '10% of 80 is 8 and 5% of 80 is 4.',
      '15% is 8 + 4 = 12 metres.'
    ]),
  ];
}

// Number: Multiplying 3 digit numbers. dvb112 to dvb127.
List<MathExercise> _m3B() {
  const t = 'Multiplying 3 digit numbers';
  const hint =
      'Multiply by the ones, then the tens, then the hundreds, and add the parts.';
  MathExercise add(String id, String q, int a, int b) => _d(
      id: id,
      strand: Strand.number,
      topic: t,
      q: q,
      v: (a * b).toDouble(),
      steps: multStepsBig(a, b),
      hint: hint);
  return [
    add('dvb112',
        'A stadium has 235 rows with 124 seats in each row. How many seats are there in all?',
        124, 235),
    add('dvb113',
        'A book has 148 pages with 312 words on each page. How many words are in the book in all?',
        312, 148),
    _d(
        id: 'dvb114',
        strand: Strand.number,
        topic: t,
        q: 'A number times 215 equals 55,900. What is the number?',
        v: 260,
        steps: [
          'Divide the total by 215: 55,900 ÷ 215 = 260.',
          'Check: 215 × 260 = 55,900.'
        ],
        hint: hint),
    add('dvb115',
        'Check this multiplication: 432 × 56 = 23,192. What is the correct product?',
        432, 56),
    add('dvb116',
        'A rectangular field is 245 metres long and 132 metres wide. What is its area in square metres?',
        245, 132),
    add('dvb117',
        'Tickets cost \$128 each. A school buys 245 tickets. How many dollars do the tickets cost in all?',
        128, 245),
    add('dvb118',
        'A train travels 186 kilometres each day. How far does it travel in 275 days, in kilometres?',
        186, 275),
    add('dvb119',
        'There are 436 shelves with 129 books on each shelf. How many books are there in all?',
        436, 129),
    add('dvb120', 'Multiply 518 by 274.', 518, 274),
    _d(
        id: 'dvb121',
        strand: Strand.number,
        topic: t,
        q: 'Which product is larger, 315 × 208 or 289 × 225? Give the larger product.',
        v: 65520,
        steps: [
          '315 × 208 = 65,520.',
          '289 × 225 = 65,025, and 65,520 is larger than 65,025.'
        ],
        hint: hint),
    add('dvb122',
        'A factory makes 347 toys each week. How many toys does it make in 52 weeks?',
        347, 52),
    add('dvb123', 'Work out the product of 625 and 176.', 625, 176),
    add('dvb124',
        'A farmer packs 158 oranges into each of 324 crates. How many oranges are packed in all?',
        158, 324),
    _d(
        id: 'dvb125',
        strand: Strand.number,
        topic: t,
        q: 'Some boxes each hold 216 marbles. In all there are 46,656 marbles. How many boxes are there?',
        v: 216,
        steps: [
          'Divide the total by 216: 46,656 ÷ 216 = 216.',
          'Check: 216 × 216 = 46,656.'
        ],
        hint: hint),
    add('dvb126',
        'A student estimated 498 × 62 as 30,000 and wrote 30,000 as the answer. What is the exact product?',
        498, 62),
    add('dvb127',
        'A printer prints 215 pages per hour. How many pages does it print in 168 hours?',
        215, 168),
  ];
}

// Number: Multiplying by tenths. dvb128 to dvb134.
List<MathExercise> _mtB() {
  const t = 'Multiplying by tenths';
  const hint = 'Multiplying by a tenth moves every digit one place smaller.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb128',
        'A ribbon is 96 centimetres long. A piece that is 0.3 of the ribbon is cut off. How long is the piece, in centimetres?',
        28.8, [
      'Work out 96 × 3 = 288.',
      'Tenths make it ten times smaller: 288 ÷ 10 = 28.8.'
    ]),
    add('dvb129', 'Multiply 74 by 0.6.', 44.4, [
      'Work out 74 × 6 = 444.',
      'Tenths make it ten times smaller: 444 ÷ 10 = 44.4.'
    ]),
    add('dvb130',
        'A bag of rice weighs 45 kilograms. A smaller bag weighs 0.2 as much as the big bag. How many kilograms does the smaller bag weigh?',
        9, [
      'Work out 45 × 2 = 90.',
      'Tenths make it ten times smaller: 90 ÷ 10 = 9.'
    ]),
    add('dvb131', 'What is one tenth of 538?', 53.8, [
      'One tenth means dividing by 10.',
      '538 ÷ 10 = 53.8.'
    ]),
    add('dvb132',
        'A student multiplied 63 by 0.1 and got 630. What is the correct answer?',
        6.3, [
      'Multiplying by 0.1 makes a number ten times smaller, not bigger.',
      '63 ÷ 10 = 6.3.'
    ]),
    add('dvb133',
        'A car travels 82 kilometres in one hour at a steady speed. How far does it travel in 0.5 of an hour, in kilometres?',
        41, [
      '0.5 of an hour is half an hour.',
      '82 ÷ 2 = 41.'
    ]),
    add('dvb134', '0.4 times a number is 28. What is the number?', 70, [
      'Undo the multiplying: 28 ÷ 0.4.',
      '28 ÷ 0.4 is the same as 280 ÷ 4 = 70.'
    ]),
  ];
}

// Number: Multiplying decimals. dvb135 to dvb141.
List<MathExercise> _mdB() {
  const t = 'Multiplying decimals';
  const hint = 'Multiply as whole numbers first, then place the decimal point.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb135',
        'One bag of sand weighs 4.6 kilograms. How many kilograms do 7 bags of sand weigh?',
        32.2, [
      'Multiply as whole numbers: 46 × 7 = 322.',
      '4.6 has one decimal place, so the answer is 32.2.'
    ]),
    add('dvb136',
        'Ribbon costs \$1.35 for each metre. How many dollars do 4 metres of ribbon cost?',
        5.4, [
      'Multiply as whole numbers: 135 × 4 = 540.',
      '1.35 has two decimal places, so the answer is 5.40, written as 5.4 dollars.'
    ]),
    add('dvb137',
        'A garden bed is 2.4 metres long and 0.5 metres wide. What is its area in square metres?',
        1.2, [
      'Multiply as whole numbers: 24 × 5 = 120.',
      'The factors have two decimal places in all, so the answer is 1.20, written as 1.2.'
    ]),
    add('dvb138',
        'A student worked out 3.2 × 4 and got 128. What is the correct answer?',
        12.8, [
      'Multiply as whole numbers: 32 × 4 = 128.',
      '3.2 has one decimal place, so the answer is 12.8.'
    ]),
    add('dvb139', 'Work out 0.45 × 6.', 2.7, [
      'Multiply as whole numbers: 45 × 6 = 270.',
      '0.45 has two decimal places, so the answer is 2.70, written as 2.7.'
    ]),
    add('dvb140',
        'Sara buys 3 notebooks that cost \$2.45 each. How many dollars does she spend in all?',
        7.35, [
      'Multiply as whole numbers: 245 × 3 = 735.',
      '2.45 has two decimal places, so she spends 7.35 dollars.'
    ]),
    add('dvb141',
        'A decimal multiplied by 5 gives 6.5. What is the decimal?', 1.3, [
      'Undo the multiplying: 6.5 ÷ 5.',
      '6.5 ÷ 5 = 1.3, and checking gives 1.3 × 5 = 6.5.'
    ]),
  ];
}

// Number: Multiplying fractions by a whole number. dvb142 to dvb156.
List<MathExercise> _mfB() {
  const t = 'Multiplying fractions by a whole number';
  const hint = 'Multiply the whole number by the top, then divide by the bottom.';
  MathExercise addF(String id, String q, double v, String ans,
          List<String> distractors, List<String> steps) =>
      _d(
          id: id,
          strand: Strand.number,
          topic: t,
          q: q,
          v: v,
          ans: ans,
          distractors: distractors,
          steps: steps,
          hint: hint);
  MathExercise addN(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    addF(
        'dvb142',
        'Each lap of a track is 3/4 of a kilometre. How many kilometres does Jay run in 6 laps?',
        4.5,
        '4 1/2',
        ['4 1/4', '5 1/2', '3 3/4'], [
      'Multiply the top: 6 × 3 = 18, giving 18/4.',
      '18/4 simplifies to 9/2, which is 4 1/2.'
    ]),
    addF(
        'dvb143',
        'A jug holds 2/3 of a litre. How many litres do 5 jugs hold?',
        10 / 3,
        '3 1/3',
        ['3 2/3', '2 1/3', '4 1/3'], [
      'Multiply the top: 5 × 2 = 10, giving 10/3.',
      '10/3 is 3 1/3.'
    ]),
    addF(
        'dvb144',
        'Maya drinks 2/5 of a litre of water each hour. How many litres does she drink in 4 hours?',
        1.6,
        '1 3/5',
        ['1 2/5', '2 3/5', '1 1/5'], [
      'Multiply the top: 4 × 2 = 8, giving 8/5.',
      '8/5 is 1 3/5.'
    ]),
    addF(
        'dvb145',
        'A bus travels 5/6 of a kilometre each minute. How many kilometres does it travel in 8 minutes?',
        20 / 3,
        '6 2/3',
        ['6 1/3', '7 1/6', '5 2/3'], [
      'Multiply the top: 8 × 5 = 40, giving 40/6.',
      '40/6 simplifies to 20/3, which is 6 2/3.'
    ]),
    addN('dvb146', 'How many groups of 3/8 are there in 2 1/4?', 6, [
      'Write 2 1/4 in eighths: 2 1/4 = 9/4 = 18/8.',
      '18/8 ÷ 3/8 = 18 ÷ 3 = 6.'
    ]),
    addF(
        'dvb147',
        'Add 4/9 to itself 3 times. What is the total?',
        4 / 3,
        '1 1/3',
        ['1 2/9', '2 1/3', '4/9'], [
      'Adding 4/9 three times is 3 × 4/9 = 12/9.',
      '12/9 simplifies to 4/3, which is 1 1/3.'
    ]),
    addF(
        'dvb148',
        'Seven friends each eat 2/9 of a pizza. How many pizzas do they eat in all?',
        14 / 9,
        '1 5/9',
        ['1 2/9', '2 5/9', '5/9'], [
      'Multiply the top: 7 × 2 = 14, giving 14/9.',
      '14/9 is 1 5/9.'
    ]),
    addF(
        'dvb149',
        'A ribbon 5/8 of a metre long is laid end to end 4 times. What is the total length, in metres?',
        2.5,
        '2 1/2',
        ['2 1/8', '3 1/2', '1 5/8'], [
      'Multiply the top: 4 × 5 = 20, giving 20/8.',
      '20/8 simplifies to 5/2, which is 2 1/2.'
    ]),
    addF(
        'dvb150',
        'Which is more, 4 groups of 2/5 or 3 groups of 3/5? Give the larger amount.',
        1.8,
        '1 4/5',
        ['1 3/5', '2 1/5', '9/10'], [
      '4 groups of 2/5 is 8/5, which is 1 3/5.',
      '3 groups of 3/5 is 9/5, which is 1 4/5, and that is more.'
    ]),
    addF(
        'dvb151',
        'A student worked out 5 × 1/3 and wrote 5/15. What is the correct answer?',
        5 / 3,
        '1 2/3',
        ['1 1/3', '2 2/3', '4/5'], [
      'Multiply the whole number by the top only: 5 × 1 = 5, giving 5/3.',
      '5/3 is 1 2/3.'
    ]),
    addN(
        'dvb152',
        'A plant grows 1/4 of a centimetre each day. How many centimetres does it grow in 12 days?',
        3, [
      'Multiply the top: 12 × 1 = 12, giving 12/4.',
      '12/4 = 3.'
    ]),
    addF(
        'dvb153',
        'Each batch of play dough needs 3/10 of a kilogram of flour. How many kilograms do 6 batches need?',
        1.8,
        '1 4/5',
        ['1 3/10', '2 2/5', '4/5'], [
      'Multiply the top: 6 × 3 = 18, giving 18/10.',
      '18/10 simplifies to 9/5, which is 1 4/5.'
    ]),
    addF(
        'dvb154',
        'What is 2/7 taken 8 times?',
        16 / 7,
        '2 2/7',
        ['2 4/7', '1 5/7', '3 1/7'], [
      'Multiply the top: 8 × 2 = 16, giving 16/7.',
      '16/7 is 2 2/7.'
    ]),
    addF(
        'dvb155',
        'Four children each get 3/8 of a melon. How many melons are used in all?',
        1.5,
        '1 1/2',
        ['1 1/8', '2 1/4', '3/4'], [
      'Multiply the top: 4 × 3 = 12, giving 12/8.',
      '12/8 simplifies to 3/2, which is 1 1/2.'
    ]),
    addF(
        'dvb156',
        'A tank is filled by buckets of 4/5 of a litre. Nine buckets are poured in. How many litres of water are in the tank?',
        7.2,
        '7 1/5',
        ['7 4/5', '6 3/5', '8 1/5'], [
      'Multiply the top: 9 × 4 = 36, giving 36/5.',
      '36/5 is 7 1/5.'
    ]),
  ];
}

// Number: Prime factorization. dvb157 to dvb164.
List<MathExercise> _pfB() {
  const t = 'Prime factorization';
  const hint = 'Keep breaking the factors down until only primes are left.';
  MathExercise addS(String id, String q, double v, String ans,
          List<String> distractors, List<String> steps) =>
      _d(
          id: id,
          strand: Strand.number,
          topic: t,
          q: q,
          v: v,
          ans: ans,
          distractors: distractors,
          steps: steps,
          hint: hint);
  MathExercise addN(String id, String q, double v, List<String> steps,
          {List<double>? deltas}) =>
      _d(
          id: id,
          strand: Strand.number,
          topic: t,
          q: q,
          v: v,
          deltas: deltas,
          steps: steps,
          hint: hint);
  return [
    addN('dvb157',
        'The prime factorization of a number is 2 × 3 × 11. What is the number?',
        66, [
      'Multiply the primes in pairs: 2 × 3 = 6.',
      '6 × 11 = 66.'
    ]),
    addN('dvb158',
        'How many prime factors does 72 have, counting repeats?', 5, [
      '72 = 2 × 2 × 2 × 3 × 3.',
      'Counting the primes in the list gives 5 prime factors.'
    ]),
    addS(
        'dvb159',
        'A teacher writes 96 on the board. Which list gives the prime factors of 96?',
        96,
        '2 × 2 × 2 × 2 × 2 × 3',
        ['2 × 2 × 2 × 3 × 3', '2 × 48', '4 × 4 × 6'], [
      'Break 96 into factors: 96 = 8 × 12.',
      '8 = 2 × 2 × 2 and 12 = 2 × 2 × 3, giving 2 × 2 × 2 × 2 × 2 × 3.'
    ]),
    addS(
        'dvb160',
        'Use division by primes. Write 78 as a product of prime numbers.',
        78,
        '2 × 3 × 13',
        ['2 × 39', '3 × 26', '6 × 13'], [
      'Divide 78 by 2 to get 39, then divide 39 by 3 to get 13.',
      '13 is prime, so 78 = 2 × 3 × 13.'
    ]),
    addN('dvb161',
        'The prime factorization of 90 is written as 2 × 3 × 3 × □. What is the missing prime?',
        5, [
      '2 × 3 × 3 = 18.',
      '90 ÷ 18 = 5, and 5 is prime.'
    ]),
    addN('dvb162',
        'Which number has the prime factorization 3 × 3 × 5 × 5? Give the number.',
        225, [
      'Multiply in pairs: 3 × 3 = 9 and 5 × 5 = 25.',
      '9 × 25 = 225.'
    ], deltas: [10, -10, 25, -25]),
    addS(
        'dvb163',
        'Liam wrote 40 as 2 × 2 × 10. Which factorization fixes his mistake?',
        40,
        '2 × 2 × 2 × 5',
        ['2 × 2 × 10', '4 × 10', '2 × 20'], [
      'The factor 10 is not prime: 10 = 2 × 5.',
      'Putting it back gives 2 × 2 × 2 × 5.'
    ]),
    addS(
        'dvb164',
        'Find the prime factorization of 144. Write it as a product of primes.',
        144,
        '2 × 2 × 2 × 2 × 3 × 3',
        ['2 × 2 × 2 × 3 × 3', '12 × 12', '2 × 2 × 2 × 2 × 9'], [
      'Break 144 into factors: 144 = 16 × 9.',
      '16 = 2 × 2 × 2 × 2 and 9 = 3 × 3.'
    ]),
  ];
}

// Number: Ratios. dvb165 to dvb172.
List<MathExercise> _raB() {
  const t = 'Ratios';
  const hint = 'Find what one part is worth first.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb165',
        'The ratio of cats to dogs in a shelter is 3:2. There are 45 animals in all. How many cats are there?',
        27, [
      'There are 3 + 2 = 5 parts in all, so 1 part is 45 ÷ 5 = 9.',
      'Cats have 3 parts: 3 × 9 = 27.'
    ]),
    add('dvb166',
        'The ratio of red pens to blue pens is 7:4. There are 12 more red pens than blue pens. How many red pens are there?',
        28, [
      'The difference is 7 $minus 4 = 3 parts, and 3 parts is 12, so 1 part is 12 ÷ 3 = 4.',
      'Red pens have 7 parts: 7 × 4 = 28.'
    ]),
    _d(
        id: 'dvb167',
        strand: Strand.number,
        topic: t,
        q: 'Write 15:25 as a ratio in its simplest form.',
        v: 0,
        ans: '3:5',
        distractors: ['5:3', '3:4', '15:5'],
        steps: [
          'Both numbers divide by 5.',
          '15 ÷ 5 = 3 and 25 ÷ 5 = 5, giving the ratio 3:5.'
        ],
        hint: 'Divide both sides of the ratio by the same number.'),
    add('dvb168',
        'A juice mix uses syrup and water in the ratio 1:6. How many millilitres of syrup are in 350 millilitres of the mix?',
        50, [
      'There are 1 + 6 = 7 parts in all, so 1 part is 350 ÷ 7 = 50.',
      'Syrup has 1 part, so there are 50 millilitres of syrup.'
    ]),
    add('dvb169',
        'For every 5 laps Ben swims, Cara swims 3 laps. Ben swims 25 laps. How many laps does Cara swim?',
        15, [
      'Ben swims 25 ÷ 5 = 5 sets of his 5 laps.',
      'Cara swims 5 × 3 = 15 laps.'
    ]),
    add('dvb170',
        'Fruit is packed in the ratio of 2 apples to 3 bananas to 4 oranges. There are 36 fruits in all. How many bananas are there?',
        12, [
      'There are 2 + 3 + 4 = 9 parts in all, so 1 part is 36 ÷ 9 = 4.',
      'Bananas have 3 parts: 3 × 4 = 12.'
    ]),
    add('dvb171',
        'The ratio 4:7 is equivalent to a ratio with 21 as its second number. What is its first number?',
        12, [
      'The second number grew from 7 to 21, which is 3 times as big.',
      'The first number also grows 3 times: 4 × 3 = 12.'
    ]),
    add('dvb172',
        'In a class, the ratio of girls to boys is 5:4. There are 20 girls. How many boys are in the class?',
        16, [
      'Girls have 5 parts and 5 parts is 20, so 1 part is 20 ÷ 5 = 4.',
      'Boys have 4 parts: 4 × 4 = 16.'
    ]),
  ];
}

// Number: Unit rates. dvb173 to dvb179.
List<MathExercise> _urB() {
  const t = 'Unit rates';
  const hint = 'Divide the total by the number of units.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.number, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb173',
        'A pack of 8 batteries costs \$12. How many dollars does each battery cost?',
        1.5, [
      'Divide the total cost by the number of batteries: 12 ÷ 8.',
      '12 ÷ 8 = 1.5 dollars for each battery.'
    ]),
    add('dvb174',
        'A runner covers 400 metres in 80 seconds at a steady pace. How many metres does she cover in one second?',
        5, [
      'Divide the distance by the time: 400 ÷ 80.',
      '400 ÷ 80 = 5 metres in one second.'
    ]),
    add('dvb175',
        'Sara reads 18 pages in 12 minutes at a steady pace. How many pages does she read in one minute?',
        1.5, [
      'Divide the pages by the minutes: 18 ÷ 12.',
      '18 ÷ 12 = 1.5 pages in one minute.'
    ]),
    add('dvb176',
        'One litre of paint covers 9 square metres of wall. How many litres are needed to cover 63 square metres?',
        7, [
      'Divide the wall area by the area one litre covers: 63 ÷ 9.',
      '63 ÷ 9 = 7 litres.'
    ]),
    add('dvb177',
        'A machine fills 240 bottles in 6 minutes. How many bottles does it fill in one minute?',
        40, [
      'Divide the bottles by the minutes: 240 ÷ 6.',
      '240 ÷ 6 = 40 bottles in one minute.'
    ]),
    add('dvb178',
        'A heart beats 210 times in 3 minutes. How many times does it beat in one minute?',
        70, [
      'Divide the beats by the minutes: 210 ÷ 3.',
      '210 ÷ 3 = 70 beats in one minute.'
    ]),
    add('dvb179',
        'Tom earns \$96 for 8 hours of work. How many dollars does he earn for one hour of work?',
        12, [
      'Divide the pay by the hours: 96 ÷ 8.',
      '96 ÷ 8 = 12 dollars for one hour.'
    ]),
  ];
}

// Number: Whole numbers to 1,000,000. dvb180 to dvb187.
List<MathExercise> _wnB() {
  const t = 'Whole numbers to 1,000,000';
  const hint = 'Look at the place of the digit.';
  MathExercise add(String id, String q, double v, List<String> steps,
          {List<double>? deltas, String? ans, List<String>? distractors}) =>
      _d(
          id: id,
          strand: Strand.number,
          topic: t,
          q: q,
          v: v,
          ans: ans,
          distractors: distractors,
          deltas: deltas,
          steps: steps,
          hint: hint);
  return [
    add('dvb180',
        'What is 458,392 rounded to the nearest ten thousand?', 460000, [
      'Look at the thousands digit of 458,392, which is 8.',
      '8 is 5 or more, so the ten thousands digit rounds up and 458,392 becomes 460,000.'
    ], deltas: [10000, -10000, 1000, -1000]),
    add('dvb181',
        'Which digit is in the hundred thousands place in 726,481?', 7, [
      'Count the places from the right: ones, tens, hundreds, thousands, ten thousands, hundred thousands.',
      'The digit in the hundred thousands place is 7.'
    ], deltas: [1, -1, 2, -2]),
    add('dvb182',
        'A number is written as 300,000 + 40,000 + 5,000 + 200 + 60 + 8. What is the number?',
        345268, [
      'Add the parts by place value: 300,000 + 40,000 = 340,000, then + 5,000 = 345,000.',
      '345,000 + 200 + 60 + 8 = 345,268.'
    ], deltas: [1000, -1000, 100, -100]),
    add('dvb183', 'How much larger is 802,415 than 802,154?', 261, [
      'Subtract the smaller number from the larger one.',
      '802,415 $minus 802,154 = 261.'
    ]),
    add('dvb184',
        'Which of these numbers is the smallest: 519,208, 519,280, or 518,920? Give the smallest number.',
        518920, [
      'Compare the hundred thousands and ten thousands first: 518,920 starts with 518 while the others start with 519.',
      'So 518,920 is the smallest.'
    ], ans: '518,920', distractors: ['519,208', '519,280', '591,208']),
    add('dvb185',
        'What is six hundred four thousand, thirty five written in digits?',
        604035, [
      'Six hundred four thousand is 604,000.',
      'Add thirty five: 604,000 + 35 = 604,035.'
    ], ans: '604,035', distractors: ['640,035', '604,305', '64,035']),
    add('dvb186',
        'The population of a town is 385,617 people. What is the value of the digit 8 in that number?',
        80000, [
      'In 385,617 the digit 8 sits in the ten thousands place.',
      'Its value is 8 × 10,000 = 80,000.'
    ], deltas: [10000, -10000, 1000, -1000]),
    add('dvb187',
        'A number has 5 hundred thousands, 2 ten thousands, 9 thousands, 0 hundreds, 4 tens, and 1 one. What is the number?',
        529041, [
      'Write the digits in place order: 5, then 2, then 9, then 0, then 4, then 1.',
      'The number is 529,041.'
    ], ans: '529,041', distractors: ['529,401', '592,041', '529,014']),
  ];
}

// Spatial: Area of a parallelogram. dvb188 to dvb194.
List<MathExercise> _apB() {
  const t = 'Area of a parallelogram';
  const hint = 'Area of a parallelogram is base times height.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.spatial, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb188',
        'A parallelogram has an area of 96 square centimetres and a base of 12 centimetres. What is its height, in centimetres?',
        8, [
      'Height is area divided by base.',
      '96 ÷ 12 = 8.'
    ]),
    add('dvb189',
        'A tile shaped like a parallelogram has a base of 9 centimetres and a height of 7 centimetres. What is the area of the tile, in square centimetres?',
        63, [
      'Multiply base by height.',
      '9 × 7 = 63.'
    ]),
    add('dvb190',
        'Parallelogram A has a base of 10 centimetres and a height of 6 centimetres. Parallelogram B has a base of 12 centimetres and a height of 4 centimetres. Which area is larger? Give the larger area in square centimetres.',
        60, [
      'Area A is 10 × 6 = 60 and area B is 12 × 4 = 48.',
      '60 is larger than 48.'
    ]),
    add('dvb191',
        'A parallelogram has a base of 8 centimetres and a height of 5 centimetres. A second parallelogram has double the base and the same height. What is the area of the second parallelogram, in square centimetres?',
        80, [
      'Double the base is 2 × 8 = 16 centimetres.',
      'Its area is 16 × 5 = 80.'
    ]),
    add('dvb192',
        'A rug shaped like a parallelogram covers part of a floor. Its base is 3 metres and its height is 2 metres. How many square metres does the rug cover?',
        6, [
      'Multiply base by height.',
      '3 × 2 = 6.'
    ]),
    add('dvb193',
        'To find the area of a parallelogram with base 14 centimetres and height 6 centimetres, a student added 14 and 6 and got 20. What is the correct area in square centimetres?',
        84, [
      'Area is found by multiplying, not adding.',
      '14 × 6 = 84.'
    ]),
    add('dvb194',
        'A parallelogram has a base of 15 centimetres. Its height is one third of its base. What is its area in square centimetres?',
        75, [
      'The height is 15 ÷ 3 = 5 centimetres.',
      'The area is 15 × 5 = 75.'
    ]),
  ];
}

// Spatial: Area of a trapezoid. dvb195 to dvb201.
List<MathExercise> _atB() {
  const t = 'Area of a trapezoid';
  const hint = 'Add the two bases, halve the sum, then multiply by the height.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.spatial, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb195',
        'A trapezoid has a height of 6 centimetres, one base of 7 centimetres, and an area of 60 square centimetres. What is the other base, in centimetres?',
        13, [
      'The sum of the bases is 2 × 60 ÷ 6 = 20.',
      'The other base is 20 $minus 7 = 13.'
    ]),
    add('dvb196',
        'A sign shaped like a trapezoid has bases 30 centimetres and 22 centimetres and a height of 12 centimetres. What is its area in square centimetres?',
        312, [
      'Add the bases and halve: (30 + 22) ÷ 2 = 26.',
      'Multiply by the height: 26 × 12 = 312.'
    ]),
    add('dvb197',
        'Find the area of a trapezoid whose two parallel sides are 9 centimetres and 13 centimetres and whose height is 8 centimetres.',
        88, [
      'Add the parallel sides and halve: (9 + 13) ÷ 2 = 11.',
      'Multiply by the height: 11 × 8 = 88.'
    ]),
    add('dvb198',
        'A student multiplied the two bases and the height of a trapezoid with bases 6 centimetres and 4 centimetres and a height of 5 centimetres, getting 120. What is the correct area?',
        25, [
      'Add the bases and halve: (6 + 4) ÷ 2 = 5.',
      'Multiply by the height: 5 × 5 = 25.'
    ]),
    add('dvb199',
        'A garden plot shaped like a trapezoid has parallel sides of 15 metres and 9 metres. The distance between them is 6 metres. What is the area of the plot, in square metres?',
        72, [
      'Add the parallel sides and halve: (15 + 9) ÷ 2 = 12.',
      'Multiply by the distance between them: 12 × 6 = 72.'
    ]),
    add('dvb200',
        'Two identical trapezoids, each with bases 8 centimetres and 6 centimetres and a height of 5 centimetres, are joined to make a parallelogram. What is the area of the parallelogram, in square centimetres?',
        70, [
      'One trapezoid has area (8 + 6) ÷ 2 × 5 = 35.',
      'Two of them make 2 × 35 = 70.'
    ]),
    add('dvb201',
        'The area of a trapezoid is 54 square centimetres. Its bases are 10 centimetres and 8 centimetres. How far apart are the two bases, in centimetres?',
        6, [
      'The sum of the bases is 10 + 8 = 18, and half of that is 9.',
      'The height is 54 ÷ 9 = 6, and the bases are that far apart.'
    ]),
  ];
}

// Spatial: Surface area of a rectangular prism. dvb202 to dvb208.
List<MathExercise> _saB() {
  const t = 'Surface area of a rectangular prism';
  const hint = 'Find the area of each face and add them all.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.spatial, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb202',
        'An open top box is 6 centimetres long, 4 centimetres wide, and 3 centimetres tall. What is the surface area of the outside, counting the bottom but not a lid, in square centimetres?',
        84, [
      'The bottom is 6 × 4 = 24. The two long sides are 6 × 3 = 18 each and the two short sides are 4 × 3 = 12 each.',
      'Add them: 24 + 18 + 18 + 12 + 12 = 84.'
    ]),
    add('dvb203',
        'Each face of a cube is a square with side 6 centimetres. What is the total surface area of the cube, in square centimetres?',
        216, [
      'One face has area 6 × 6 = 36.',
      'A cube has 6 faces: 6 × 36 = 216.'
    ]),
    add('dvb204',
        'A rectangular prism has a surface area of 108 square centimetres. It is 6 centimetres long and 3 centimetres wide. How tall is it, in centimetres?',
        4, [
      'The top and bottom faces are 6 × 3 = 18 each, using 36 of the surface area. The side faces share the rest: 108 $minus 36 = 72.',
      'The four sides wrap a distance of 2 × (6 + 3) = 18, so the height is 72 ÷ 18 = 4.'
    ]),
    add('dvb205',
        'A fish tank with no lid is 40 centimetres long, 25 centimetres wide, and 30 centimetres tall. How much glass is used, in square centimetres?',
        4900, [
      'The bottom is 40 × 25 = 1000. The front and back are 40 × 30 = 1200 each and the two ends are 25 × 30 = 750 each.',
      'Add them: 1000 + 1200 + 1200 + 750 + 750 = 4900.'
    ]),
    add('dvb206',
        'Two cubes with edges of 3 centimetres are joined face to face. What is the surface area of the new solid, in square centimetres?',
        90, [
      'The joined solid is a prism 6 centimetres long, 3 centimetres wide, and 3 centimetres tall.',
      'Its surface area is 2 × (6 × 3 + 6 × 3 + 3 × 3) = 2 × 45 = 90.'
    ]),
    add('dvb207',
        'A wooden crate is 8 centimetres long, 6 centimetres wide, and 5 centimetres tall. How many square centimetres must be painted to cover the whole outside of the crate?',
        236, [
      'The face pairs are 8 × 6 = 48, 8 × 5 = 40, and 6 × 5 = 30.',
      'Double and add: 2 × (48 + 40 + 30) = 2 × 118 = 236.'
    ]),
    add('dvb208',
        'A net of a rectangular prism has faces with areas 20, 20, 15, 15, 12, and 12 square centimetres. What is the surface area of the prism, in square centimetres?',
        94, [
      'Surface area is the sum of all the face areas in the net.',
      '20 + 20 + 15 + 15 + 12 + 12 = 94.'
    ]),
  ];
}

// Spatial: Volume of a rectangular prism. dvb209 to dvb215.
List<MathExercise> _vpB() {
  const t = 'Volume of a rectangular prism';
  const hint = 'Volume is length times width times height.';
  MathExercise add(String id, String q, double v, List<String> steps) => _d(
      id: id, strand: Strand.spatial, topic: t, q: q, v: v, steps: steps, hint: hint);
  return [
    add('dvb209',
        'A rectangular prism has a volume of 210 cubic centimetres. It is 7 centimetres wide and 5 centimetres high. How long is it, in centimetres?',
        6, [
      'Width times height is 7 × 5 = 35.',
      'The length is 210 ÷ 35 = 6.'
    ]),
    add('dvb210',
        'A water tank is 9 centimetres long, 4 centimetres wide, and 6 centimetres high. How many cubic centimetres of water does it hold when full?',
        216, [
      'Multiply length by width: 9 × 4 = 36.',
      'Multiply by height: 36 × 6 = 216.'
    ]),
    add('dvb211',
        'How many cubes with edges of 2 centimetres fit inside a box that is 8 centimetres long, 6 centimetres wide, and 4 centimetres high?',
        24, [
      'The box has volume 8 × 6 × 4 = 192 and each small cube has volume 2 × 2 × 2 = 8.',
      '192 ÷ 8 = 24 cubes fit.'
    ]),
    add('dvb212',
        'The base of a rectangular prism has an area of 24 square centimetres. The prism is 7 centimetres high. What is its volume in cubic centimetres?',
        168, [
      'Volume is the base area times the height.',
      '24 × 7 = 168.'
    ]),
    add('dvb213',
        'Box A is 5 centimetres by 4 centimetres by 6 centimetres. Box B is 8 centimetres by 3 centimetres by 4 centimetres. How much greater is the volume of Box A than the volume of Box B, in cubic centimetres?',
        24, [
      'Box A has volume 5 × 4 × 6 = 120 and Box B has volume 8 × 3 × 4 = 96.',
      'The difference is 120 $minus 96 = 24.'
    ]),
    add('dvb214',
        'A student found the volume of a prism that is 7 centimetres long, 5 centimetres wide, and 3 centimetres high by adding the sides, getting 15. What is the correct volume?',
        105, [
      'Volume is found by multiplying, not adding.',
      '7 × 5 × 3 = 105.'
    ]),
    add('dvb215',
        'A toy chest is 10 centimetres long, 6 centimetres wide, and 5 centimetres high. What is its volume in cubic centimetres?',
        300, [
      'Multiply length by width: 10 × 6 = 60.',
      'Multiply by height: 60 × 5 = 300.'
    ]),
  ];
}
