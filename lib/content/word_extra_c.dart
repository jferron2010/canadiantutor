// Extra word problems, pack C: senior grades 9 to 12.
// Deepens every small word problem pool in those grades to at
// least ten items per topic. Answers are computed in code from
// the operands, never typed twice. All user facing text avoids
// dashes; a minus sign always uses the Unicode minus.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

String _n(num v) => fmtNum(v.toDouble());

String _f4(num v) {
  final r = (v * 10000).round() / 10000;
  var s = r.toStringAsFixed(4);
  while (s.endsWith('0')) {
    s = s.substring(0, s.length - 1);
  }
  if (s.endsWith('.')) s = s.substring(0, s.length - 1);
  return s.replaceAll('-', minus);
}

String _si(num v) => v < 0 ? '$minus ${_n(v.abs())}' : _n(v);
String _term(num v) => v >= 0 ? '+ ${_n(v)}' : '$minus ${_n(v.abs())}';

double _r2(num v) => (v * 100).round() / 100;
double _r1(num v) => (v * 10).round() / 10;
double _rad(num deg) => deg * pi / 180;

int _fact(int n) {
  var out = 1;
  for (var i = 2; i <= n; i++) {
    out *= i;
  }
  return out;
}

int _nCr(int n, int r) => _fact(n) ~/ (_fact(r) * _fact(n - r));
int _nPr(int n, int r) => _fact(n) ~/ _fact(n - r);

List<MathExercise> get wordProblemsExtraC => [
  ..._g9Angles(1),
  ..._g9Linear(10),
  ..._g9PercentProp(19),
  ..._g9PercentChange(28),
  ..._g9Pythag(35),
  ..._g9Rearrange(44),
  ..._g9Scatter(53),
  ..._g9Interest(62),
  ..._g9Systems(71),
  ..._g9Volume(80),
  ..._g10Elevation(89),
  ..._g10Distance(96),
  ..._g10Quadratics(103),
  ..._g10Systems(110),
  ..._g11Annuities(117),
  ..._g11Sequences(125),
  ..._g11Functions(132),
  ..._g11Growth(140),
  ..._g12Expected(147),
  ..._g12Log(155),
  ..._g12Counting(163),
  ..._g12Vectors(170),
];

// ----------------------------------------------------------------
// Grade 9: Angle properties (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Angles(int base) {
  final out = <MathExercise>[];

  // Parallel lines cut by a transversal.
  const parallel = [
    (
      64,
      true,
      'Two parallel rails are cut by a straight crossing bar. One alternate interior angle measures 64 degrees. What is the size of the other alternate interior angle, in degrees?',
    ),
    (
      73,
      false,
      'Two parallel shelves are joined by a diagonal brace. An angle between a shelf and the brace measures 73 degrees on one side. What is the size of the co interior angle on the same side of the brace, in degrees?',
    ),
    (
      121,
      true,
      'Two parallel roads are crossed by one straight road. A corresponding angle at the first junction measures 121 degrees. What is the size of the corresponding angle at the second junction, in degrees?',
    ),
  ];
  for (var i = 0; i < parallel.length; i++) {
    final (ang, equal, q) = parallel[i];
    final ans = equal ? ang : 180 - ang;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Angle properties',
        question: q,
        answerValue: ans.toDouble(),
        steps: equal
            ? [
                'Angles in matching positions on parallel lines are equal.',
                'The other angle is also $ang degrees.',
              ]
            : [
                'Co interior angles on parallel lines add to 180 degrees.',
                '180 $minus $ang = $ans.',
                'The co interior angle is $ans degrees.',
              ],
        hint: equal
            ? 'Parallel lines keep matching angles equal.'
            : 'Angles on the same side inside parallel lines add to 180.',
      ),
    );
  }

  // Exterior angle of a triangle.
  const exterior = [
    (
      45,
      55,
      'A triangular kite frame has two remote interior angles of 45 degrees and 55 degrees at one corner. What is the exterior angle at that corner, in degrees?',
    ),
    (
      38,
      72,
      'In a triangular garden plot, the two remote interior angles at one corner measure 38 degrees and 72 degrees. What is the exterior angle at that corner, in degrees?',
    ),
    (
      64,
      49,
      'A triangular ramp support has two remote interior angles of 64 degrees and 49 degrees at its top corner. What is the exterior angle at that corner, in degrees?',
    ),
  ];
  for (var i = 0; i < exterior.length; i++) {
    final (a, b, q) = exterior[i];
    final ans = a + b;
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Angle properties',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'An exterior angle equals the sum of the two remote interior angles.',
          '$a + $b = $ans.',
          'The exterior angle is $ans degrees.',
        ],
        hint: 'Add the two remote interior angles.',
      ),
    );
  }

  // Complements and supplements.
  const compSupp = [
    (
      128,
      true,
      'A straight line is split into two angles. One angle measures 128 degrees. What is the size of the other angle, in degrees?',
    ),
    (
      36,
      false,
      'Two angles meet at the corner of a square picture frame and together fill the right angle. One angle measures 36 degrees. What is the size of the other angle, in degrees?',
    ),
    (
      87,
      true,
      'An angle on a protractor diagram measures 87 degrees. What is the size of its supplement, in degrees?',
    ),
  ];
  for (var i = 0; i < compSupp.length; i++) {
    final (ang, supp, q) = compSupp[i];
    final total = supp ? 180 : 90;
    final ans = total - ang;
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Angle properties',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          supp
              ? 'Angles on a straight line add to 180 degrees.'
              : 'Angles that fill a right angle add to 90 degrees.',
          '$total $minus $ang = $ans.',
          'The other angle is $ans degrees.',
        ],
        hint: supp
            ? 'Supplementary angles add to 180.'
            : 'Complementary angles add to 90.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Linear relations slope and intercepts (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Linear(int base) {
  final out = <MathExercise>[];

  // Cost with a fixed start and a rate.
  const fixedRate = [
    (
      45,
      28,
      5,
      'A gym charges a \$45 sign up fee plus \$28 per month. What is the total cost of the first 5 months, in dollars?',
    ),
    (
      60,
      2,
      85,
      'A moving truck costs \$60 plus \$2 per kilometre driven. What is the cost of a trip of 85 kilometres, in dollars?',
    ),
    (
      80,
      65,
      3,
      'A plumber charges an \$80 call out fee plus \$65 per hour of work. What is the bill for a job that takes 3 hours, in dollars?',
    ),
  ];
  for (var i = 0; i < fixedRate.length; i++) {
    final (fixed, rate, amount, q) = fixedRate[i];
    final ans = fixed + rate * amount;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Linear relations slope and intercepts',
        question: q,
        answerValue: ans.toDouble(),
        answerText: '\$${_n(ans)}',
        steps: [
          'The relation is y = $rate x + $fixed, with slope $rate and intercept $fixed.',
          'Rate part: $rate × $amount = ${rate * amount}.',
          'Add the fixed start: ${rate * amount} + $fixed = $ans.',
          'The total is \$${_n(ans)}.',
        ],
        hint: 'Multiply the rate by the amount, then add the fixed start.',
      ),
    );
  }

  // A starting level that changes steadily.
  const level = [
    (
      640,
      40,
      9,
      false,
      'A water tank holds 640 litres and drains at 40 litres per minute. How many litres are in the tank after 9 minutes?',
    ),
    (
      24,
      1.5,
      8,
      false,
      'A candle is 24 cm tall and burns down at 1.5 cm per hour. How tall is the candle after 8 hours, in cm?',
    ),
    (
      150,
      35,
      6,
      true,
      'Sofia has \$150 saved and adds \$35 each week from her job. How much has she saved after 6 weeks, in dollars?',
    ),
  ];
  for (var i = 0; i < level.length; i++) {
    final (start, rate, amount, grows, q) = level[i];
    final change = rate * amount;
    final ans = (grows ? start + change : start - change).toDouble();
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Linear relations slope and intercepts',
        question: q,
        answerValue: ans,
        steps: [
          'The starting value ${_n(start)} is the intercept, and the change per unit is the slope.',
          'Total change: ${_n(rate)} × $amount = ${_n(change)}.',
          grows
              ? '${_n(start)} + ${_n(change)} = ${_n(ans)}.'
              : '${_n(start)} $minus ${_n(change)} = ${_n(ans)}.',
          'The amount is ${_n(ans)}.',
        ],
        hint: 'Start at the intercept and apply the rate for each unit.',
      ),
    );
  }

  // Solve for the amount from a total.
  const solveAmt = [
    (
      38,
      3,
      83,
      'A phone plan costs \$38 per month plus \$3 per gigabyte of data. A bill comes to \$83. How many gigabytes of data were used?',
    ),
    (
      5,
      2,
      47,
      'A taxi ride costs \$5 plus \$2 per kilometre. A ride costs \$47 in total. How many kilometres was the ride?',
    ),
    (
      90,
      25,
      340,
      'A music course costs \$90 to join plus \$25 per lesson. Jay pays \$340 in total. How many lessons did Jay take?',
    ),
  ];
  for (var i = 0; i < solveAmt.length; i++) {
    final (fixed, rate, total, q) = solveAmt[i];
    final ans = (total - fixed) ~/ rate;
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Linear relations slope and intercepts',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Take off the fixed start: $total $minus $fixed = ${total - fixed}.',
          'Divide by the rate: ${total - fixed} ÷ $rate = $ans.',
          'The amount is $ans.',
        ],
        hint: 'Remove the intercept first, then divide by the slope.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Percent and proportional reasoning (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9PercentProp(int base) {
  final out = <MathExercise>[];

  // Tip or tax added to a price.
  const addPct = [
    (
      72,
      15,
      'A restaurant meal costs \$72. Ana leaves a tip of 15%. What is the total cost of the meal with the tip, in dollars?',
    ),
    (
      95,
      20,
      'A hotel room costs \$95 for one night. A guest adds a tip of 20% for the cleaning staff. What is the total paid, in dollars?',
    ),
    (
      80,
      13,
      'A video game costs \$80 before tax. HST of 13% is added at the till. What is the final cost, in dollars?',
    ),
  ];
  for (var i = 0; i < addPct.length; i++) {
    final (price, pct, q) = addPct[i];
    final extra = price * pct / 100;
    final ans = price + extra;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent and proportional reasoning',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'The extra amount is $pct% of $price: ${_n(extra)}.',
          'Add it on: $price + ${_n(extra)} = ${_n(ans)}.',
          'The total is \$${_n(ans)}.',
        ],
        hint: 'Find the percent amount, then add it to the price.',
      ),
    );
  }

  // Scaling a proportion.
  const scale = [
    (
      8,
      200,
      20,
      'A recipe uses 200 g of flour for 8 muffins. How many grams of flour are needed for 20 muffins?',
    ),
    (
      3,
      51,
      7,
      'Three cans of paint cost \$51 in total. At the same rate, what is the cost of 7 cans, in dollars?',
    ),
    (
      4,
      28,
      9,
      'On a map, 4 cm stands for 28 km. Two towns are 9 cm apart on the map. How many kilometres apart are they in real life?',
    ),
  ];
  for (var i = 0; i < scale.length; i++) {
    final (unitCount, unitValue, want, q) = scale[i];
    final per = unitValue / unitCount;
    final ans = per * want;
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent and proportional reasoning',
        question: q,
        answerValue: ans,
        steps: [
          'Find the unit rate: $unitValue ÷ $unitCount = ${_n(per)}.',
          'Scale up: ${_n(per)} × $want = ${_n(ans)}.',
          'The answer is ${_n(ans)}.',
        ],
        hint: 'Work out the amount for one first.',
      ),
    );
  }

  // A percent of a group.
  const group = [
    (
      360,
      45,
      'A concert hall sells 360 tickets. Of these, 45% are sold online. How many tickets are sold online?',
    ),
    (
      850,
      24,
      'A school has 850 students. Of these, 24% ride the bus. How many students ride the bus?',
    ),
    (
      120,
      55,
      'A gym has 120 members. Of these, 55% come in on weekends. How many members come in on weekends?',
    ),
  ];
  for (var i = 0; i < group.length; i++) {
    final (whole, pct, q) = group[i];
    final ans = whole * pct / 100;
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent and proportional reasoning',
        question: q,
        answerValue: ans,
        steps: [
          'Write the percent as a decimal: $pct% = ${_n(pct / 100)}.',
          'Multiply: ${_n(pct / 100)} × $whole = ${_n(ans)}.',
          'The number is ${_n(ans)}.',
        ],
        hint: 'Multiply the whole amount by the percent as a decimal.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Percent change and budgeting (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g9PercentChange(int base) {
  final out = <MathExercise>[];

  const increase = [
    (
      80,
      100,
      'A jacket goes on sale last season at \$80 and this season the same jacket costs \$100. What is the percent increase in price?',
    ),
    (
      1500,
      1800,
      'A gaming channel grows from 1500 followers to 1800 followers in a month. What is the percent increase in followers?',
    ),
  ];
  for (var i = 0; i < increase.length; i++) {
    final (oldV, newV, q) = increase[i];
    final ans = (newV - oldV) / oldV * 100;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent change and budgeting',
        question: q,
        answerValue: ans,
        answerText: '${_n(ans)}%',
        steps: [
          'Change: $newV $minus $oldV = ${newV - oldV}.',
          'Divide by the starting value: ${newV - oldV} ÷ $oldV = ${_n((newV - oldV) / oldV)}.',
          'Multiply by 100: the percent increase is ${_n(ans)}%.',
        ],
        hint: 'Divide the change by the original value.',
      ),
    );
  }

  const decrease = [
    (
      650,
      520,
      'A bike that cost \$650 is now priced at \$520. What is the percent decrease in price?',
    ),
    (
      240,
      180,
      'A resale ticket drops in price from \$240 to \$180. What is the percent decrease in price?',
    ),
  ];
  for (var i = 0; i < decrease.length; i++) {
    final (oldV, newV, q) = decrease[i];
    final ans = (oldV - newV) / oldV * 100;
    out.add(
      wordProblem(
        id: 'wxc${base + 2 + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent change and budgeting',
        question: q,
        answerValue: ans,
        answerText: '${_n(ans)}%',
        steps: [
          'Change: $oldV $minus $newV = ${oldV - newV}.',
          'Divide by the starting value: ${oldV - newV} ÷ $oldV = ${_n((oldV - newV) / oldV)}.',
          'Multiply by 100: the percent decrease is ${_n(ans)}%.',
        ],
        hint: 'Divide the drop by the original value.',
      ),
    );
  }

  const budget = [
    (
      2800,
      980,
      'Cara earns \$2800 a month and pays \$980 in rent. What percent of her income goes to rent?',
    ),
    (
      640,
      96,
      'Dan earns \$640 in a week and saves \$96 of it. What percent of his pay does he save?',
    ),
    (
      6000,
      2400,
      'A school team has a fundraising goal of \$6000 and has raised \$2400 so far. What percent of the goal has been raised?',
    ),
  ];
  for (var i = 0; i < budget.length; i++) {
    final (whole, part, q) = budget[i];
    final ans = part / whole * 100;
    out.add(
      wordProblem(
        id: 'wxc${base + 4 + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent change and budgeting',
        question: q,
        answerValue: ans,
        answerText: '${_n(ans)}%',
        steps: [
          'Divide the part by the whole: $part ÷ $whole = ${_n(part / whole)}.',
          'Multiply by 100: ${_n(ans)}%.',
          'The percent is ${_n(ans)}%.',
        ],
        hint: 'Part divided by whole, then times 100.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Pythagorean theorem and 3D problems (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Pythag(int base) {
  final out = <MathExercise>[];

  // Ladder against a wall: (ladder, given leg, find height?)
  const ladder = [
    (
      17,
      15,
      'A 17 m ladder leans on a wall and reaches 15 m up the wall. How far is the foot of the ladder from the wall, in metres?',
    ),
    (
      13,
      5,
      'A 13 m ladder has its foot 5 m from a wall. How high up the wall does the ladder reach, in metres?',
    ),
    (
      25,
      24,
      'A 25 m ladder leans on a building and reaches a window 24 m above the ground. How far is the foot of the ladder from the building, in metres?',
    ),
  ];
  for (var i = 0; i < ladder.length; i++) {
    final (hyp, leg, q) = ladder[i];
    final ans = sqrt((hyp * hyp - leg * leg).toDouble());
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        question: q,
        answerValue: ans,
        steps: [
          'The ladder is the hypotenuse, so leg² = $hyp² $minus $leg².',
          '$hyp² $minus $leg² = ${hyp * hyp} $minus ${leg * leg} = ${hyp * hyp - leg * leg}.',
          'Square root: the missing length is ${_n(ans)} metres.',
        ],
        hint: 'Subtract the squares when a leg is missing.',
      ),
    );
  }

  // Diagonal of a rectangle.
  const rect = [
    (
      40,
      30,
      'A rectangular sports field measures 40 m by 30 m. A player runs straight across the diagonal from one corner to the opposite corner. How many metres does the player run?',
    ),
    (
      20,
      15,
      'A rectangular garden measures 20 m by 15 m. A path runs straight across the diagonal. How long is the path, in metres?',
    ),
    (
      24,
      18,
      'A rectangular rug measures 24 dm by 18 dm. How long is its diagonal, in dm?',
    ),
  ];
  for (var i = 0; i < rect.length; i++) {
    final (a, b, q) = rect[i];
    final ans = sqrt((a * a + b * b).toDouble());
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        question: q,
        answerValue: ans,
        steps: [
          'Square the sides: ${a * a} and ${b * b}.',
          'Add: ${a * a} + ${b * b} = ${a * a + b * b}.',
          'Square root: the diagonal is ${_n(ans)}.',
        ],
        hint: 'The diagonal is the hypotenuse of the rectangle.',
      ),
    );
  }

  // Space diagonal of a box.
  const box = [
    (
      3,
      4,
      12,
      'A storage crate measures 3 m by 4 m by 12 m. What is the longest straight rod that fits inside the crate, in metres?',
    ),
    (
      6,
      8,
      24,
      'A shipping box measures 6 cm by 8 cm by 24 cm. What is the length of the longest thin pole that fits inside the box, in cm?',
    ),
    (
      8,
      9,
      12,
      'A tent gear box measures 8 dm by 9 dm by 12 dm. What is the longest straight tent pole that fits inside the box, in dm?',
    ),
  ];
  for (var i = 0; i < box.length; i++) {
    final (a, b, c, q) = box[i];
    final sum = a * a + b * b + c * c;
    final ans = sqrt(sum.toDouble());
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        question: q,
        answerValue: ans,
        steps: [
          'For a box, the space diagonal squared is the sum of the three squared edges.',
          '${a * a} + ${b * b} + ${c * c} = $sum.',
          'Square root: the longest rod is ${_n(ans)} long.',
        ],
        hint: 'Apply Pythagoras twice, or square all three edges at once.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Rearranging formulas (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Rearrange(int base) {
  final out = <MathExercise>[];

  // d = r t rearranged.
  const travel = [
    (
      255,
      3,
      true,
      'A bus travels 255 km in 3 hours at a steady speed. What is its speed, in km/h?',
    ),
    (
      378,
      84,
      false,
      'A cyclist rides 378 km at a steady 84 km/h on a long tour stage. How long does the stage take, in hours?',
    ),
    (
      560,
      8,
      true,
      'A delivery van covers 560 km in 8 hours at a steady speed. What is its speed, in km/h?',
    ),
  ];
  for (var i = 0; i < travel.length; i++) {
    final (d, other, findRate, q) = travel[i];
    final ans = d / other;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Rearranging formulas',
        question: q,
        answerValue: ans,
        steps: [
          findRate
              ? 'Rearrange d = r × t to r = d ÷ t.'
              : 'Rearrange d = r × t to t = d ÷ r.',
          '$d ÷ $other = ${_n(ans)}.',
          findRate
              ? 'The speed is ${_n(ans)} km/h.'
              : 'The time is ${_n(ans)} hours.',
        ],
        hint: 'Solve the distance formula for the missing quantity.',
      ),
    );
  }

  // Area and perimeter rearranged.
  out.add(
    wordProblem(
      id: 'wxc${base + 3}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Rearranging formulas',
      question: 'A triangular sign has an area of 96 square cm and a base of 16 cm. Using A = (b × h) ÷ 2, what is its height, in cm?',
      answerValue: 12,
      steps: [
        'Rearrange to h = 2A ÷ b.',
        'h = 2 × 96 ÷ 16 = 192 ÷ 16 = 12.',
        'The height is 12 cm.',
      ],
      hint: 'Double the area, then divide by the base.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 4}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Rearranging formulas',
      question: 'A rectangular pen has a perimeter of 58 m and a length of 19 m. Using P = 2l + 2w, what is its width, in metres?',
      answerValue: 10,
      steps: [
        'Rearrange to w = (P $minus 2l) ÷ 2.',
        'w = (58 $minus 38) ÷ 2 = 20 ÷ 2 = 10.',
        'The width is 10 metres.',
      ],
      hint: 'Take two lengths off the perimeter, then halve what is left.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Rearranging formulas',
      question: 'A round rug has an area of 314 square m. Using A = 3.14 × r^2, what is its radius, in metres?',
      answerValue: 10,
      steps: [
        'Rearrange to r^2 = A ÷ 3.14.',
        'r^2 = 314 ÷ 3.14 = 100.',
        'Take the square root: the radius is 10 metres.',
      ],
      hint: 'Divide by 3.14, then take the square root.',
    ),
  );

  // Conversion and finance formulas rearranged.
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Rearranging formulas',
      question: 'The formula F = 1.8C + 32 converts Celsius to Fahrenheit. What is 35 degrees Celsius in Fahrenheit?',
      answerValue: 95,
      steps: [
        'Put C = 35 into the formula.',
        'F = 1.8 × 35 + 32 = 63 + 32 = 95.',
        'The temperature is 95 degrees Fahrenheit.',
      ],
      hint: 'Substitute the Celsius value into the formula.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 7}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Rearranging formulas',
      question: 'Simple interest follows I = P × r × t. An account earns \$120 of interest at 4% per year over 3 years. What was the principal, in dollars?',
      answerValue: 1000,
      answerText: '\$1000',
      steps: [
        'Rearrange to P = I ÷ (r × t), with r = 0.04.',
        'P = 120 ÷ (0.04 × 3) = 120 ÷ 0.12 = 1000.',
        'The principal was \$1000.',
      ],
      hint: 'Solve the interest formula for P.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 8}',
      grade: GradeLevel.nine,
      strand: Strand.algebra,
      topic: 'Rearranging formulas',
      question: 'Density follows d = m ÷ v. A metal block has a mass of 450 g and a volume of 90 cubic cm. What is its density, in grams per cubic cm?',
      answerValue: 5,
      steps: [
        'Put m = 450 and v = 90 into the formula.',
        'd = 450 ÷ 90 = 5.',
        'The density is 5 grams per cubic cm.',
      ],
      hint: 'Divide the mass by the volume.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Scatter plots and correlation (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Scatter(int base) {
  final out = <MathExercise>[];

  // Predict from a given line of best fit.
  const model = [
    (
      7,
      25,
      9,
      'A teacher models test score from review sessions with the line y = 7x + 25. Predict the score of a student who completes 9 review sessions.',
    ),
    (
      9,
      120,
      14,
      'A gardener models plant height in mm from days since sprouting with the line y = 9x + 120. Predict the height after 14 days, in mm.',
    ),
    (
      4,
      58,
      12,
      'A gym models calories burned from minutes on a rowing machine with the line y = 4x + 58. Predict the calories burned in 12 minutes.',
    ),
  ];
  for (var i = 0; i < model.length; i++) {
    final (m, b, x, q) = model[i];
    final ans = m * x + b;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Scatter plots and correlation',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Put x = $x into the line of best fit.',
          'y = $m × $x + $b = ${m * x} + $b = $ans.',
          'The predicted value is $ans.',
        ],
        hint: 'Substitute the given x value into the model.',
      ),
    );
  }

  // Build the line from two points, then predict.
  const twoPoint = [
    (
      2,
      40,
      6,
      88,
      9,
      'A line of best fit for a fundraiser passes through the points (2, 40) and (6, 88), where x is weeks and y is dollars raised. Predict the dollars raised after 9 weeks.',
    ),
    (
      1,
      25,
      5,
      45,
      10,
      'A line of best fit for seedlings passes through the points (1, 25) and (5, 45), where x is weeks and y is height in cm. Predict the height after 10 weeks, in cm.',
    ),
    (
      3,
      50,
      7,
      34,
      10,
      'A line of best fit for race training passes through the points (3, 50) and (7, 34), where x is weeks of training and y is race time in minutes. Predict the race time after 10 weeks, in minutes.',
    ),
  ];
  for (var i = 0; i < twoPoint.length; i++) {
    final (x1, y1, x2, y2, xp, q) = twoPoint[i];
    final slope = (y2 - y1) ~/ (x2 - x1);
    final ans = y1 + slope * (xp - x1);
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Scatter plots and correlation',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Slope: ($y2 $minus $y1) ÷ ($x2 $minus $x1) = ${_si(y2 - y1)} ÷ ${x2 - x1} = ${_si(slope)}.',
          'From x = $x1 to x = $xp is ${xp - x1} steps, changing y by ${_si(slope)} × ${xp - x1} = ${_si(slope * (xp - x1))}.',
          'Prediction: $y1 ${_term(slope * (xp - x1))} = $ans.',
          'The predicted value is $ans.',
        ],
        hint: 'Find the slope between the two points first.',
      ),
    );
  }

  // Solve the model for x given a target y.
  const target = [
    (
      6,
      24,
      120,
      'weeks',
      'A savings model is y = 6x + 24, where x is weeks and y is dollars saved. After how many weeks does the savings reach \$120?',
    ),
    (
      11,
      15,
      103,
      'days',
      'A streaming model is y = 11x + 15, where x is days and y is total views in hundreds. After how many days does the total reach 103 hundred views?',
    ),
    (
      5,
      72,
      132,
      'hours',
      'A delivery model is y = 5x + 72, where x is hours and y is packages sorted. After how many hours does the total reach 132 packages?',
    ),
  ];
  for (var i = 0; i < target.length; i++) {
    final (m, b, y, unit, q) = target[i];
    final ans = (y - b) ~/ m;
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Scatter plots and correlation',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Set y = $y in the model and solve for x.',
          '$y $minus $b = ${y - b}, and ${y - b} ÷ $m = $ans.',
          'The target is reached after $ans $unit.',
        ],
        hint: 'Substitute the target y and solve the equation.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Simple and compound interest (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Interest(int base) {
  final out = <MathExercise>[];

  // Simple interest.
  const simple = [
    (
      2600,
      4.5,
      2,
      true,
      'Eve invests \$2600 at 4.5% simple interest per year for 2 years. How much interest does she earn, in dollars?',
    ),
    (
      1800,
      3,
      4,
      false,
      'Ben deposits \$1800 at 3% simple interest per year for 4 years. What is the total amount in the account at the end, in dollars?',
    ),
    (
      750,
      6,
      5,
      true,
      'A loan of \$750 is charged 6% simple interest per year for 5 years. How much interest is charged, in dollars?',
    ),
  ];
  for (var i = 0; i < simple.length; i++) {
    final (p, r, t, interestOnly, q) = simple[i];
    final interest = p * r * t / 100;
    final ans = interestOnly ? interest : p + interest;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Simple and compound interest',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Interest: I = P × r × t = $p × ${_n(r / 100)} × $t = ${_n(interest)}.',
          if (!interestOnly)
            'Add the principal: $p + ${_n(interest)} = ${_n(ans)}.',
          interestOnly
              ? 'The interest is \$${_n(ans)}.'
              : 'The total amount is \$${_n(ans)}.',
        ],
        hint: 'Simple interest is the same amount every year.',
      ),
    );
  }

  // Compound interest, worked year by year.
  const compound = [
    (
      2000,
      10,
      2,
      'Liam invests \$2000 at 10% compound interest per year. What is the investment worth after 2 years, in dollars?',
    ),
    (
      5000,
      6,
      2,
      'A community fund invests \$5000 at 6% compound interest per year. What is the fund worth after 2 years, in dollars?',
    ),
    (
      1200,
      5,
      3,
      'Mia invests \$1200 at 5% compound interest per year. What is the investment worth after 3 years, in dollars?',
    ),
  ];
  for (var i = 0; i < compound.length; i++) {
    final (p, r, t, q) = compound[i];
    final factor = 1 + r / 100;
    final steps = <String>[];
    var amount = p.toDouble();
    for (var year = 1; year <= t; year++) {
      final next = amount * factor;
      steps.add(
        'After year $year: ${_n(amount)} × ${_n(factor)} = ${_n(next)}.',
      );
      amount = next;
    }
    steps.add('The investment is worth \$${_n(amount)}.');
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Simple and compound interest',
        question: q,
        answerValue: amount,
        answerText: '\$${_n(amount)}',
        steps: steps,
        hint: 'Grow the amount once per year, using the new balance each time.',
      ),
    );
  }

  // Compound interest earned, and simple versus compound.
  const earned = [
    (
      3000,
      4,
      2,
      'Noah invests \$3000 at 4% compound interest per year for 2 years. How much interest does the investment earn, in dollars?',
    ),
    (
      2500,
      8,
      2,
      'A savings account holds \$2500 at 8% compound interest per year for 2 years. How much interest is earned, in dollars?',
    ),
  ];
  for (var i = 0; i < earned.length; i++) {
    final (p, r, t, q) = earned[i];
    final total = p * pow(1 + r / 100, t);
    final ans = (total - p).toDouble();
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Simple and compound interest',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Total after $t years: $p × ${_n(1 + r / 100)}^$t = ${_n(total)}.',
          'Subtract the principal: ${_n(total)} $minus $p = ${_n(ans)}.',
          'The interest earned is \$${_n(ans)}.',
        ],
        hint: 'Find the final amount, then take off the starting amount.',
      ),
    );
  }

  final p = 4000;
  final compoundTotal = p * pow(1.03, 2);
  final simpleTotal = p + p * 0.03 * 2;
  final diff = compoundTotal - simpleTotal;
  out.add(
    wordProblem(
      id: 'wxc${base + 8}',
      grade: GradeLevel.nine,
      strand: Strand.financial,
      topic: 'Simple and compound interest',
      question: 'Gia invests \$4000 at 3% per year for 2 years. How much more does she have with compound interest than with simple interest, in dollars?',
      answerValue: diff,
      answerText: '\$${_n(diff)}',
      steps: [
        'Compound total: 4000 × 1.03^2 = ${_n(compoundTotal)}.',
        'Simple total: 4000 + 4000 × 0.03 × 2 = ${_n(simpleTotal)}.',
        'Difference: ${_n(compoundTotal)} $minus ${_n(simpleTotal)} = ${_n(diff)}.',
        'Compound interest gives \$${_n(diff)} more.',
      ],
      hint: 'Work out both totals, then compare them.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Systems of two equations (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Systems(int base) {
  final out = <MathExercise>[];

  // Coins: (total coins, total cents, high value, low value, ask high?)
  const coins = [
    (
      20,
      350,
      25,
      10,
      'Sam has 20 coins made up of quarters and dimes worth \$3.50 in total. How many quarters does Sam have?',
    ),
    (
      30,
      230,
      10,
      5,
      'A jar holds 30 coins made up of dimes and nickels worth \$2.30 in total. How many dimes are in the jar?',
    ),
  ];
  for (var i = 0; i < coins.length; i++) {
    final (total, cents, hi, lo, q) = coins[i];
    final hiCount = (cents - lo * total) ~/ (hi - lo);
    final loCount = total - hiCount;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Systems of two equations',
        question: q,
        answerValue: hiCount.toDouble(),
        steps: [
          'If all $total coins were worth $lo cents, the total would be ${lo * total} cents.',
          'The extra is $cents $minus ${lo * total} = ${cents - lo * total} cents, and each step up adds ${hi - lo} cents.',
          'Count: ${cents - lo * total} ÷ ${hi - lo} = $hiCount, leaving $loCount coins of the other kind.',
          'The number asked for is $hiCount.',
        ],
        hint: 'Compare the total with an all low value coin total.',
      ),
    );
  }

  // Tickets with two prices.
  const tickets = [
    (
      15,
      9,
      24,
      288,
      'A zoo sells adult tickets for \$15 and child tickets for \$9. One morning it sells 24 tickets for a total of \$288. How many adult tickets were sold?',
    ),
    (
      18,
      10,
      30,
      420,
      'A fair sells adult passes for \$18 and youth passes for \$10. One day it sells 30 passes for a total of \$420. How many adult passes were sold?',
    ),
  ];
  for (var i = 0; i < tickets.length; i++) {
    final (pa, pc, total, money, q) = tickets[i];
    final adults = (money - pc * total) ~/ (pa - pc);
    final children = total - adults;
    out.add(
      wordProblem(
        id: 'wxc${base + 2 + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Systems of two equations',
        question: q,
        answerValue: adults.toDouble(),
        steps: [
          'Let a be adult tickets and c be child tickets. Then a + c = $total and ${pa}a + ${pc}c = $money.',
          'If all $total tickets were child tickets, the total would be \$${pc * total}.',
          'The extra is $money $minus ${pc * total} = ${money - pc * total}, and each adult ticket adds \$${pa - pc}.',
          'Adults: ${money - pc * total} ÷ ${pa - pc} = $adults, leaving $children child tickets.',
          '$adults adult tickets were sold.',
        ],
        hint: 'Write one equation for the count and one for the money.',
      ),
    );
  }

  // Sum and difference of two numbers.
  const sumDiff = [
    (
      58,
      14,
      'Two numbers add to 58 and differ by 14. What is the larger number?',
    ),
    (
      91,
      17,
      'The sum of two numbers is 91 and their difference is 17. What is the larger number?',
    ),
    (
      44,
      6,
      'Two page counts add to 44 pages and differ by 6 pages. What is the larger page count?',
    ),
  ];
  for (var i = 0; i < sumDiff.length; i++) {
    final (sum, diff, q) = sumDiff[i];
    final larger = (sum + diff) ~/ 2;
    final smaller = sum - larger;
    out.add(
      wordProblem(
        id: 'wxc${base + 4 + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Systems of two equations',
        question: q,
        answerValue: larger.toDouble(),
        steps: [
          'Call the numbers x and y. Then x + y = $sum and x $minus y = $diff.',
          'Add the equations: 2x = ${sum + diff}, so x = $larger.',
          'Then y = $sum $minus $larger = $smaller.',
          'The larger number is $larger.',
        ],
        hint: 'Add the two equations to remove one unknown.',
      ),
    );
  }

  // Hours split between two jobs.
  const jobs = [
    (
      22,
      17,
      13,
      342,
      'Kim works two jobs in one week for a total of 22 hours. The first job pays \$17 per hour and the second pays \$13 per hour. Kim earns \$342 in total. How many hours were worked at the first job?',
    ),
    (
      18,
      20,
      15,
      315,
      'Lou works two jobs in one week for a total of 18 hours. One job pays \$20 per hour and the other pays \$15 per hour. Lou earns \$315 in total. How many hours were worked at the \$20 per hour job?',
    ),
  ];
  for (var i = 0; i < jobs.length; i++) {
    final (hours, r1, r2, earned, q) = jobs[i];
    final first = (earned - r2 * hours) ~/ (r1 - r2);
    final second = hours - first;
    out.add(
      wordProblem(
        id: 'wxc${base + 7 + i}',
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Systems of two equations',
        question: q,
        answerValue: first.toDouble(),
        steps: [
          'If all $hours hours were at \$$r2 per hour, the pay would be \$${r2 * hours}.',
          'The extra is $earned $minus ${r2 * hours} = ${earned - r2 * hours}, and each hour at the first job adds \$${r1 - r2}.',
          'First job hours: ${earned - r2 * hours} ÷ ${r1 - r2} = $first, leaving $second hours at the second job.',
          'The first job accounts for $first hours.',
        ],
        hint: 'Compare the pay with an all second job total.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 9: Volume and surface area (9 new)
// ----------------------------------------------------------------
List<MathExercise> _g9Volume(int base) {
  final out = <MathExercise>[];

  // Cylinder volume with pi = 3.14.
  const cyl = [
    (
      5,
      8,
      'A cylindrical water tank has a radius of 5 m and a height of 8 m. Using 3.14 for pi, what is the volume of the tank, in cubic m?',
    ),
    (
      2,
      10,
      'A cylindrical juice can has a radius of 2 cm and a height of 10 cm. Using 3.14 for pi, what is its volume, in cubic cm?',
    ),
    (
      10,
      3,
      'A round garden bed is a cylinder with radius 10 m and depth 3 m of soil. Using 3.14 for pi, what volume of soil fills it, in cubic m?',
    ),
  ];
  for (var i = 0; i < cyl.length; i++) {
    final (r, h, q) = cyl[i];
    final baseArea = 3.14 * r * r;
    final ans = baseArea * h;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Volume and surface area',
        question: q,
        answerValue: ans,
        steps: [
          'Base area: 3.14 × ${r * r} = ${_n(baseArea)}.',
          'Multiply by the height: ${_n(baseArea)} × $h = ${_n(ans)}.',
          'The volume is ${_n(ans)}.',
        ],
        hint:
            'Find the area of the circular base, then multiply by the height.',
      ),
    );
  }

  // Surface area of a rectangular prism.
  const prism = [
    (
      4,
      3,
      2,
      'A gift box measures 4 cm by 3 cm by 2 cm. What is the total surface area of the box, in square cm?',
    ),
    (
      10,
      6,
      4,
      'A storage bin measures 10 m by 6 m by 4 m on the outside. What is its total outside surface area, in square m?',
    ),
    (
      7,
      5,
      3,
      'A brick measures 7 cm by 5 cm by 3 cm. What is the total surface area of the brick, in square cm?',
    ),
  ];
  for (var i = 0; i < prism.length; i++) {
    final (l, w, h, q) = prism[i];
    final ans = 2 * (l * w + l * h + w * h);
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Volume and surface area',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'The three face pairs have areas ${l * w}, ${l * h}, and ${w * h}.',
          'Add them: ${l * w} + ${l * h} + ${w * h} = ${l * w + l * h + w * h}.',
          'Double for both sides of each pair: 2 × ${l * w + l * h + w * h} = $ans.',
          'The surface area is $ans.',
        ],
        hint: 'Add the three different faces, then double.',
      ),
    );
  }

  // Cone volume, triangular prism volume, sphere surface area.
  final coneV = 3.14 * 3 * 3 * 9 / 3;
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Volume and surface area',
      question: 'A cone shaped pile of sand has a radius of 3 m and a height of 9 m. Using 3.14 for pi and V = (3.14 × r^2 × h) ÷ 3, what is the volume of the pile, in cubic m?',
      answerValue: coneV,
      steps: [
        'Base area times height: 3.14 × 9 × 9 = ${_n(3.14 * 9 * 9)}.',
        'Take one third: ${_n(3.14 * 9 * 9)} ÷ 3 = ${_n(coneV)}.',
        'The volume is ${_n(coneV)} cubic m.',
      ],
      hint: 'A cone holds one third of the matching cylinder.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 7}',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Volume and surface area',
      question: 'A tent is a triangular prism. The triangular end has a base of 8 m and a height of 6 m, and the tent is 11 m long. What is the volume of the tent, in cubic m?',
      answerValue: 264,
      steps: [
        'Area of the triangular end: 8 × 6 ÷ 2 = 24.',
        'Multiply by the length: 24 × 11 = 264.',
        'The volume is 264 cubic m.',
      ],
      hint: 'Find the triangle area, then multiply by the length.',
    ),
  );
  final sphereSa = 4 * 3.14 * 5 * 5;
  out.add(
    wordProblem(
      id: 'wxc${base + 8}',
      grade: GradeLevel.nine,
      strand: Strand.spatial,
      topic: 'Volume and surface area',
      question: 'A ball has a radius of 5 cm. Using 3.14 for pi and surface area = 4 × 3.14 × r^2, what is the surface area of the ball, in square cm?',
      answerValue: sphereSa,
      steps: [
        'Square the radius: 5^2 = 25.',
        'Multiply: 4 × 3.14 × 25 = ${_n(sphereSa)}.',
        'The surface area is ${_n(sphereSa)} square cm.',
      ],
      hint: 'Follow the formula with r = 5.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 10: Angles of elevation (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g10Elevation(int base) {
  final out = <MathExercise>[];

  // Angle of depression: find the horizontal distance.
  const depression = [
    (
      48.0,
      30.0,
      'From the top of a 48 metre cliff, a lifeguard sees a swimmer at an angle of depression of 30 degrees. How far is the swimmer from the base of the cliff, to two decimal places, in metres?',
    ),
    (
      75.0,
      42.0,
      'From the top of a 75 metre lighthouse, a keeper sees a boat at an angle of depression of 42 degrees. How far is the boat from the base of the lighthouse, to two decimal places, in metres?',
    ),
  ];
  for (var i = 0; i < depression.length; i++) {
    final (h, ang, q) = depression[i];
    final ans = _r2(h / tan(_rad(ang)));
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.ten,
        strand: Strand.spatial,
        topic: 'Angles of elevation',
        question: q,
        answerValue: ans,
        steps: [
          'The angle of depression equals the angle of elevation from the water, so the triangle has opposite side ${_n(h)} and angle ${_n(ang)} degrees.',
          'tan ${_n(ang)}° = ${_n(h)} ÷ distance, so distance = ${_n(h)} ÷ ${_f4(tan(_rad(ang)))}.',
          'The distance is ${_n(ans)} metres.',
        ],
        hint: 'Rearrange the tangent ratio to solve for the distance.',
      ),
    );
  }

  // Height including eye level.
  const eyeLevel = [
    (
      30.0,
      48.0,
      1.6,
      'Ethan stands 30 metres from a tower and measures an angle of elevation of 48 degrees to the top. His eye is 1.6 metres above the ground. How tall is the tower, to two decimal places, in metres?',
    ),
    (
      22.0,
      39.0,
      1.7,
      'A student stands 22 metres from a flagpole and measures an angle of elevation of 39 degrees to the top. Her eye is 1.7 metres above the ground. How tall is the flagpole, to two decimal places, in metres?',
    ),
  ];
  for (var i = 0; i < eyeLevel.length; i++) {
    final (dist, ang, eye, q) = eyeLevel[i];
    final above = dist * tan(_rad(ang));
    final ans = _r2(above + eye);
    out.add(
      wordProblem(
        id: 'wxc${base + 2 + i}',
        grade: GradeLevel.ten,
        strand: Strand.spatial,
        topic: 'Angles of elevation',
        question: q,
        answerValue: ans,
        steps: [
          'Height above eye level: ${_n(dist)} × tan ${_n(ang)}° = ${_n(dist)} × ${_f4(tan(_rad(ang)))} = ${_n(_r2(above))}.',
          'Add the eye height: ${_n(_r2(above))} + ${_n(eye)} = ${_n(ans)}.',
          'The height is ${_n(ans)} metres.',
        ],
        hint: 'Find the height above eye level, then add the eye height.',
      ),
    );
  }

  // Kite height from the string length.
  const kite = [
    (
      60.0,
      35.0,
      'A kite string is 60 metres long and makes an angle of 35 degrees with the ground. How high is the kite above the ground, to two decimal places, in metres?',
    ),
    (
      45.0,
      62.0,
      'A survey drone flies on a straight cable of 45 metres held at an angle of 62 degrees to the ground. How high is the drone above the ground, to two decimal places, in metres?',
    ),
  ];
  for (var i = 0; i < kite.length; i++) {
    final (len, ang, q) = kite[i];
    final ans = _r2(len * sin(_rad(ang)));
    out.add(
      wordProblem(
        id: 'wxc${base + 4 + i}',
        grade: GradeLevel.ten,
        strand: Strand.spatial,
        topic: 'Angles of elevation',
        question: q,
        answerValue: ans,
        steps: [
          'The string is the hypotenuse and the height is the opposite side.',
          'Height = ${_n(len)} × sin ${_n(ang)}° = ${_n(len)} × ${_f4(sin(_rad(ang)))}.',
          'The height is ${_n(ans)} metres.',
        ],
        hint: 'Use sine with the string as the hypotenuse.',
      ),
    );
  }

  // Plain building height, fresh numbers.
  final dist = 18.0;
  final ang = 57.0;
  final ansB = _r2(dist * tan(_rad(ang)));
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.ten,
      strand: Strand.spatial,
      topic: 'Angles of elevation',
      question: 'A firefighter stands 18 metres from a building and measures an angle of elevation of 57 degrees to the roof edge. How tall is the building, to two decimal places, in metres?',
      answerValue: ansB,
      steps: [
        'Model the situation as a right triangle with adjacent side ${_n(dist)}.',
        'Height = ${_n(dist)} × tan ${_n(ang)}° = ${_n(dist)} × ${_f4(tan(_rad(ang)))}.',
        'The building is ${_n(ansB)} metres tall.',
      ],
      hint: 'Use tangent with the distance as the adjacent side.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 10: Distance between two points (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g10Distance(int base) {
  final out = <MathExercise>[];

  // Coordinate pairs.
  final pairs = [
    (
      2,
      3,
      8,
      11,
      'On a trail map, a cabin sits at (2, 3) and a lookout sits at (8, 11). Each unit is one kilometre. How far apart are they, in kilometres?',
    ),
    (
      1,
      5,
      10,
      17,
      'Two buoys are placed at (1, 5) and (10, 17) on a harbour grid where each unit is one metre. How far apart are the buoys, in metres?',
    ),
    (
      -3,
      4,
      9,
      -2,
      'A drone flies from the point ($minus 3, 4) to the point (9, $minus 2) on a grid where each unit is one kilometre. How far does it fly in a straight line, to two decimal places, in kilometres?',
    ),
  ];
  for (var i = 0; i < pairs.length; i++) {
    final (x1, y1, x2, y2, q) = pairs[i];
    final dx = x2 - x1;
    final dy = y2 - y1;
    final raw = sqrt((dx * dx + dy * dy).toDouble());
    final ans = _r2(raw);
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.ten,
        strand: Strand.spatial,
        topic: 'Distance between two points',
        question: q,
        answerValue: ans,
        steps: [
          'Change in x: ${_si(dx)}. Change in y: ${_si(dy)}.',
          'Distance² = ${dx * dx} + ${dy * dy} = ${dx * dx + dy * dy}.',
          'Distance = √${dx * dx + dy * dy} = ${_n(ans)}.',
          'The distance is ${_n(ans)}.',
        ],
        hint: 'Use the distance formula on the two points.',
      ),
    );
  }

  // Grid distance with a scale.
  const scaled = [
    (
      0,
      0,
      6,
      8,
      5,
      'Two towns sit at (0, 0) and (6, 8) on a map grid. Each grid unit stands for 5 km. How far apart are the towns, in kilometres?',
    ),
    (
      2,
      1,
      8,
      9,
      3,
      'A treasure map places a dock at (2, 1) and a marker at (8, 9). Each grid unit stands for 3 km. How far is the marker from the dock, in kilometres?',
    ),
  ];
  for (var i = 0; i < scaled.length; i++) {
    final (x1, y1, x2, y2, scaleF, q) = scaled[i];
    final dx = x2 - x1;
    final dy = y2 - y1;
    final units = sqrt((dx * dx + dy * dy).toDouble());
    final ans = units * scaleF;
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.ten,
        strand: Strand.spatial,
        topic: 'Distance between two points',
        question: q,
        answerValue: ans,
        steps: [
          'Grid distance: √(${dx * dx} + ${dy * dy}) = √${dx * dx + dy * dy} = ${_n(units)} units.',
          'Apply the scale: ${_n(units)} × $scaleF = ${_n(ans)}.',
          'The distance is ${_n(ans)} kilometres.',
        ],
        hint: 'Find the grid distance first, then apply the scale.',
      ),
    );
  }

  // Story coordinates.
  const story = [
    (
      5,
      2,
      17,
      11,
      'A delivery drone starts at (5, 2) and flies straight to (17, 11), with coordinates in metres. How many metres does it fly?',
    ),
    (
      4,
      7,
      16,
      2,
      'A warehouse robot moves from (4, 7) to (16, 2) on a floor grid measured in metres. How far does it travel in a straight line, in metres?',
    ),
  ];
  for (var i = 0; i < story.length; i++) {
    final (x1, y1, x2, y2, q) = story[i];
    final dx = x2 - x1;
    final dy = y2 - y1;
    final ans = sqrt((dx * dx + dy * dy).toDouble());
    out.add(
      wordProblem(
        id: 'wxc${base + 5 + i}',
        grade: GradeLevel.ten,
        strand: Strand.spatial,
        topic: 'Distance between two points',
        question: q,
        answerValue: ans,
        steps: [
          'Change in x: ${_si(dx)}. Change in y: ${_si(dy)}.',
          'Distance² = ${dx * dx} + ${dy * dy} = ${dx * dx + dy * dy}.',
          'Distance = √${dx * dx + dy * dy} = ${_n(ans)} metres.',
          'It travels ${_n(ans)} metres.',
        ],
        hint: 'Treat the start and end as two points on a grid.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 10: Exam readiness: quadratics (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g10Quadratics(int base) {
  final out = <MathExercise>[];

  // Rectangle area solved by factoring: width x, length x + extra.
  const area = [
    (
      5,
      84,
      'A rectangular garden has a length 5 m longer than its width. Its area is 84 square m. What is its width, in metres?',
    ),
    (
      3,
      40,
      'A rectangular poster has a length 3 cm longer than its width. Its area is 40 square cm. What is its width, in cm?',
    ),
    (
      7,
      60,
      'A rectangular pen has a length 7 m longer than its width. Its area is 60 square m. What is its width, in metres?',
    ),
  ];
  for (var i = 0; i < area.length; i++) {
    final (extra, a, q) = area[i];
    // x(x + extra) = a, positive root found by search.
    var x = 1;
    while (x * (x + extra) != a) {
      x++;
    }
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.ten,
        strand: Strand.algebra,
        topic: 'Exam readiness: quadratics',
        question: q,
        answerValue: x.toDouble(),
        steps: [
          'Let the width be x. Then x(x + $extra) = $a, so x² + ${extra}x $minus $a = 0.',
          'Factor: (x + ${x + extra})(x $minus $x) = 0, giving x = $x or x = $minus ${x + extra}.',
          'A width cannot be negative, so the width is $x.',
        ],
        hint: 'Set up the area equation and factor it.',
      ),
    );
  }

  // Maximum height of a projectile: h = -5t^2 + v t + h0.
  final vertex = [
    (
      20,
      15,
      'A ball is kicked upward. Its height in metres after t seconds is h = ${minus}5t² + 20t + 15. What is the greatest height the ball reaches, in metres?',
    ),
    (
      30,
      10,
      'A flare is fired upward. Its height in metres after t seconds is h = ${minus}5t² + 30t + 10. What is the greatest height the flare reaches, in metres?',
    ),
  ];
  for (var i = 0; i < vertex.length; i++) {
    final (v, h0, q) = vertex[i];
    final t = v ~/ 10;
    final ans = -5 * t * t + v * t + h0;
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.ten,
        strand: Strand.algebra,
        topic: 'Exam readiness: quadratics',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'The greatest height is at the vertex, where t = $v ÷ 10 = $t.',
          'h = ${minus}5 × ${t * t} + $v × $t + $h0 = ${_si(-5 * t * t)} + ${v * t} + $h0.',
          'The greatest height is $ans metres.',
        ],
        hint: 'Find the vertex time first, then substitute.',
      ),
    );
  }

  // Time for a projectile to land: h = -5t^2 + 15t + 20.
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.ten,
      strand: Strand.algebra,
      topic: 'Exam readiness: quadratics',
      question:
          'A ball is thrown from a balcony. Its height in metres after t seconds is h = ${minus}5t² + 15t + 20. After how many seconds does the ball hit the ground?',
      answerValue: 4,
      steps: [
        'The ball lands when h = 0: ${minus}5t² + 15t + 20 = 0.',
        'Divide by ${minus}5: t² $minus 3t $minus 4 = 0, which factors as (t $minus 4)(t + 1) = 0.',
        'The positive solution is t = 4.',
        'The ball hits the ground after 4 seconds.',
      ],
      hint: 'Set the height equal to zero and factor.',
    ),
  );

  // Triangle area solved by factoring.
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.ten,
      strand: Strand.algebra,
      topic: 'Exam readiness: quadratics',
      question: 'A triangular flag has a height 2 cm longer than its base. Its area is 24 square cm. What is the length of its base, in cm?',
      answerValue: 6,
      steps: [
        'Let the base be x. Then x(x + 2) ÷ 2 = 24, so x² + 2x $minus 48 = 0.',
        'Factor: (x + 8)(x $minus 6) = 0, giving x = 6 or x = $minus 8.',
        'A length cannot be negative, so the base is 6 cm.',
      ],
      hint: 'Use the triangle area formula and factor the quadratic.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 10: Systems of equations (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g10Systems(int base) {
  final out = <MathExercise>[];

  // Two food orders: (a1, b1, total1, a2, b2, total2, priceA, priceB, q)
  const orders = [
    (
      2,
      3,
      21,
      4,
      1,
      27,
      'Two burgers and three orders of fries cost \$21. Four burgers and one order of fries cost \$27. What is the price of one burger, in dollars?',
    ),
    (
      3,
      2,
      17,
      1,
      2,
      9,
      'Three coffees and two muffins cost \$17. One coffee and two muffins cost \$9. What is the price of one coffee, in dollars?',
    ),
    (
      5,
      2,
      29,
      2,
      2,
      20,
      'Five pens and two notebooks cost \$29. Two pens and two notebooks cost \$20. What is the price of one pen, in dollars?',
    ),
  ];
  for (var i = 0; i < orders.length; i++) {
    final (a1, b1, t1, a2, b2, t2, q) = orders[i];
    final pa = (t1 * b2 - t2 * b1) / (a1 * b2 - a2 * b1);
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.ten,
        strand: Strand.algebra,
        topic: 'Systems of equations',
        question: q,
        answerValue: pa,
        answerText: '\$${_n(pa)}',
        steps: [
          'Let the first item cost x dollars and the second cost y dollars. Then ${a1}x + ${b1}y = $t1 and ${a2}x + ${b2}y = $t2.',
          'Eliminate y by combining the two equations, which gives x = ${_n(pa)}.',
          'Check: $a1 × ${_n(pa)} + $b1 × ${_n((t1 - a1 * pa) / b1)} = $t1.',
          'The first item costs \$${_n(pa)}.',
        ],
        hint: 'Write both orders as equations and eliminate one unknown.',
      ),
    );
  }

  // Ages and number ratios.
  out.add(
    wordProblem(
      id: 'wxc${base + 3}',
      grade: GradeLevel.ten,
      strand: Strand.algebra,
      topic: 'Systems of equations',
      question: 'Maya is three times as old as Liam. The sum of their ages is 48. How old is Maya?',
      answerValue: 36,
      steps: [
        'Let Liam be x years old. Then Maya is 3x, and 3x + x = 48.',
        '4x = 48, so x = 12.',
        'Maya is 3 × 12 = 36 years old.',
      ],
      hint: 'Write both ages using one unknown.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 4}',
      grade: GradeLevel.ten,
      strand: Strand.algebra,
      topic: 'Systems of equations',
      question: 'Two numbers add to 90. One number is four times the other. What is the larger number?',
      answerValue: 72,
      steps: [
        'Let the smaller number be x. Then x + 4x = 90.',
        '5x = 90, so x = 18.',
        'The larger number is 4 × 18 = 72.',
      ],
      hint: 'Use one unknown for both numbers.',
    ),
  );

  // Mixture.
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.ten,
      strand: Strand.algebra,
      topic: 'Systems of equations',
      question: 'A chemist mixes a 20% salt solution with a 50% salt solution to make 10 litres of a 32% salt solution. How many litres of the 50% solution are used?',
      answerValue: 4,
      steps: [
        'Let x be the litres of 20% solution and y the litres of 50% solution. Then x + y = 10 and 0.2x + 0.5y = 3.2.',
        'From the first equation, x = 10 $minus y. Substituting gives 2 + 0.3y = 3.2.',
        '0.3y = 1.2, so y = 4.',
        'The mix uses 4 litres of the 50% solution.',
      ],
      hint: 'Write one equation for volume and one for the amount of salt.',
    ),
  );

  // Museum admission.
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.ten,
      strand: Strand.algebra,
      topic: 'Systems of equations',
      question: 'A museum admits 40 people in one hour. Adult tickets cost \$12 and child tickets cost \$7. The total taken in is \$380. How many adults were admitted?',
      answerValue: 20,
      steps: [
        'Let a be adults and c be children. Then a + c = 40 and 12a + 7c = 380.',
        'From the first equation, c = 40 $minus a. Substituting gives 12a + 280 $minus 7a = 380.',
        '5a = 100, so a = 20.',
        'The number of adults admitted is 20.',
      ],
      hint: 'Substitute the count equation into the money equation.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 11: Annuities and future value (8 new)
// ----------------------------------------------------------------
List<MathExercise> _g11Annuities(int base) {
  final out = <MathExercise>[];

  // Future value of yearly deposits: (payment, rate, years, q)
  final fvYearly = [
    (
      300.0,
      0.05,
      8,
      'Hal deposits \$300 at the end of each year for 8 years into an account paying 5 percent per year. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, how much is in the account at the end, to two decimal places, in dollars?',
    ),
    (
      500.0,
      0.03,
      10,
      'A school club deposits \$500 at the end of each year for 10 years into an account paying 3 percent per year. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, how much is in the account at the end, to two decimal places, in dollars?',
    ),
    (
      250.0,
      0.06,
      12,
      'Ivy deposits \$250 at the end of each year for 12 years into an account paying 6 percent per year. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, how much is in the account at the end, to two decimal places, in dollars?',
    ),
  ];
  for (var i = 0; i < fvYearly.length; i++) {
    final (pmt, r, n, q) = fvYearly[i];
    final ans = _r2(pmt * (pow(1 + r, n) - 1) / r);
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.eleven,
        strand: Strand.financial,
        topic: 'Annuities and future value',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Put PMT = ${_n(pmt)}, i = ${_n(r)}, and n = $n into the formula.',
          'FV = ${_n(pmt)} × (${_f4(pow(1 + r, n))} $minus 1) ÷ ${_n(r)} = ${_n(ans)}.',
          'The account holds \$${_n(ans)}.',
        ],
        hint: 'Use the annuity formula as given.',
      ),
    );
  }

  // Future value of monthly deposits: (payment, monthly rate, months, rate text, q)
  const fvMonthly = [
    (
      150.0,
      0.005,
      24,
      'Jay deposits \$150 at the end of each month for 24 months into an account paying 0.5 percent per month. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, how much is in the account at the end, to two decimal places, in dollars?',
    ),
    (
      100.0,
      0.004,
      36,
      'Kim deposits \$100 at the end of each month for 36 months into an account paying 0.4 percent per month. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i, how much is in the account at the end, to two decimal places, in dollars?',
    ),
  ];
  for (var i = 0; i < fvMonthly.length; i++) {
    final (pmt, r, n, q) = fvMonthly[i];
    final ans = _r2(pmt * (pow(1 + r, n) - 1) / r);
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.eleven,
        strand: Strand.financial,
        topic: 'Annuities and future value',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Put PMT = ${_n(pmt)}, i = ${_f4(r)}, and n = $n into the formula.',
          'FV = ${_n(pmt)} × (${_f4(pow(1 + r, n))} $minus 1) ÷ ${_f4(r)} = ${_n(ans)}.',
          'The account holds \$${_n(ans)}.',
        ],
        hint: 'The rate and the number of payments are both monthly here.',
      ),
    );
  }

  // Future value of quarterly deposits.
  final pmtQ = 400.0;
  final rQ = 0.02;
  final nQ = 8;
  final ansQ = _r2(pmtQ * (pow(1 + rQ, nQ) - 1) / rQ);
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.eleven,
      strand: Strand.financial,
      topic: 'Annuities and future value',
      question:
          'A team deposits \$400 at the end of each quarter for 2 years into an account paying 2 percent per quarter. Using FV = PMT × ((1 + i)^n $minus 1) ÷ i with n = 8 quarters, how much is in the account at the end, to two decimal places, in dollars?',
      answerValue: ansQ,
      answerText: '\$${_n(ansQ)}',
      steps: [
        'Put PMT = ${_n(pmtQ)}, i = ${_n(rQ)}, and n = $nQ into the formula.',
        'FV = ${_n(pmtQ)} × (${_f4(pow(1 + rQ, nQ))} $minus 1) ÷ ${_n(rQ)} = ${_n(ansQ)}.',
        'The account holds \$${_n(ansQ)}.',
      ],
      hint: 'Count the payments in quarters, not years.',
    ),
  );

  // Present value of an annuity: (payment, rate, periods, q)
  final pvItems = [
    (
      1000.0,
      0.05,
      5,
      'A prize pays \$1000 at the end of each year for 5 years. Money is worth 5 percent per year. Using PV = PMT × (1 $minus (1 + i)^($minus n)) ÷ i, what lump sum today equals the prize, to two decimal places, in dollars?',
    ),
    (
      250.0,
      0.005,
      24,
      'A phone contract pays \$250 at the end of each month for 24 months. Money is worth 0.5 percent per month. Using PV = PMT × (1 $minus (1 + i)^($minus n)) ÷ i, what lump sum today equals the contract, to two decimal places, in dollars?',
    ),
  ];
  for (var i = 0; i < pvItems.length; i++) {
    final (pmt, r, n, q) = pvItems[i];
    final ans = _r2(pmt * (1 - pow(1 + r, -n)) / r);
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.eleven,
        strand: Strand.financial,
        topic: 'Annuities and future value',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Put PMT = ${_n(pmt)}, i = ${_f4(r)}, and n = $n into the formula.',
          '(1 + i)^($minus n) = ${_f4(pow(1 + r, -n))}, so PV = ${_n(pmt)} × (1 $minus ${_f4(pow(1 + r, -n))}) ÷ ${_f4(r)} = ${_n(ans)}.',
          'The lump sum is \$${_n(ans)}.',
        ],
        hint: 'Present value uses a negative exponent in the formula.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 11: Arithmetic sequences and series (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g11Sequences(int base) {
  final out = <MathExercise>[];

  // A later term.
  const termItems = [
    (
      20,
      5,
      12,
      'A training plan starts at 20 minutes in week 1 and adds 5 minutes each week. How many minutes is the session in week 12?',
    ),
    (
      14,
      3,
      18,
      'A theatre row plan starts with 14 seats in row 1 and adds 3 seats in each row after. How many seats are in row 18?',
    ),
  ];
  for (var i = 0; i < termItems.length; i++) {
    final (a, d, n, q) = termItems[i];
    final ans = a + (n - 1) * d;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.eleven,
        strand: Strand.number,
        topic: 'Arithmetic sequences and series',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Use t_n = a + (n $minus 1)d with a = $a, d = $d, and n = $n.',
          't_$n = $a + ${n - 1} × $d = $a + ${(n - 1) * d} = $ans.',
          'The value in position $n is $ans.',
        ],
        hint: 'The term formula adds the difference one fewer time than the position.',
      ),
    );
  }

  // A series sum.
  const sumItems = [
    (
      7,
      4,
      15,
      'A stacker loads 7 boxes in the first hour and 4 more boxes than the hour before in each hour after. How many boxes are loaded in total over 15 hours?',
    ),
    (
      25,
      6,
      12,
      'A fundraiser collects \$25 in the first week and \$6 more than the week before in each week after. How many dollars are collected in total over 12 weeks?',
    ),
    (
      9,
      9,
      11,
      'A reading challenge starts at 9 pages on day 1 and adds 9 pages each day. How many pages are read in total over 11 days?',
    ),
  ];
  for (var i = 0; i < sumItems.length; i++) {
    final (a, d, n, q) = sumItems[i];
    final last = a + (n - 1) * d;
    final ans = n * (a + last) / 2;
    out.add(
      wordProblem(
        id: 'wxc${base + 2 + i}',
        grade: GradeLevel.eleven,
        strand: Strand.number,
        topic: 'Arithmetic sequences and series',
        question: q,
        answerValue: ans,
        steps: [
          'The last term is $a + ${n - 1} × $d = $last.',
          'The total is $n ÷ 2 × ($a + $last) = ${_n(ans)}.',
          'The total over $n terms is ${_n(ans)}.',
        ],
        hint: 'Find the last term first, then use the sum formula.',
      ),
    );
  }

  // Solve for n and for d.
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.eleven,
      strand: Strand.number,
      topic: 'Arithmetic sequences and series',
      question: 'A hall has 10 seats in the first row and 4 more seats in each row after. The last row has 58 seats. How many rows are there?',
      answerValue: 13,
      steps: [
        'Use t_n = a + (n $minus 1)d: 58 = 10 + (n $minus 1) × 4.',
        '58 $minus 10 = 48, and 48 ÷ 4 = 12, so n $minus 1 = 12.',
        'There are 13 rows.',
      ],
      hint: 'Solve the term formula for n.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.eleven,
      strand: Strand.number,
      topic: 'Arithmetic sequences and series',
      question: 'A part time job pays \$200 in week 1 and the pay rises by the same amount each week. In week 10 the pay is \$380. By how many dollars does the pay rise each week?',
      answerValue: 20,
      answerText: '\$20',
      steps: [
        'Use t_n = a + (n $minus 1)d: 380 = 200 + 9d.',
        '380 $minus 200 = 180, and 180 ÷ 9 = 20.',
        'The pay rises by \$20 each week.',
      ],
      hint: 'The rise happens 9 times between week 1 and week 10.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 11: Evaluating functions (8 new)
// ----------------------------------------------------------------
List<MathExercise> _g11Functions(int base) {
  final out = <MathExercise>[];

  // Quadratic functions in context.
  out.add(
    wordProblem(
      id: 'wxc${base + 0}',
      grade: GradeLevel.eleven,
      strand: Strand.algebra,
      topic: 'Evaluating functions',
      question:
          'A shop models daily profit in dollars by P(x) = ${minus}3x^2 + 90x + 100, where x is the price of one item in dollars. What is the profit when the price is \$15?',
      answerValue: 775,
      answerText: '\$775',
      steps: [
        'Put x = 15 into the profit function.',
        'P(15) = ${minus}3 × 225 + 90 × 15 + 100 = ${minus}675 + 1350 + 100 = 775.',
        'The profit is \$775.',
      ],
      hint: 'Substitute the price into the function and follow order of operations.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 1}',
      grade: GradeLevel.eleven,
      strand: Strand.algebra,
      topic: 'Evaluating functions',
      question:
          'A ball has height in metres given by h(t) = ${minus}5t^2 + 25t + 10, where t is seconds after it is thrown. What is its height after 3 seconds, in metres?',
      answerValue: 40,
      steps: [
        'Put t = 3 into the height function.',
        'h(3) = ${minus}5 × 9 + 25 × 3 + 10 = ${minus}45 + 75 + 10 = 40.',
        'The height is 40 metres.',
      ],
      hint: 'Substitute the time into the function.',
    ),
  );

  // Exponential functions in context.
  const expItems = [
    (
      1200.0,
      1.1,
      3,
      true,
      'An investment is modelled by V(t) = 1200 × (1.1)^t dollars, where t is years. What is the value after 3 years, in dollars?',
    ),
    (
      200.0,
      2.0,
      5,
      false,
      'A bacteria culture is modelled by N(t) = 200 × 2^t, where t is hours. How many bacteria are there after 5 hours?',
    ),
    (
      5000.0,
      0.9,
      2,
      true,
      'A car value is modelled by V(t) = 5000 × (0.9)^t dollars, where t is years. What is the value after 2 years, in dollars?',
    ),
  ];
  for (var i = 0; i < expItems.length; i++) {
    final (start, factor, t, money, q) = expItems[i];
    final ans = start * pow(factor, t);
    out.add(
      wordProblem(
        id: 'wxc${base + 2 + i}',
        grade: GradeLevel.eleven,
        strand: Strand.algebra,
        topic: 'Evaluating functions',
        question: q,
        answerValue: ans,
        answerText: money ? '\$${_n(ans)}' : null,
        steps: [
          'Put t = $t into the function.',
          'The power is ${_n(factor)}^$t = ${_n(pow(factor, t))}.',
          '${_n(start)} × ${_n(pow(factor, t))} = ${_n(ans)}.',
          money ? 'The value is \$${_n(ans)}.' : 'The count is ${_n(ans)}.',
        ],
        hint: 'Evaluate the power before multiplying.',
      ),
    );
  }

  // A linear cost function.
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.eleven,
      strand: Strand.algebra,
      topic: 'Evaluating functions',
      question: 'A print shop charges C(x) = 25 + 0.8x dollars to print x posters. What is the charge for 150 posters, in dollars?',
      answerValue: 145,
      answerText: '\$145',
      steps: [
        'Put x = 150 into the cost function.',
        'C(150) = 25 + 0.8 × 150 = 25 + 120 = 145.',
        'The charge is \$145.',
      ],
      hint: 'Substitute the number of posters into the function.',
    ),
  );

  // Solve f(x) = value.
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.eleven,
      strand: Strand.algebra,
      topic: 'Evaluating functions',
      question:
          'For the function f(x) = 4x $minus 7, what value of x gives f(x) = 33?',
      answerValue: 10,
      steps: [
        'Set 4x $minus 7 = 33.',
        '4x = 33 + 7 = 40, so x = 40 ÷ 4 = 10.',
        'The value is x = 10.',
      ],
      hint: 'Set the function equal to 33 and solve.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 7}',
      grade: GradeLevel.eleven,
      strand: Strand.algebra,
      topic: 'Evaluating functions',
      question:
          'For the function f(x) = x^2 $minus 3x, what positive value of x gives f(x) = 18?',
      answerValue: 6,
      steps: [
        'Set x^2 $minus 3x = 18, so x^2 $minus 3x $minus 18 = 0.',
        'Factor: (x $minus 6)(x + 3) = 0, giving x = 6 or x = $minus 3.',
        'The positive value is x = 6.',
      ],
      hint: 'Move everything to one side and factor.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 11: Exponential growth and decay (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g11Growth(int base) {
  final out = <MathExercise>[];

  // Growth with a percent rate.
  const growth = [
    (
      3500.0,
      4.5,
      6,
      'An investment of \$3500 grows at 4.5 percent per year. What is it worth after 6 years, to two decimal places, in dollars?',
    ),
    (
      12000.0,
      2.5,
      5,
      'A town of 12000 residents grows by 2.5 percent each year. How many residents are there after 5 years, to two decimal places?',
    ),
  ];
  for (var i = 0; i < growth.length; i++) {
    final (start, pct, years, q) = growth[i];
    final factor = 1 + pct / 100;
    final ans = _r2(start * pow(factor, years));
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.eleven,
        strand: Strand.number,
        topic: 'Exponential growth and decay',
        question: q,
        answerValue: ans,
        steps: [
          'The yearly multiplier is ${_n(factor)}.',
          'Amount = ${_n(start)} × ${_n(factor)}^$years = ${_n(ans)}.',
          'The amount after $years years is ${_n(ans)}.',
        ],
        hint: 'Build the yearly multiplier first.',
      ),
    );
  }

  // Clean growth by a monthly percent.
  final followers = (1500 * pow(1.2, 3)).toDouble();
  out.add(
    wordProblem(
      id: 'wxc${base + 2}',
      grade: GradeLevel.eleven,
      strand: Strand.number,
      topic: 'Exponential growth and decay',
      question: 'A video channel has 1500 followers and gains 20 percent more followers each month. How many followers does it have after 3 months?',
      answerValue: followers,
      steps: [
        'The monthly multiplier is 1.2.',
        'Followers = 1500 × 1.2^3 = 1500 × ${_n(pow(1.2, 3))} = ${_n(followers)}.',
        'The channel has ${_n(followers)} followers.',
      ],
      hint: 'Each month multiplies the count by 1.2.',
    ),
  );

  // Decay with a percent rate.
  final carAns = (42000 * pow(0.85, 3)).toDouble();
  out.add(
    wordProblem(
      id: 'wxc${base + 3}',
      grade: GradeLevel.eleven,
      strand: Strand.number,
      topic: 'Exponential growth and decay',
      question: 'A car worth \$42000 loses 15 percent of its value each year. What is it worth after 3 years, in dollars?',
      answerValue: carAns,
      answerText: '\$${_n(carAns)}',
      steps: [
        'Each year the car keeps 85 percent of its value, so the multiplier is 0.85.',
        'Value = 42000 × 0.85^3 = 42000 × ${_n(pow(0.85, 3))} = ${_n(carAns)}.',
        'The car is worth \$${_n(carAns)}.',
      ],
      hint: 'Losing 15 percent means multiplying by 0.85.',
    ),
  );

  // Halving.
  const halving = [
    (
      80,
      4,
      12,
      'A dose of medicine starts at 80 mg and the amount in the body halves every 4 hours. How many milligrams remain after 12 hours?',
    ),
    (
      640,
      5,
      15,
      'A sample of 640 g of a substance halves in mass every 5 days as it decays. How many grams remain after 15 days?',
    ),
  ];
  for (var i = 0; i < halving.length; i++) {
    final (start, period, time, q) = halving[i];
    final halvings = time ~/ period;
    final ans = start / pow(2, halvings);
    out.add(
      wordProblem(
        id: 'wxc${base + 4 + i}',
        grade: GradeLevel.eleven,
        strand: Strand.number,
        topic: 'Exponential growth and decay',
        question: q,
        answerValue: ans,
        steps: [
          'The number of halvings is $time ÷ $period = $halvings.',
          'Amount = $start ÷ 2^$halvings = $start ÷ ${_n(pow(2, halvings))} = ${_n(ans)}.',
          'The amount remaining is ${_n(ans)}.',
        ],
        hint: 'Count how many halving periods fit in the time.',
      ),
    );
  }

  // Doubling over a longer span.
  final townAns = (5000 * pow(2, 3)).toDouble();
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.eleven,
      strand: Strand.number,
      topic: 'Exponential growth and decay',
      question: 'A town of 5000 people doubles in size every 8 years. How many people live there after 24 years?',
      answerValue: townAns,
      steps: [
        'The number of doublings is 24 ÷ 8 = 3.',
        'Population = 5000 × 2^3 = 5000 × 8 = ${_n(townAns)}.',
        'The population is ${_n(townAns)}.',
      ],
      hint: 'Count the doublings, then multiply by that power of 2.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 12: Expected value (8 new)
// ----------------------------------------------------------------
List<MathExercise> _g12Expected(int base) {
  final out = <MathExercise>[];

  // Three outcome games: (v1, p1, v2, p2, v3, p3, q)
  const games = [
    (
      20.0,
      0.1,
      5.0,
      0.3,
      -4.0,
      0.6,
      'A spinner game pays \$20 with probability 0.1, pays \$5 with probability 0.3, and takes \$4 with probability 0.6. What is the expected gain per spin, in dollars?',
    ),
    (
      15.0,
      0.2,
      6.0,
      0.25,
      -3.0,
      0.55,
      'A carnival game pays \$15 with probability 0.2, pays \$6 with probability 0.25, and takes \$3 with probability 0.55. What is the expected gain per play, in dollars?',
    ),
  ];
  for (var i = 0; i < games.length; i++) {
    final (v1, p1, v2, p2, v3, p3, q) = games[i];
    final ans = v1 * p1 + v2 * p2 + v3 * p3;
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.twelve,
        strand: Strand.data,
        topic: 'Expected value',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Multiply each outcome by its probability and add the results.',
          'Expected value = ${_n(v1 * p1)} + ${_n(v2 * p2)} ${_term(v3 * p3)} = ${_n(ans)}.',
          'The expected gain is \$${_n(ans)} per play.',
        ],
        hint: 'Weight each outcome by its probability, counting losses as negatives.',
      ),
    );
  }

  // Dice games described by faces.
  out.add(
    wordProblem(
      id: 'wxc${base + 2}',
      grade: GradeLevel.twelve,
      strand: Strand.data,
      topic: 'Expected value',
      question: 'A game pays \$10 when a fair die rolls a 6, pays \$4 when it rolls a 4 or a 5, and takes \$2 on any other roll. What is the expected gain per roll, in dollars?',
      answerValue: 2,
      answerText: '\$2',
      steps: [
        'Each face has probability 1/6. The total over all six faces is 10 + 4 + 4 $minus 2 $minus 2 $minus 2 = 12.',
        'Expected value = 12 ÷ 6 = 2.',
        'The expected gain is \$2 per roll.',
      ],
      hint: 'Add the six face values, then divide by 6.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 3}',
      grade: GradeLevel.twelve,
      strand: Strand.data,
      topic: 'Expected value',
      question: 'A game takes \$6 when a fair die rolls a 1 and pays \$3 on any other roll. What is the expected gain per roll, in dollars?',
      answerValue: 1.5,
      answerText: '\$1.5',
      steps: [
        'Each face has probability 1/6. The total over all six faces is $minus 6 + 3 + 3 + 3 + 3 + 3 = 9.',
        'Expected value = 9 ÷ 6 = 1.5.',
        'The expected gain is \$1.5 per roll.',
      ],
      hint: 'Add the six face values, then divide by 6.',
    ),
  );

  // Expected profit after paying to play.
  const netGames = [
    (
      2.0,
      500.0,
      0.001,
      'A raffle ticket costs \$2. The single prize is \$500 and the chance of winning it is 0.001. What is the expected profit per ticket, in dollars?',
    ),
    (
      5.0,
      20.0,
      0.2,
      'A game costs \$5 to play. A player wins \$20 with probability 0.2 and wins nothing otherwise. What is the expected profit per play, in dollars?',
    ),
  ];
  for (var i = 0; i < netGames.length; i++) {
    final (cost, prize, p, q) = netGames[i];
    final expectedWin = prize * p;
    final ans = expectedWin - cost;
    out.add(
      wordProblem(
        id: 'wxc${base + 4 + i}',
        grade: GradeLevel.twelve,
        strand: Strand.data,
        topic: 'Expected value',
        question: q,
        answerValue: ans,
        answerText: '\$${_n(ans)}',
        steps: [
          'Expected winnings: ${_n(prize)} × ${_n(p)} = ${_n(expectedWin)}.',
          'Subtract the cost: ${_n(expectedWin)} $minus ${_n(cost)} = ${_si(ans)}.',
          'The expected profit is \$${_n(ans)}.',
        ],
        hint: 'Find the expected winnings, then subtract the cost of playing.',
      ),
    );
  }

  // Expected counts from a probability table in words.
  const counts = [
    (
      50.0,
      0.25,
      80.0,
      0.45,
      120.0,
      0.3,
      'A food truck serves 50 customers on a slow day with probability 0.25, 80 customers with probability 0.45, and 120 customers with probability 0.3. What is the expected number of customers per day?',
    ),
    (
      0.0,
      0.4,
      1.0,
      0.35,
      2.0,
      0.25,
      'A soccer player scores 0 goals in a game with probability 0.4, 1 goal with probability 0.35, and 2 goals with probability 0.25. What is the expected number of goals per game?',
    ),
  ];
  for (var i = 0; i < counts.length; i++) {
    final (v1, p1, v2, p2, v3, p3, q) = counts[i];
    final ans = v1 * p1 + v2 * p2 + v3 * p3;
    out.add(
      wordProblem(
        id: 'wxc${base + 6 + i}',
        grade: GradeLevel.twelve,
        strand: Strand.data,
        topic: 'Expected value',
        question: q,
        answerValue: ans,
        steps: [
          'Multiply each value by its probability and add the results.',
          'Expected value = ${_n(v1 * p1)} + ${_n(v2 * p2)} + ${_n(v3 * p3)} = ${_n(ans)}.',
          'The expected number is ${_n(ans)}.',
        ],
        hint: 'Weight each value by its probability.',
      ),
    );
  }
  return out;
}

// ----------------------------------------------------------------
// Grade 12: Logarithm applications (8 new)
// ----------------------------------------------------------------
List<MathExercise> _g12Log(int base) {
  final out = <MathExercise>[];

  // pH from a power of ten concentration.
  final phItems = [
    (
      5.5,
      'Rain water in one town has a hydrogen ion concentration of 10^($minus 5.5) moles per litre. Using pH = $minus log of the concentration, what is its pH?',
    ),
    (
      9.0,
      'A soap solution has a hydrogen ion concentration of 10^($minus 9) moles per litre. Using pH = $minus log of the concentration, what is its pH?',
    ),
  ];
  for (var i = 0; i < phItems.length; i++) {
    final (p, q) = phItems[i];
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.twelve,
        strand: Strand.algebra,
        topic: 'Logarithm applications',
        question: q,
        answerValue: p,
        steps: [
          'pH = $minus log(10^(${_si(-p)})).',
          'The log undoes the power, giving ${_si(-p)}, and negating gives ${_n(p)}.',
          'The pH is ${_n(p)}.',
        ],
        hint: 'Log base 10 of a power of 10 is the exponent.',
      ),
    );
  }

  // Decibels: dB = 10 log of the intensity ratio.
  const dbItems = [
    (
      1000,
      30,
      'A concert speaker is 1000 times as intense as a reference sound. Using dB = 10 × log of the intensity ratio, how many decibels louder is the speaker?',
    ),
    (
      100000,
      50,
      'A jet engine is 100000 times as intense as a reference sound. Using dB = 10 × log of the intensity ratio, how many decibels louder is the jet?',
    ),
  ];
  for (var i = 0; i < dbItems.length; i++) {
    final (ratio, ans, q) = dbItems[i];
    final lg = log(ratio) / ln10;
    out.add(
      wordProblem(
        id: 'wxc${base + 2 + i}',
        grade: GradeLevel.twelve,
        strand: Strand.algebra,
        topic: 'Logarithm applications',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'log of $ratio is ${_n(lg)}, since $ratio is 10 to the power of ${_n(lg)}.',
          'Multiply by 10: 10 × ${_n(lg)} = $ans.',
          'The sound is $ans decibels louder.',
        ],
        hint: 'Write the ratio as a power of 10 first.',
      ),
    );
  }

  // Earthquake magnitude and comparisons.
  out.add(
    wordProblem(
      id: 'wxc${base + 4}',
      grade: GradeLevel.twelve,
      strand: Strand.algebra,
      topic: 'Logarithm applications',
      question: 'An earthquake has an intensity 1000000 times a reference quake. Using magnitude = log of the intensity ratio, what is its magnitude?',
      answerValue: 6,
      steps: [
        '1000000 is 10 to the power of 6.',
        'Magnitude = log(10^6) = 6.',
        'The magnitude is 6.',
      ],
      hint: 'The log of a power of 10 is the exponent.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 5}',
      grade: GradeLevel.twelve,
      strand: Strand.algebra,
      topic: 'Logarithm applications',
      question: 'Earthquake magnitude is a log scale, so each whole step multiplies intensity by 10. How many times as intense is a magnitude 7 quake as a magnitude 4 quake?',
      answerValue: 1000,
      steps: [
        'The magnitude gap is 7 $minus 4 = 3.',
        'Each step multiplies intensity by 10, so the factor is 10^3 = 1000.',
        'The magnitude 7 quake is 1000 times as intense.',
      ],
      hint: 'Raise 10 to the power of the magnitude gap.',
    ),
  );

  // Doubling time solved with logarithms.
  final tDouble = _r1(log(2) / log(1.06));
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.twelve,
      strand: Strand.algebra,
      topic: 'Logarithm applications',
      question: 'An investment grows by 6 percent per year, so its value follows A = P × (1.06)^t. Using t = log(2) ÷ log(1.06), how many years does it take to double, to one decimal place?',
      answerValue: tDouble,
      steps: [
        'Doubling means (1.06)^t = 2, so t = log(2) ÷ log(1.06).',
        'log(2) ÷ log(1.06) = ${_f4(log(2) / log(1.06))}.',
        'Rounded to one decimal place, doubling takes ${_n(tDouble)} years.',
      ],
      hint: 'Use the doubling formula as given.',
    ),
  );
  out.add(
    wordProblem(
      id: 'wxc${base + 7}',
      grade: GradeLevel.twelve,
      strand: Strand.algebra,
      topic: 'Logarithm applications',
      question: 'A bacteria colony doubles every hour and grows from 100 to 1600 bacteria. Using the fact that the count is multiplied by 2^t after t hours, how many hours does the growth take?',
      answerValue: 4,
      steps: [
        'The growth factor is 1600 ÷ 100 = 16.',
        'Solve 2^t = 16 with logarithms: t = log(16) ÷ log(2) = 4.',
        'The growth takes 4 hours.',
      ],
      hint: 'Write the growth factor as a power of 2.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 12: Permutations and combinations (7 new)
// ----------------------------------------------------------------
List<MathExercise> _g12Counting(int base) {
  final out = <MathExercise>[];

  // Permutations.
  const permItems = [
    (
      9,
      3,
      'Nine runners finish a race. Prizes go to the first, second, and third place runners, and each place is distinct. In how many different ways can the prizes be awarded?',
    ),
    (
      12,
      3,
      'A contest has 12 finalists. Gold, silver, and bronze medals are all different. In how many different ways can the medals be awarded?',
    ),
  ];
  for (var i = 0; i < permItems.length; i++) {
    final (n, r, q) = permItems[i];
    final ans = _nPr(n, r);
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.twelve,
        strand: Strand.data,
        topic: 'Permutations and combinations',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Order matters, so use permutations: $n P $r = $n! ÷ ${n - r}!.',
          '$n P $r = $ans.',
          'There are $ans different ways.',
        ],
        hint: 'Distinct places mean order matters.',
      ),
    );
  }
  final shelfAns = _fact(6);
  out.add(
    wordProblem(
      id: 'wxc${base + 2}',
      grade: GradeLevel.twelve,
      strand: Strand.data,
      topic: 'Permutations and combinations',
      question: 'Six different books are arranged in a row on a shelf. How many different arrangements are possible?',
      answerValue: shelfAns.toDouble(),
      steps: [
        'Every position matters, so count all orderings: 6! ways.',
        '6! = 6 × 5 × 4 × 3 × 2 × 1 = $shelfAns.',
        'There are $shelfAns arrangements.',
      ],
      hint: 'Arranging all of the items uses a factorial.',
    ),
  );

  // Combinations.
  const combItems = [
    (
      11,
      4,
      'A committee of 4 students is chosen from a class of 11 volunteers. Order does not matter. How many different committees are possible?',
    ),
    (
      13,
      5,
      'A playlist is built by choosing 5 songs from a list of 13 favourites. The order of the songs does not matter for the count. How many different sets of songs are possible?',
    ),
    (
      8,
      2,
      'A pizza shop offers 8 toppings and a deal lets a customer pick any 2 of them. How many different topping pairs are possible?',
    ),
  ];
  for (var i = 0; i < combItems.length; i++) {
    final (n, r, q) = combItems[i];
    final ans = _nCr(n, r);
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.twelve,
        strand: Strand.data,
        topic: 'Permutations and combinations',
        question: q,
        answerValue: ans.toDouble(),
        steps: [
          'Order does not matter, so use combinations: $n C $r = $n! ÷ ($r! × ${n - r}!).',
          '$n C $r = $ans.',
          'There are $ans different choices.',
        ],
        hint: 'Choosing a set is a combination.',
      ),
    );
  }

  // Ordered roles.
  final rolesAns = _nPr(9, 2);
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.twelve,
      strand: Strand.data,
      topic: 'Permutations and combinations',
      question: 'A club with 9 members elects a president and a vice president, and one person cannot hold both roles. How many different outcomes are possible?',
      answerValue: rolesAns.toDouble(),
      steps: [
        'The two roles are different, so order matters: 9 P 2 = 9! ÷ 7!.',
        '9 P 2 = 9 × 8 = $rolesAns.',
        'There are $rolesAns different outcomes.',
      ],
      hint: 'Different roles mean order matters.',
    ),
  );
  return out;
}

// ----------------------------------------------------------------
// Grade 12: Vectors and components (8 new)
// ----------------------------------------------------------------
List<MathExercise> _g12Vectors(int base) {
  final out = <MathExercise>[];

  // One component from a magnitude and an angle.
  const compItems = [
    (
      50.0,
      30.0,
      true,
      'A force of 50 N acts at an angle of 30 degrees above the horizontal. What is the horizontal component of the force, to two decimal places, in newtons?',
    ),
    (
      80.0,
      45.0,
      false,
      'A plane flies at 80 km/h on a heading 45 degrees east of north, so its velocity makes a 45 degree angle with the north direction. What is the northward component of its velocity, to two decimal places, in km/h?',
    ),
    (
      25.0,
      60.0,
      true,
      'A hiker walks 25 m in a straight line at an angle of 60 degrees north of east. How far east does the hiker travel, to two decimal places, in metres?',
    ),
  ];
  for (var i = 0; i < compItems.length; i++) {
    final (mag, ang, useCos, q) = compItems[i];
    final raw = useCos ? mag * cos(_rad(ang)) : mag * sin(_rad(ang));
    final ans = _r2(raw);
    out.add(
      wordProblem(
        id: 'wxc${base + i}',
        grade: GradeLevel.twelve,
        strand: Strand.spatial,
        topic: 'Vectors and components',
        question: q,
        answerValue: ans,
        steps: [
          useCos
              ? 'The component next to the angle uses cosine.'
              : 'The component across from the angle uses sine.',
          useCos
              ? 'Component = ${_n(mag)} × cos ${_n(ang)}° = ${_n(mag)} × ${_f4(cos(_rad(ang)))}.'
              : 'Component = ${_n(mag)} × sin ${_n(ang)}° = ${_n(mag)} × ${_f4(sin(_rad(ang)))}.',
          'The component is ${_n(ans)}.',
        ],
        hint: 'Draw the vector as the hypotenuse of a right triangle.',
      ),
    );
  }

  // Magnitude from two components.
  const magItems = [
    (
      120.0,
      50.0,
      'A plane has a velocity with an eastward component of 120 km/h and a northward component of 50 km/h. What is the magnitude of its velocity, in km/h?',
    ),
    (
      7.0,
      24.0,
      'A hiker ends a walk 7 km east and 24 km north of the start. What is the magnitude of the displacement, in kilometres?',
    ),
    (
      15.0,
      36.0,
      'A resultant force has a horizontal component of 15 N and a vertical component of 36 N. What is the magnitude of the force, in newtons?',
    ),
  ];
  for (var i = 0; i < magItems.length; i++) {
    final (a, b, q) = magItems[i];
    final ans = sqrt(a * a + b * b);
    out.add(
      wordProblem(
        id: 'wxc${base + 3 + i}',
        grade: GradeLevel.twelve,
        strand: Strand.spatial,
        topic: 'Vectors and components',
        question: q,
        answerValue: ans,
        steps: [
          'Magnitude² = ${_n(a * a)} + ${_n(b * b)} = ${_n(a * a + b * b)}.',
          'Magnitude = √${_n(a * a + b * b)} = ${_n(ans)}.',
          'The magnitude is ${_n(ans)}.',
        ],
        hint: 'Use Pythagoras on the components.',
      ),
    );
  }

  // A component from the other component and the angle.
  final horiz = 40.0;
  final angT = 35.0;
  final vertAns = _r2(horiz * tan(_rad(angT)));
  out.add(
    wordProblem(
      id: 'wxc${base + 6}',
      grade: GradeLevel.twelve,
      strand: Strand.spatial,
      topic: 'Vectors and components',
      question: 'A vector points at an angle of 35 degrees above the horizontal and its horizontal component is 40 units. What is its vertical component, to two decimal places?',
      answerValue: vertAns,
      steps: [
        'Tangent links the two components: tan 35° = vertical ÷ 40.',
        'Vertical = 40 × tan 35° = 40 × ${_f4(tan(_rad(angT)))}.',
        'The vertical component is ${_n(vertAns)}.',
      ],
      hint: 'Use tangent with the horizontal component as the adjacent side.',
    ),
  );

  // Resultant of two perpendicular forces.
  out.add(
    wordProblem(
      id: 'wxc${base + 7}',
      grade: GradeLevel.twelve,
      strand: Strand.spatial,
      topic: 'Vectors and components',
      question: 'Two workers push a crate with forces of 36 N east and 48 N north at the same time. What is the magnitude of the combined force, in newtons?',
      answerValue: 60,
      steps: [
        'The forces are perpendicular, so they are the components of the resultant.',
        'Magnitude² = 36² + 48² = 1296 + 2304 = 3600.',
        'Magnitude = √3600 = 60.',
        'The combined force is 60 N.',
      ],
      hint: 'Perpendicular forces combine by Pythagoras.',
    ),
  );
  return out;
}
