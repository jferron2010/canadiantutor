// Real life scenario sets for grades 10 to 12, phase 2.
// One set for every lesson topic in the senior grades, including
// the strand fill topics from grade_fills.dart. Each set has
// exactly five questions set inside one everyday story world.
// Answers are computed in code from the operands, never typed
// twice. All user facing text avoids dashes, and the maths minus
// sign is U+2212 through the minus constant.

import 'dart:math';

import '../models.dart';
import 'builders.dart';

double _r2(num v) => (v * 100).round() / 100;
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
String _si(int v) => v < 0 ? '$minus ${v.abs()}' : '$v';
String _term(int v) => v >= 0 ? '+ $v' : '$minus ${v.abs()}';
double _rad(num deg) => deg * pi / 180;

int _n10 = 0;
int _n11 = 0;
int _n12 = 0;

String _id(GradeLevel g) {
  if (g == GradeLevel.ten) {
    _n10++;
    return 'scn_senior_g10_${_n10.toString().padLeft(3, '0')}';
  }
  if (g == GradeLevel.eleven) {
    _n11++;
    return 'scn_senior_g11_${_n11.toString().padLeft(3, '0')}';
  }
  _n12++;
  return 'scn_senior_g12_${_n12.toString().padLeft(3, '0')}';
}

MathExercise _wp(GradeLevel g, Strand s, String topic, String question,
    double ans, List<String> steps, String hint,
    {String? ansText}) {
  return wordProblem(
    id: _id(g),
    grade: g,
    strand: s,
    topic: topic,
    question: question,
    answerValue: ans,
    answerText: ansText,
    steps: steps,
    hint: hint,
  );
}

MathExercise _mc(GradeLevel g, Strand s, String topic, String question,
    String answer, List<String> distractors, List<String> steps, String hint) {
  final id = _id(g);
  return drill(
    id: id,
    grade: g,
    strand: s,
    topic: topic,
    question: question,
    answerValue: 0,
    answerText: answer,
    options: strOptions(answer, distractors, id),
    steps: steps,
    hint: hint,
  );
}

ScenarioSet _set(GradeLevel g, Strand s, String topic, String title,
        String story, List<MathExercise> questions) =>
    ScenarioSet(
      grade: g,
      strand: s,
      topic: topic,
      title: title,
      story: story,
      questions: questions,
    );

int _fact(int n) {
  var out = 1;
  for (var k = 2; k <= n; k++) {
    out *= k;
  }
  return out;
}

int _nCr(int n, int r) => _fact(n) ~/ (_fact(r) * _fact(n - r));
int _nPr(int n, int r) => _fact(n) ~/ _fact(n - r);

// ----------------------------------------------------------------
// Grade 10
// ----------------------------------------------------------------

ScenarioSet _g10Expanding() {
  const topic = 'Expanding binomials';
  MathExercise q(int x, int a, int b, String label) {
    final ans = ((x + a) * (x + b)).toDouble();
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'A streaming bundle costs (x ${_term(a)}) dollars a month for the first part and the total for two parts follows (x ${_term(a)})(x ${_term(b)}). When x = $x, what is the value of (x ${_term(a)})(x ${_term(b)}) in dollars, where x stands for the $label tier?',
      ans,
      [
        'Put $x in place of x in each bracket.',
        'The brackets become (${_si(x + a)}) and (${_si(x + b)}).',
        '${_si(x + a)} × ${_si(x + b)} = ${_f(ans)}, so the value is ${_f(ans)} dollars.',
      ],
      'Work out each bracket first, then multiply.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Streaming Bundle Maths',
    'Priya and her brother split a streaming bundle for movies and music. The price sheet writes monthly costs with brackets and a letter x for the tier they pick. Expanding the brackets, or putting a number in for x first, tells them what each tier really costs before they share the bill.',
    [
      q(4, 3, 5, 'basic'),
      q(6, 2, 4, 'family'),
      q(5, -2, 6, 'student'),
      q(8, 1, -3, 'sports'),
      q(3, 7, 2, 'premium'),
    ],
  );
}

ScenarioSet _g10Factoring() {
  const topic = 'Factoring simple trinomials';
  MathExercise q(int p, int qv) {
    final b = p + qv;
    final c = p * qv;
    final larger = max(-p, -qv).toDouble();
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'A puzzle game in the school library scores a round with x² ${_term(b)}x ${_term(c)} = 0. The trinomial factors as (x ${_term(p)})(x ${_term(qv)}). What is the larger solution of the equation?',
      larger,
      [
        'Check the factors: ${_si(p)} + ${_si(qv)} = ${_si(b)} and ${_si(p)} × ${_si(qv)} = ${_si(c)}.',
        'Set each bracket to zero: x = ${_si(-p)} or x = ${_si(-qv)}.',
        'The larger solution is ${_f(larger)}.',
      ],
      'The solutions are the values that make each bracket zero.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Puzzle Night at the Library',
    'The school library runs a puzzle night where each solved round unlocks the next clue. Several rounds hide trinomials that factor into two brackets. Finding the two numbers that add and multiply correctly is the key that opens each round.',
    [q(2, 5), q(3, 4), q(-2, 7), q(6, -3), q(-5, -4)],
  );
}

ScenarioSet _g10SolveSquare() {
  const topic = 'Solving x squared equals k';
  MathExercise q(int area, String place) {
    final side = sqrt(area.toDouble());
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'A square $place has area $area square metres, so its side s satisfies s² = $area. What is the positive side length in metres?',
      side,
      [
        'Take the square root of both sides.',
        'The positive root of $area is ${_f(side)} because ${_f(side)} × ${_f(side)} = $area.',
        'The side length is ${_f(side)} metres.',
      ],
      'Look for the number that multiplies by itself to give the area.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Square Spaces at Home',
    'Sam helps plan square spaces around the house and the community garden: a square rug, a square garden bed, a square patio, and a square photo print. Every plan starts from the area, and the side length comes from solving s squared equals the area.',
    [
      q(36, 'rug'),
      q(64, 'garden bed'),
      q(81, 'patio'),
      q(100, 'dance floor at the hall'),
      q(144, 'photo print wall'),
    ],
  );
}

ScenarioSet _g10VertexFactored() {
  const topic = 'Vertex from factored form';
  MathExercise q(int p, int qv, String label) {
    final ans = (p + qv) / 2;
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'A snowboard jump in a video game follows a path with zeros at x = $p and x = $qv on the $label level. The vertex sits on the axis of symmetry. What is the x coordinate of the vertex?',
      ans,
      [
        'The axis of symmetry is halfway between the zeros.',
        'Average the zeros: ($p + $qv) ÷ 2 = ${_f(ans)}.',
        'The x coordinate of the vertex is ${_f(ans)}.',
      ],
      'Average the two zeros.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Snowboard Jump Design',
    'A group of friends designs snowboard jumps in a video game. Each jump path is a parabola given in factored form, so the zeros show where the rider leaves and lands. The highest point of the jump sits exactly halfway between those two spots.',
    [q(2, 8, 'rookie'), q(4, 12, 'park'), q(0, 10, 'halfpipe'), q(6, 14, 'backcountry'), q(3, 9, 'night')],
  );
}

ScenarioSet _g10InterceptsFactored() {
  const topic = 'Intercepts from factored form';
  MathExercise q(int a, int b, String label) {
    final ans = (a * b).toDouble();
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'A drone show path is modelled by y = (x ${_term(a)})(x ${_term(b)}) for the $label routine. What is the y intercept of the path?',
      ans,
      [
        'The y intercept is the value at x = 0.',
        'Put x = 0 in: (0 ${_term(a)})(0 ${_term(b)}) = ${_si(a)} × ${_si(b)}.',
        'The y intercept is ${_f(ans)}.',
      ],
      'Set x to zero and multiply the constants.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Drone Show Paths',
    'For the winter festival, a drone team programs light paths that follow parabolas in factored form. The starting height of each path is its y intercept, and the team checks it before every routine so the drones launch at a safe height.',
    [q(3, 4, 'opening'), q(5, 2, 'spiral'), q(-2, 6, 'wave'), q(4, -5, 'finale'), q(7, 3, 'encore')],
  );
}

ScenarioSet _g10QuadraticFormula() {
  const topic = 'The quadratic formula';
  MathExercise q(int b, int c, String label) {
    final disc = b * b - 4 * c;
    final root = sqrt(disc.toDouble());
    final ans = (-b + root) / 2;
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'On the $label level of a tower building game, a support beam length x satisfies x² ${_term(b)}x ${_term(c)} = 0. Use the quadratic formula and give the positive solution.',
      ans,
      [
        'The discriminant is b² $minus 4ac = ${b * b} ${_term(-4 * c)} = $disc.',
        'The square root of $disc is ${_f(root)}.',
        'x = (${_si(-b)} + ${_f(root)}) ÷ 2 = ${_f(ans)}, so the positive solution is ${_f(ans)}.',
      ],
      'Compute the discriminant first, then use the plus branch for the positive solution.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Tower Building Game',
    'In a tower building game, each level asks for a beam length that solves a quadratic equation. The equations do not factor nicely by sight, so the quadratic formula does the heavy lifting, and the positive solution is the length that makes sense in the game.',
    [q(-5, 6, 'first'), q(-7, 12, 'second'), q(3, -10, 'third'), q(-9, 20, 'fourth'), q(1, -12, 'fifth')],
  );
}

ScenarioSet _g10Midpoint() {
  const topic = 'Midpoint of a line segment';
  MathExercise q(int x1, int y1, int x2, int y2, bool askX, String label) {
    final mx = (x1 + x2) / 2;
    final my = (y1 + y2) / 2;
    final ans = askX ? mx : my;
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'On a map grid for a summer road trip, the $label stop runs from ($x1, $y1) to ($x2, $y2). The group wants a rest stop at the midpoint. What is the ${askX ? 'x' : 'y'} coordinate of the midpoint?',
      ans,
      [
        'Average the x coordinates: ($x1 + $x2) ÷ 2 = ${_f(mx)}.',
        'Average the y coordinates: ($y1 + $y2) ÷ 2 = ${_f(my)}.',
        'The midpoint is (${_f(mx)}, ${_f(my)}), so the ${askX ? 'x' : 'y'} coordinate is ${_f(ans)}.',
      ],
      'Average each pair of coordinates.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Road Trip Rest Stops',
    'A family plans a summer road trip across Ontario and marks each leg on a map grid. Nobody wants one very long drive, so each leg gets a rest stop at the midpoint of the segment, found by averaging the coordinates of the two ends.',
    [
      q(2, 4, 8, 10, true, 'first'),
      q(1, 3, 7, 9, false, 'second'),
      q(0, 6, 10, 2, true, 'third'),
      q(4, 0, 12, 8, false, 'fourth'),
      q(3, 5, 11, 13, true, 'fifth'),
    ],
  );
}

ScenarioSet _g10Distance() {
  const topic = 'Distance between two points';
  MathExercise q(int dx, int dy, String label) {
    final ans = sqrt((dx * dx + dy * dy).toDouble());
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'A cycling app draws a straight route on a grid. The $label route moves $dx km east and $dy km north. What is the straight line distance in kilometres?',
      ans,
      [
        'Square the changes: $dx² = ${dx * dx} and $dy² = ${dy * dy}.',
        'Add them: ${dx * dx} + ${dy * dy} = ${dx * dx + dy * dy}.',
        'Take the square root: the distance is ${_f(ans)} km.',
      ],
      'Use Pythagoras on the east and north changes.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Cycling Route Distances',
    'A cycling club plans rides on a map grid around town. The road route winds around, but the straight line distance between start and finish comes from Pythagoras, using how far east and how far north the finish sits.',
    [q(3, 4, 'riverside'), q(6, 8, 'market'), q(5, 12, 'lookout'), q(8, 15, 'arena'), q(9, 12, 'beach')],
  );
}

ScenarioSet _g10Slope() {
  const topic = 'Slope of a line';
  MathExercise q(int x1, int y1, int x2, int y2, String label) {
    final ans = ((y2 - y1) / (x2 - x1));
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'A hiking trail log for the $label trail records height in metres against distance in kilometres. It passes through ($x1, $y1) and ($x2, $y2). What is the slope of the trail?',
      ans,
      [
        'Slope is change in y divided by change in x.',
        'Change in y: $y2 $minus $y1 = ${_si(y2 - y1)}. Change in x: $x2 $minus $x1 = ${_si(x2 - x1)}.',
        'Slope = ${_si(y2 - y1)} ÷ ${_si(x2 - x1)} = ${_f(ans)}.',
      ],
      'Divide the rise by the run, keeping the same order.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Hiking Trail Slopes',
    'A hiking group logs height against distance for trails near Gatineau Park. The slope of each stretch tells them how steep the climb feels: a bigger slope means a harder push to the lookout.',
    [q(1, 2, 5, 10, 'pine'), q(0, 3, 4, 11, 'cedar'), q(2, 1, 7, 16, 'ridge'), q(3, 5, 6, 5, 'lake'), q(1, 8, 5, 0, 'cliff')],
  );
}

ScenarioSet _g10LineEquation() {
  const topic = 'Equation of a line';
  MathExercise q(int m, int x, int y, String label) {
    final ans = (y - m * x).toDouble();
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'A phone plan graph for the $label plan is a line with slope $m that passes through ($x, $y), where y is the monthly cost in dollars. In y = mx + b, what is the value of b?',
      ans,
      [
        'Put the point into y = mx + b: $y = $m × $x + b.',
        '$y = ${m * x} + b, so b = $y $minus ${m * x}.',
        'b = ${_f(ans)}.',
      ],
      'Substitute the point, then solve for b.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Phone Plan Graphs',
    'Friends compare phone plans by graphing monthly cost against data used. Each plan is a straight line: the slope is the cost per extra gigabyte and b is the starting monthly fee. Finding b completes the equation of each plan.',
    [q(3, 2, 20, 'starter'), q(4, 3, 27, 'plus'), q(2, 5, 32, 'family'), q(5, 4, 41, 'max'), q(6, 1, 19, 'student')],
  );
}

ScenarioSet _g10Circle() {
  const topic = 'Equation of a circle';
  MathExercise q(int dx, int dy, String label) {
    final ans = sqrt((dx * dx + dy * dy).toDouble());
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'A circular splash pad at the $label park is centred at the origin on the design grid, and its edge passes through ($dx, $dy). What is the radius in metres?',
      ans,
      [
        'The radius is the distance from the origin to the point on the circle.',
        'Distance² = $dx² + $dy² = ${dx * dx + dy * dy}.',
        'The radius is ${_f(ans)} metres.',
      ],
      'The radius is the distance from the centre to any point on the circle.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Splash Pad Designs',
    'A parks crew designs circular splash pads on a coordinate grid with the centre at the origin. Each design gives one point on the edge, and the radius follows from the circle equation x squared plus y squared equals r squared.',
    [q(3, 4, 'north'), q(6, 8, 'east'), q(5, 12, 'west'), q(8, 15, 'south'), q(7, 24, 'central')],
  );
}

ScenarioSet _g10TrigRatios() {
  const topic = 'Sine cosine and tangent ratios';
  MathExercise q(String ratio, double angle, double given, bool givenHyp, String label) {
    final r = _rad(angle);
    final ratioVal = ratio == 'sin' ? sin(r) : (ratio == 'cos' ? cos(r) : tan(r));
    final raw = givenHyp ? given * ratioVal : given / ratioVal;
    final ans = _r2(raw);
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      givenHyp
          ? 'A zipline at the $label park has a cable of ${_f(given)} m and makes an angle of ${_f(angle)} degrees with the ground. Using the $ratio ratio, what is the ${ratio == 'tan' ? 'height' : 'vertical or horizontal length'} it covers, to two decimal places, in metres?'
          : 'A ramp at the $label park rises at an angle of ${_f(angle)} degrees, and the side found with the $ratio ratio measures ${_f(given)} m before the unknown side is worked out from it. Using $ratio of ${_f(angle)} degrees as ${_f(_r2(ratioVal))}, what is the unknown side, to two decimal places, in metres?',
      ans,
      [
        'The $ratio of ${_f(angle)} degrees is about ${_f(_r2(ratioVal))}.',
        givenHyp
            ? 'Multiply: ${_f(given)} × ${_f(_r2(ratioVal))} = ${_f(ans)}.'
            : 'Divide: ${_f(given)} ÷ ${_f(_r2(ratioVal))} = ${_f(ans)}.',
        'The length is ${_f(ans)} metres.',
      ],
      'Pick the ratio that matches the sides you know and the side you want.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Zipline and Ramp Checks',
    'A parks team checks ziplines and ramps with right triangles. The cable or the ramp is one side, the angle with the ground is known, and sine, cosine, and tangent ratios give the heights and distances the team needs before opening day.',
    [
      q('sin', 30, 20, true, 'river'),
      q('cos', 60, 20, true, 'forest'),
      q('tan', 45, 12, true, 'hill'),
      q('sin', 30, 18, true, 'skate'),
      q('cos', 60, 28, true, 'trail'),
    ],
  );
}

ScenarioSet _g10SineLaw() {
  const topic = 'The sine law';
  MathExercise q(double sideB, double angA, double angB, String label) {
    final ans = _r2(sideB * sin(_rad(angA)) / sin(_rad(angB)));
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'Two friends stand apart at a lake and sight a buoy. In the triangle they sketch for the $label measurement, a side of ${_f(sideB)} m sits opposite an angle of ${_f(angB)} degrees, and the side to the buoy sits opposite an angle of ${_f(angA)} degrees. Use the sine law to find the side to the buoy, to two decimal places, in metres.',
      ans,
      [
        'By the sine law, side a over sin of ${_f(angA)} degrees equals ${_f(sideB)} over sin of ${_f(angB)} degrees.',
        'Side a = ${_f(sideB)} × sin(${_f(angA)}°) ÷ sin(${_f(angB)}°).',
        'Side a is ${_f(ans)} metres.',
      ],
      'Pair each side with the sine of its opposite angle.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Buoy Distances at the Lake',
    'At a summer camp lake, counsellors sight a swim buoy from two points on shore. The triangle they sketch is not right angled, so the sine law finds the distance to the buoy from the angles and one measured side.',
    [
      q(40, 90, 30, 'morning'),
      q(30, 90, 45, 'midday'),
      q(50, 30, 90, 'afternoon'),
      q(24, 60, 30, 'evening'),
      q(36, 45, 90, 'sunset'),
    ],
  );
}

ScenarioSet _g10CosineLaw() {
  const topic = 'The cosine law';
  MathExercise q(double b, double c, double angA, String label) {
    final raw = sqrt(b * b + c * c - 2 * b * c * cos(_rad(angA)));
    final ans = _r2(raw);
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'A walking loop at the $label trail joins two paths of ${_f(b)} km and ${_f(c)} km that meet at an angle of ${_f(angA)} degrees. Use the cosine law to find the straight shortcut across, to two decimal places, in kilometres.',
      ans,
      [
        'a² = b² + c² $minus 2bc cos A = ${_f(b * b)} + ${_f(c * c)} $minus ${_f(_r2(2 * b * c * cos(_rad(angA))))}.',
        'a² = ${_f(_r2(raw * raw))}.',
        'a = ${_f(ans)} km.',
      ],
      'Square the two known sides, then subtract 2bc cos A.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Trail Shortcuts',
    'Hikers love a shortcut across a bend in the trail. Two path sections and the angle between them are known, and the cosine law gives the straight distance across, even though the triangle is not right angled.',
    [
      q(5, 5, 60, 'pine'),
      q(6, 8, 90, 'cedar'),
      q(10, 10, 60, 'ridge'),
      q(4, 7, 90, 'lake'),
      q(9, 12, 90, 'falls'),
    ],
  );
}

ScenarioSet _g10Elevation() {
  const topic = 'Angles of elevation';
  MathExercise q(double dist, double angle, String label) {
    final ans = _r2(dist * tan(_rad(angle)));
    return _wp(
      GradeLevel.ten,
      Strand.spatial,
      topic,
      'From a spot ${_f(dist)} m from the base of the $label, the angle of elevation to the top is ${_f(angle)} degrees. How tall is it, to two decimal places, in metres?',
      ans,
      [
        'Tangent links the height to the ground distance: tan(${_f(angle)}°) = height ÷ ${_f(dist)}.',
        'Height = ${_f(dist)} × tan(${_f(angle)}°) = ${_f(dist)} × ${_f4(tan(_rad(angle)))}.',
        'The height is ${_f(ans)} metres.',
      ],
      'The height is opposite the angle and the ground distance is adjacent.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'How Tall Is It',
    'A group of friends keeps guessing the heights of things around town: a water tower, a clock tower, a flagpole, a lighthouse on a trip, and a tall pine. Standing a measured distance away and reading the angle of elevation turns each guess into a tangent calculation.',
    [
      q(40, 45, 'water tower'),
      q(30, 60, 'clock tower'),
      q(20, 45, 'flagpole'),
      q(50, 30, 'lighthouse'),
      q(15, 60, 'tall pine'),
    ],
  );
}

ScenarioSet _g10Systems() {
  const topic = 'Systems of equations';
  MathExercise q(int total, int a, int b, int cost, bool askFirst, String label) {
    // first * a + second * b = cost, first + second = total
    final first = (cost - b * total) ~/ (a - b);
    final second = total - first;
    final ans = (askFirst ? first : second).toDouble();
    return _wp(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      'For the $label movie night, $total tickets are bought for a total of \$$cost. Adult tickets cost \$$a and youth tickets cost \$$b. How many ${askFirst ? 'adult' : 'youth'} tickets are bought?',
      ans,
      [
        'Let the adult count be x and the youth count be y: x + y = $total and ${a}x + ${b}y = $cost.',
        'From the first equation, y = $total $minus x. Substituting gives x = $first and y = $second.',
        'The number of ${askFirst ? 'adult' : 'youth'} tickets is ${_f(ans)}.',
      ],
      'Write one equation for the count and one for the cost.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Movie Night Tickets',
    'A rec centre sells adult and youth tickets for movie nights. The till shows only the total number of tickets and the total money taken. A system of two equations untangles how many of each kind were sold.',
    [
      q(20, 12, 8, 200, true, 'Friday'),
      q(30, 15, 10, 380, false, 'Saturday'),
      q(25, 14, 9, 275, true, 'Sunday'),
      q(40, 12, 7, 360, false, 'holiday'),
      q(18, 16, 11, 218, true, 'premiere'),
    ],
  );
}

ScenarioSet _g10LinearQuadratic() {
  const topic = 'Linear and quadratic relations';
  MathExercise q(String question, String answer, List<String> distractors,
      String reason, String hint) {
    return _mc(
      GradeLevel.ten,
      Strand.algebra,
      topic,
      question,
      answer,
      distractors,
      [
        reason,
        'Linear relations have constant first differences and straight line graphs. Quadratic relations have constant second differences and parabolic graphs.',
        'The correct choice is: $answer.',
      ],
      hint,
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Game Score Patterns',
    'Friends track scores in a bowling league and a video game ladder. Some scores grow by the same amount each round, and some grow faster and faster. Sorting linear patterns from quadratic ones tells them which graph and which differences to expect next.',
    [
      q(
        'A league score table shows 5, 9, 13, 17 as the rounds pass. What kind of relation is this?',
        'Linear, with constant first differences of 4',
        [
          'Quadratic, with constant second differences',
          'Linear, with constant first differences of 17',
          'Neither linear nor quadratic'
        ],
        'Each term grows by 4, so the first differences are constant.',
        'Look at how much each term grows by.',
      ),
      q(
        'A game ladder table shows 2, 6, 12, 20 as the levels pass. The first differences are 4, 6, 8. What kind of relation is this?',
        'Quadratic, with constant second differences of 2',
        [
          'Linear, with constant first differences',
          'Quadratic, with constant second differences of 4',
          'Neither linear nor quadratic'
        ],
        'The first differences grow by 2 each time, so the second differences are constant at 2.',
        'Check the differences of the differences.',
      ),
      q(
        'Which graph matches the height of a tossed ball over time?',
        'A parabola',
        ['A straight line', 'A circle', 'A V shape with straight sides'],
        'A tossed ball rises then falls along a curved path.',
        'Picture the path of the ball.',
      ),
      q(
        'Which equation describes a quadratic relation?',
        'y = 2x² + 3x + 1',
        ['y = 2x + 1', 'y = 7', 'y = 3x $minus 4'],
        'A quadratic relation contains an x squared term.',
        'Look for the squared term.',
      ),
      q(
        'A savings jar grows by exactly \$15 every week. What does its graph look like?',
        'A straight line',
        ['A parabola', 'A circle', 'A curve that bends upward faster and faster'],
        'A constant weekly growth gives a constant rate of change.',
        'Constant growth means a constant slope.',
      ),
    ],
  );
}

ScenarioSet _g10ExamQuadratics() {
  const topic = 'Exam readiness: quadratics';
  MathExercise q1() {
    const b = -6;
    const c = 5;
    final ans = (c - (b ~/ 2) * (b ~/ 2)).toDouble();
    return _wp(
      GradeLevel.ten, Strand.algebra, topic,
      'Exam week practice: a study app models focus points by f(x) = x² ${_term(b)}x ${_term(c)}. What is the minimum value of f?',
      ans,
      [
        'The vertex is at x = ${_si(-b ~/ 2)}.',
        'f(${_si(-b ~/ 2)}) = ${(-b ~/ 2) * (-b ~/ 2)} ${_term(b * (-b ~/ 2))} ${_term(c)} = ${_f(ans)}.',
        'The minimum value is ${_f(ans)}.',
      ],
      'Find the vertex first, then evaluate.',
    );
  }

  MathExercise q2() {
    const p = 3;
    const qv = 5;
    final ans = max(-p, -qv).toDouble();
    return _wp(
      GradeLevel.ten, Strand.algebra, topic,
      'Exam week practice: a garden path width puzzle uses x² $minus ${p + qv}x + ${p * qv} = 0, which factors as (x $minus $p)(x $minus $qv) = 0. What is the larger solution?',
      ans,
      [
        'Set each bracket to zero.',
        'The solutions are $p and $qv.',
        'The larger solution is ${_f(ans)}.',
      ],
      'Each bracket gives one solution.',
    );
  }

  MathExercise q3() {
    const x = 4;
    const a = 2;
    const b = 3;
    final ans = ((x + a) * (x + b)).toDouble();
    return _wp(
      GradeLevel.ten, Strand.algebra, topic,
      'Exam week practice: a concert poster cost model gives (x + $a)(x + $b) dollars. What is the value when x = $x?',
      ans,
      [
        'Put $x in place of x: ($x + $a)($x + $b).',
        'The brackets are ${x + a} and ${x + b}.',
        '${x + a} × ${x + b} = ${_f(ans)}, so the value is ${_f(ans)} dollars.',
      ],
      'Evaluate each bracket, then multiply.',
    );
  }

  MathExercise q4() {
    const b = -8;
    const c = 12;
    final disc = b * b - 4 * c;
    final ans = (-b + sqrt(disc.toDouble())) / 2;
    return _wp(
      GradeLevel.ten, Strand.algebra, topic,
      'Exam week practice: a road trip game bridge length satisfies x² ${_term(b)}x ${_term(c)} = 0. Use the quadratic formula and give the positive solution.',
      ans,
      [
        'The discriminant is $disc and its square root is ${_f(sqrt(disc.toDouble()))}.',
        'x = (${_si(-b)} + ${_f(sqrt(disc.toDouble()))}) ÷ 2.',
        'The positive solution is ${_f(ans)}.',
      ],
      'Use the plus branch of the formula for the positive solution.',
    );
  }

  MathExercise q5() {
    const p = 2;
    const qv = 10;
    final ans = (p + qv) / 2;
    return _wp(
      GradeLevel.ten, Strand.algebra, topic,
      'Exam week practice: a skateboard jump path has zeros at $p and $qv. What is the x coordinate of the vertex?',
      ans,
      [
        'The vertex sits halfway between the zeros.',
        '($p + $qv) ÷ 2 = ${_f(ans)}.',
        'The x coordinate of the vertex is ${_f(ans)}.',
      ],
      'Average the zeros.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.algebra,
    topic,
    'Exam Week Quadratics Drill',
    'Exam week is coming, and a study group rotates through quadratics questions drawn from real plans: focus points in a study app, a garden path puzzle, a concert poster cost, a road trip game, and a skateboard jump. Naming the form of each question is the first move, every time.',
    [q1(), q2(), q3(), q4(), q5()],
  );
}

ScenarioSet _g10ExamTrig() {
  const topic = 'Exam readiness: trigonometry';
  MathExercise q1() {
    final ans = sqrt((6 * 6 + 8 * 8).toDouble());
    return _wp(
      GradeLevel.ten, Strand.spatial, topic,
      'Exam week practice: a cycling route moves 6 km east and 8 km north. What is the straight line distance in kilometres?',
      ans,
      ['Square and add: 36 + 64 = 100.', 'Take the square root of 100.', 'The distance is ${_f(ans)} km.'],
      'Use Pythagoras.',
    );
  }

  MathExercise q2() {
    final ans = _r2(30 * tan(_rad(45)));
    return _wp(
      GradeLevel.ten, Strand.spatial, topic,
      'Exam week practice: from 30 m away, the angle of elevation to the top of a flagpole is 45 degrees. How tall is the flagpole, to two decimal places, in metres?',
      ans,
      [
        'Height = 30 × tan(45°).',
        'tan(45°) = 1, so the height is 30 × 1.',
        'The height is ${_f(ans)} metres.',
      ],
      'Tangent links height to ground distance.',
    );
  }

  MathExercise q3() {
    final ans = _r2(40 * sin(_rad(90)) / sin(_rad(30)));
    return _wp(
      GradeLevel.ten, Strand.spatial, topic,
      'Exam week practice: in a lake triangle, a side of 40 m sits opposite a 30 degree angle, and the unknown side sits opposite a 90 degree angle. Use the sine law to find the unknown side, to two decimal places, in metres.',
      ans,
      [
        'By the sine law, the unknown side equals 40 × sin(90°) ÷ sin(30°).',
        'sin(90°) = 1 and sin(30°) = 0.5, so the side is 40 ÷ 0.5.',
        'The unknown side is ${_f(ans)} metres.',
      ],
      'Pair each side with its opposite angle.',
    );
  }

  MathExercise q4() {
    final ans = _r2(sqrt(5 * 5 + 5 * 5 - 2 * 5 * 5 * cos(_rad(60))));
    return _wp(
      GradeLevel.ten, Strand.spatial, topic,
      'Exam week practice: two trail sections of 5 km and 5 km meet at 60 degrees. Use the cosine law to find the shortcut across, to two decimal places, in kilometres.',
      ans,
      [
        'a² = 25 + 25 $minus 2 × 5 × 5 × cos(60°) = 50 $minus 25 = 25.',
        'Take the square root of 25.',
        'The shortcut is ${_f(ans)} km.',
      ],
      'Apply the cosine law, then take the square root.',
    );
  }

  MathExercise q5() {
    final ans = _r2(24 * sin(_rad(30)));
    return _wp(
      GradeLevel.ten, Strand.spatial, topic,
      'Exam week practice: a zipline cable of 24 m makes a 30 degree angle with the ground. Using sine, what vertical height does it cover, to two decimal places, in metres?',
      ans,
      [
        'Sine of 30 degrees is 0.5.',
        'Height = 24 × 0.5 = ${_f(ans)}.',
        'The vertical height is ${_f(ans)} metres.',
      ],
      'Sine links the opposite side to the hypotenuse.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.spatial,
    topic,
    'Exam Week Trigonometry Drill',
    'Exam week practice mixes the whole trigonometry unit in real settings: a cycling route, a flagpole, a lake triangle, a trail shortcut, and a zipline. The winning habit is to label the triangle first, then choose Pythagoras, a ratio, or a law.',
    [q1(), q2(), q3(), q4(), q5()],
  );
}

ScenarioSet _g10PowersRoots() {
  const topic = 'Powers and square roots';
  MathExercise qp(int base, int exp, String label) {
    var value = 1;
    for (var i = 0; i < exp; i++) {
      value *= base;
    }
    return _wp(
      GradeLevel.ten, Strand.number, topic,
      'A photo collage app doubles a grid pattern. On the $label layout, one cell count works out to $base^$exp. What is the value?',
      value.toDouble(),
      [
        'Multiply the base by itself $exp times: ${List.filled(exp, '$base').join(' × ')}.',
        'The value is $value.',
      ],
      'The exponent counts the multiplications.',
    );
  }

  MathExercise qr(int root, String label) {
    final square = root * root;
    return _wp(
      GradeLevel.ten, Strand.number, topic,
      'A square $label has area $square. What is its side length?',
      root.toDouble(),
      ['$root × $root = $square.', 'The side length is $root.'],
      'Find the number that squares to the area.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.number,
    topic,
    'Collage Grids and Square Tiles',
    'A photo collage app and a tiling project at home both run on powers and square roots. Grid counts grow by repeated multiplication, and square tile areas hand back their side lengths through square roots.',
    [qp(3, 3, 'first'), qp(2, 5, 'second'), qr(12, 'bathroom tile'), qr(15, 'kitchen tile'), qp(5, 2, 'third')],
  );
}

ScenarioSet _g10CentralTendency() {
  const topic = 'Measures of central tendency';
  MathExercise q(List<int> set, String kind, String label) {
    final sum = set.fold<int>(0, (s, v) => s + v);
    final sorted = [...set]..sort();
    double ans;
    List<String> steps;
    if (kind == 'mean') {
      ans = sum / set.length;
      steps = [
        'Add: ${set.join(' + ')} = $sum.',
        'Divide by ${set.length}: $sum ÷ ${set.length} = ${_f(ans)}.',
        'The mean is ${_f(ans)}.',
      ];
    } else if (kind == 'median') {
      ans = sorted[sorted.length ~/ 2].toDouble();
      steps = [
        'Sort the values: ${sorted.join(', ')}.',
        'The middle value is ${_f(ans)}.',
        'The median is ${_f(ans)}.',
      ];
    } else {
      final counts = <int, int>{};
      for (final v in set) {
        counts[v] = (counts[v] ?? 0) + 1;
      }
      final mode = counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
      ans = mode.toDouble();
      steps = [
        'Count how often each value appears.',
        '$mode appears ${counts[mode]} times, more than any other value.',
        'The mode is ${_f(ans)}.',
      ];
    }
    return _wp(
      GradeLevel.ten, Strand.data, topic,
      'A board game league records the $label scores ${set.join(', ')}. What is the $kind of the scores?',
      ans,
      steps,
      kind == 'mean'
          ? 'Add everything and divide by the count.'
          : kind == 'median'
              ? 'Sort first, then take the middle value.'
              : 'The mode is the most common value.',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.data,
    topic,
    'Board Game League Stats',
    'A board game league posts the scores from each game night. The mean shows the typical night, the median shows the middle result, and the mode shows the score that keeps coming up. Together they describe the centre of the league.',
    [
      q([4, 8, 6, 10, 7], 'mean', 'first night'),
      q([12, 15, 9, 21, 18], 'mean', 'second night'),
      q([3, 5, 8, 8, 11], 'median', 'third night'),
      q([6, 9, 9, 12, 9], 'mode', 'fourth night'),
      q([20, 25, 30, 35, 40], 'median', 'final night'),
    ],
  );
}

ScenarioSet _g10SimpleInterest() {
  const topic = 'Simple interest and saving';
  MathExercise q(int principal, double rate, int years, bool askInterest, String label) {
    final interest = _r2(principal * rate * years);
    final ans = askInterest ? interest : _r2(principal + interest);
    return _wp(
      GradeLevel.ten, Strand.financial, topic,
      askInterest
          ? 'A savings account for a $label starts with \$$principal and earns simple interest at ${_f(rate * 100)} percent a year. How much interest is earned in $years years, in dollars?'
          : 'A savings account for a $label starts with \$$principal and earns \$${_f(interest)} of simple interest. What is the final balance, in dollars?',
      ans,
      askInterest
          ? [
              'Interest = principal × rate × time.',
              'Interest = $principal × ${_f(rate)} × $years = ${_f(interest)}.',
              'The interest earned is \$${_f(ans)}.',
            ]
          : [
              'Add the interest to the starting amount.',
              '$principal + ${_f(interest)} = ${_f(ans)}.',
              'The final balance is ${_f(ans)} dollars.',
            ],
      askInterest ? 'Use I = P × r × t.' : 'Balance is principal plus interest.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.ten,
    Strand.financial,
    topic,
    'Saving for a Used Bike',
    'Alex is saving for a used bike and a summer trip, putting money into a simple interest account. The interest is a fixed percent of the starting amount each year, so Alex can predict the balance and plan the purchase date.',
    [
      q(500, 0.04, 3, true, 'bike fund'),
      q(1200, 0.05, 2, true, 'trip fund'),
      q(800, 0.03, 4, false, 'bike fund'),
      q(2000, 0.06, 3, true, 'car fund'),
      q(600, 0.05, 2, false, 'trip fund'),
    ],
  );
}

// ----------------------------------------------------------------
// Grade 11
// ----------------------------------------------------------------

ScenarioSet _g11EvalFunctions() {
  const topic = 'Evaluating functions';
  MathExercise q(int a, int b, int c, int x, String label) {
    final ans = (a * x * x + b * x + c).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'A streaming service models the monthly cost in dollars of the $label plan as f(x) = ${_si(a)}x² ${_term(b)}x ${_term(c)}, where x is the number of extra screens. What is f(${_si(x)})?',
      ans,
      [
        'Put ${_si(x)} in place of x everywhere.',
        'f(${_si(x)}) = ${_si(a * x * x)} ${_term(b * x)} ${_term(c)}.',
        'f(${_si(x)}) = ${_f(ans)}.',
      ],
      'Substitute the value, then follow the order of operations.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Streaming Plan Costs',
    'A family compares streaming plans, and each plan writes its monthly cost as a function of the number of extra screens. Evaluating the function at a screen count gives the real monthly number to compare against the household budget.',
    [q(2, 3, 1, 4, 'basic'), q(1, -5, 6, 3, 'duo'), q(3, 0, -2, 2, 'sports'), q(2, -1, 0, 5, 'family'), q(1, 2, -8, -3, 'student')],
  );
}

ScenarioSet _g11DomainRange() {
  const topic = 'Domain and range';
  MathExercise q(String question, String answer, List<String> distractors, String reason) {
    return _mc(
      GradeLevel.eleven, Strand.algebra, topic, question, answer, distractors,
      [
        reason,
        'Square roots need the inside to be zero or more, and fractions cannot have a zero bottom.',
        'The correct choice is: $answer.',
      ],
      'Watch for square roots and fraction bottoms.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Trail App Functions',
    'A trail app uses functions to turn hike distance into time, elevation, and water needs. Some inputs make no sense for a formula, like a negative inside a square root. Knowing the domain keeps the app from crashing on a real hike.',
    [
      q('A water need model uses f(x) = √(x $minus 4), where x is hours hiked. What is the domain?',
          'x is 4 or more', ['All real numbers', 'x is 0 or more', 'x is more than 4 only'],
          'The inside of the square root must be zero or more, so x minus 4 is at least 0.'),
      q('A pace model uses f(x) = 1 ÷ (x $minus 3). What is the domain?',
          'All real numbers except 3', ['All real numbers', 'All real numbers except 0', 'x is 3 or more'],
          'The bottom of the fraction cannot be zero, so x cannot be 3.'),
      q('A distance model uses f(x) = x² + 2. What is the domain?',
          'All real numbers', ['x is 0 or more', 'All real numbers except 2', 'x is 2 or more'],
          'There is no square root and no fraction, so every input works.'),
      q('A climb model uses f(x) = √(x + 5). What is the domain?',
          'x is $minus 5 or more', ['All real numbers', 'x is 5 or more', 'All real numbers except 5'],
          'The inside must be zero or more, so x is at least negative 5.'),
      q('A snack share model uses f(x) = 10 ÷ (x $minus 7). What is the domain?',
          'All real numbers except 7', ['All real numbers', 'All real numbers except 10', 'x is 7 or more'],
          'The bottom cannot be zero, so x cannot be 7.'),
    ],
  );
}

ScenarioSet _g11Transformations() {
  const topic = 'Transformations of functions';
  MathExercise q(int x, int y, int h, int k, bool askX, String label) {
    final ans = (askX ? x + h : y + k).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'A photo editing app shifts a picture graph. The point (${_si(x)}, ${_si(y)}) is on the graph of f, and g(x) = f(x ${_term(-h)}) ${_term(k)} shifts f right by ${_si(h)} and up by ${_si(k)} for the $label edit. What is the ${askX ? 'x' : 'y'} coordinate of the matching point on g?',
      ans,
      [
        'A shift right by ${_si(h)} adds ${_si(h)} to every x coordinate. A shift up by ${_si(k)} adds ${_si(k)} to every y coordinate.',
        'The point moves to (${_si(x + h)}, ${_si(y + k)}).',
        'The ${askX ? 'x' : 'y'} coordinate is ${_f(ans)}.',
      ],
      'Shifts move every point by the same amounts.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Photo Edit Shifts',
    'A photo editing app moves a picture by shifting its graph. Every point slides right or left and up or down by the same amounts, which is exactly what transformations of functions describe.',
    [q(2, 5, 3, 4, true, 'first'), q(1, 7, -2, 3, false, 'second'), q(4, 0, 5, -1, true, 'third'), q(3, 9, 2, 6, false, 'fourth'), q(6, 1, -3, 5, true, 'fifth')],
  );
}

ScenarioSet _g11Inverse() {
  const topic = 'Inverse functions';
  MathExercise q(int a, int b, int y0, String label) {
    final ans = ((y0 - b) / a).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'A gym app converts training minutes to points with f(x) = ${a}x ${_term(b)} for the $label plan. The inverse undoes f. What is the inverse of f applied to $y0, in minutes?',
      ans,
      [
        'The inverse solves ${a}x ${_term(b)} = $y0 for x.',
        '${a}x = $y0 ${_term(-b)} = ${y0 - b}.',
        'x = ${y0 - b} ÷ $a = ${_f(ans)}, so the inverse applied to $y0 is ${_f(ans)}.',
      ],
      'Swap the roles of input and output, then solve.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Gym Points in Reverse',
    'A gym app turns training minutes into reward points. To plan a workout that hits an exact points goal, you run the function backwards: the inverse takes points and hands back the minutes needed.',
    [q(2, 3, 15, 'starter'), q(3, -4, 20, 'cardio'), q(5, 2, 32, 'strength'), q(4, 7, 27, 'spin'), q(6, 1, 25, 'swim')],
  );
}

ScenarioSet _g11CompleteSquare() {
  const topic = 'Completing the square';
  MathExercise q(int b, int c, bool askVertex, String label) {
    final half = b ~/ 2;
    final ans = (askVertex ? -half : c - half * half).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      askVertex
          ? 'A meal prep cost model for the $label plan is f(x) = x² ${_term(b)}x ${_term(c)}. Completing the square gives vertex form. What is the x coordinate of the vertex?'
          : 'A meal prep cost model for the $label plan is f(x) = x² ${_term(b)}x ${_term(c)}. Completing the square gives vertex form. What is the minimum value of f, in dollars?',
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
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Meal Prep Cost Sweet Spot',
    'A meal prep planner models weekly cost against the number of prepared meals. The cost curve is a parabola, and completing the square reveals the sweet spot: the number of meals where the weekly cost bottoms out.',
    [q(6, 5, true, 'basic'), q(-8, 3, false, 'family'), q(4, -7, true, 'athlete'), q(10, 1, false, 'bulk'), q(-2, 9, true, 'light')],
  );
}

ScenarioSet _g11MaxMin() {
  const topic = 'Maximum and minimum values';
  MathExercise q(int a, int b, int c, String label) {
    final xv = -b / (2 * a);
    final ans = a * xv * xv + b * xv + c;
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'A concert ticket resale model for the $label show gives profit in dollars as f(x) = ${_si(a)}x² ${_term(b)}x ${_term(c)}, where x is the price step. What is the extreme value of f, in dollars?',
      ans,
      [
        'The vertex is at x = negative b over 2a = ${_f(xv)}.',
        'f(${_f(xv)}) = ${_f(a * xv * xv)} ${_term((b * xv).round())} ${_term(c)}.',
        'The extreme value is ${_f(ans)} dollars.',
      ],
      'Find the vertex x first, then substitute it back.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Concert Ticket Peaks',
    'Friends resell extra concert tickets and model the profit against the asking price step. Price too low and money is left behind; price too high and nobody buys. The vertex of the parabola is the peak profit point.',
    [q(-1, 8, 3, 'rock'), q(-2, 12, 5, 'pop'), q(1, -6, 11, 'indie'), q(-1, 10, -4, 'jazz'), q(2, -8, 3, 'folk')],
  );
}

ScenarioSet _g11Discriminant() {
  const topic = 'Discriminant and number of roots';
  MathExercise q(int a, int b, int c, String label) {
    final disc = b * b - 4 * a * c;
    final answer = disc > 0
        ? 'Two different real roots'
        : disc == 0
            ? 'One repeated real root'
            : 'No real roots';
    return _mc(
      GradeLevel.eleven, Strand.algebra, topic,
      'A winter tire grip model for the $label test leads to ${a}x² ${_term(b)}x ${_term(c)} = 0. How many real roots does the equation have?',
      answer,
      ['Two different real roots', 'One repeated real root', 'No real roots', 'Four real roots'],
      [
        'The discriminant is b² $minus 4ac = ${b * b} $minus ${4 * a * c} = ${_si(disc)}.',
        disc > 0
            ? 'A positive discriminant means two different real roots.'
            : disc == 0
                ? 'A discriminant of zero means one repeated real root.'
                : 'A negative discriminant means no real roots.',
        'The correct choice is: $answer.',
      ],
      'Compute b squared minus 4ac and look at its sign.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Winter Tire Test Equations',
    'Before buying winter tires, a family reads test data that leads to quadratic equations. The discriminant answers a question before any solving starts: will the equation give two real roots, one repeated root, or none at all?',
    [q(1, 5, 6, 'first'), q(1, 4, 4, 'second'), q(3, 2, 4, 'third'), q(1, -9, 14, 'fourth'), q(5, 0, 2, 'fifth')],
  );
}

ScenarioSet _g11ExponentLaws() {
  const topic = 'Exponent laws';
  MathExercise q(int base, int m, int n, int p, String label) {
    final exp = m + n - p;
    final ans = pow(base, exp).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.number, topic,
      'A practice investing app shows a growth score for the $label portfolio as $base^$m × $base^$n ÷ $base^$p. What is the value of the score?',
      ans,
      [
        'Multiplying powers with the same base adds the exponents, and dividing subtracts them.',
        'The single exponent is $m + $n $minus $p = $exp.',
        '$base^$exp = ${_f(ans)}, so the value is ${_f(ans)}.',
      ],
      'Add exponents when multiplying, subtract when dividing.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.number, topic, 'Practice Portfolio Scores',
    'A practice investing app, using pretend money, scores each portfolio with powers that share a base. Exponent laws collapse the long products and quotients into one power, which is much faster to read at a glance.',
    [q(2, 3, 4, 2, 'first'), q(3, 2, 2, 1, 'second'), q(5, 2, 1, 0, 'third'), q(2, 5, 3, 4, 'fourth'), q(10, 2, 3, 4, 'fifth')],
  );
}

ScenarioSet _g11PowersRoots() {
  const topic = 'Evaluating powers and roots';
  MathExercise q(String text, double ans, String working, String label) {
    return _wp(
      GradeLevel.eleven, Strand.number, topic,
      'A cooking app scales the $label recipe and needs $text. What is the value?',
      ans,
      [working, 'The value is ${_f(ans)}.'],
      'Take the root first to keep the numbers small.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.number, topic, 'Recipe Scaling Powers',
    'A cooking app scales recipes up and down, and some scale factors are written as fractional powers. The denominator of the exponent is a root and the numerator is a power, so each factor becomes a small whole number.',
    [
      q('8 to the power 2/3', 4, 'The cube root of 8 is 2, and 2² = 4.', 'soup'),
      q('the cube root of 27', 3, '3 × 3 × 3 = 27, so the cube root is 3.', 'sauce'),
      q('32 to the power 1/5', 2, '2 multiplied by itself 5 times gives 32.', 'bread'),
      q('16 to the power 1/2', 4, '4 × 4 = 16, so the square root is 4.', 'salad'),
      q('27 to the power 2/3', 9, 'The cube root of 27 is 3, and 3² = 9.', 'curry'),
    ],
  );
}

ScenarioSet _g11GrowthDecay() {
  const topic = 'Exponential growth and decay';
  MathExercise q(double start, double factor, int n, String label) {
    final ans = _r2(start * pow(factor, n));
    return _wp(
      GradeLevel.eleven, Strand.number, topic,
      'In a practice investing account, the $label holding starts at \$${_f(start)} and changes by a factor of ${_f(factor)} each year. What is it worth after $n years, in dollars?',
      ans,
      [
        'Repeated change multiplies: value = ${_f(start)} × ${_f(factor)}^$n.',
        '${_f(factor)}^$n = ${_f4(pow(factor, n))}.',
        'The value is ${_f(ans)} dollars.',
      ],
      'Multiply the start by the factor raised to the number of years.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.number, topic, 'Practice Account Growth',
    'A practice investing account uses pretend money to show how holdings grow or shrink by the same percent each year. The repeated percent change is exponential, so a few years make a surprising difference.',
    [
      q(200, 1.5, 3, 'tech fund'),
      q(1000, 1.2, 2, 'savings fund'),
      q(500, 0.8, 2, 'game stock'),
      q(250, 2, 3, 'index fund'),
      q(800, 0.9, 2, 'phone stock'),
    ],
  );
}

ScenarioSet _g11CompoundInterest() {
  const topic = 'Compound interest';
  MathExercise q(double principal, double ratePer, int periods, String label) {
    final ans = _r2(principal * pow(1 + ratePer, periods));
    return _wp(
      GradeLevel.eleven, Strand.financial, topic,
      'Saving for a car, Jordan puts \$${_f(principal)} into an account that compounds at ${_f(ratePer * 100)} percent per period for the $label plan. What is the amount after $periods periods, in dollars?',
      ans,
      [
        'Amount = principal × (1 + rate)^periods = ${_f(principal)} × ${_f(1 + ratePer)}^$periods.',
        '${_f(1 + ratePer)}^$periods = ${_f4(pow(1 + ratePer, periods))}.',
        'The amount is ${_f(ans)} dollars.',
      ],
      'Interest earns interest, so the growth factor repeats.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.financial, topic, 'Saving for a First Car',
    'Jordan is saving for a first car in an account that pays compound interest. Each period the interest is added, and the next period pays interest on the bigger amount. The formula A equals P times 1 plus r to the power n tracks the whole climb.',
    [
      q(1000, 0.05, 2, 'two year'),
      q(2000, 0.1, 2, 'boost'),
      q(500, 0.04, 3, 'steady'),
      q(1500, 0.02, 2, 'starter'),
      q(800, 0.25, 2, 'bonus'),
    ],
  );
}

ScenarioSet _g11TrigObtuse() {
  const topic = 'Trig ratios for obtuse angles';
  MathExercise q(String ratio, double angle, String label) {
    final r = _rad(angle);
    final val = ratio == 'sin' ? sin(r) : (ratio == 'cos' ? cos(r) : tan(r));
    final ans = _r2(val);
    return _wp(
      GradeLevel.eleven, Strand.spatial, topic,
      'A drone at the $label park tilts to an obtuse angle of ${_f(angle)} degrees from its start line. What is the $ratio of ${_f(angle)} degrees, to two decimal places?',
      ans,
      [
        'The reference angle is 180 $minus ${_f(angle)} = ${_f(180 - angle)} degrees.',
        'The $ratio of ${_f(180 - angle)} degrees is about ${_f(_r2(ratio == 'sin' ? sin(_rad(180 - angle)) : (ratio == 'cos' ? cos(_rad(180 - angle)) : tan(_rad(180 - angle)))))} and the sign for $ratio in the second quadrant gives the result.',
        'The $ratio of ${_f(angle)} degrees is ${_f(ans)}.',
      ],
      'Use the reference angle, then apply the sign for the second quadrant.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.spatial, topic, 'Drone Tilt Angles',
    'A drone club flies practice patterns where the drone tilts past 90 degrees. The trig ratios still work for these obtuse angles, as long as the reference angle and the sign in the second quadrant are handled with care.',
    [
      q('sin', 120, 'river'),
      q('cos', 120, 'forest'),
      q('sin', 150, 'field'),
      q('cos', 135, 'lake'),
      q('tan', 135, 'hill'),
    ],
  );
}

ScenarioSet _g11SineCosineLaws() {
  const topic = 'Sine and cosine laws';
  MathExercise qs(double sideB, double angA, double angB, String label) {
    final ans = _r2(sideB * sin(_rad(angA)) / sin(_rad(angB)));
    return _wp(
      GradeLevel.eleven, Strand.spatial, topic,
      'On a road trip stop at the $label lookout, a triangle sketch has a side of ${_f(sideB)} km opposite a ${_f(angB)} degree angle, and the unknown side sits opposite a ${_f(angA)} degree angle. Use the sine law to find the unknown side, to two decimal places, in kilometres.',
      ans,
      [
        'By the sine law, the unknown side equals ${_f(sideB)} × sin(${_f(angA)}°) ÷ sin(${_f(angB)}°).',
        'That works out to ${_f(sideB)} × ${_f4(sin(_rad(angA)))} ÷ ${_f4(sin(_rad(angB)))}.',
        'The unknown side is ${_f(ans)} km.',
      ],
      'Pair each side with its opposite angle.',
    );
  }

  MathExercise qc(double b, double c, double angA, String label) {
    final ans = _r2(sqrt(b * b + c * c - 2 * b * c * cos(_rad(angA))));
    return _wp(
      GradeLevel.eleven, Strand.spatial, topic,
      'On a road trip stop at the $label lookout, two roads of ${_f(b)} km and ${_f(c)} km meet at ${_f(angA)} degrees. Use the cosine law to find the straight distance across, to two decimal places, in kilometres.',
      ans,
      [
        'a² = ${_f(b * b)} + ${_f(c * c)} $minus ${_f(_r2(2 * b * c * cos(_rad(angA))))} = ${_f(_r2(b * b + c * c - 2 * b * c * cos(_rad(angA))))}.',
        'Take the square root.',
        'The distance is ${_f(ans)} km.',
      ],
      'The cosine law starts when two sides and the included angle are known.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.spatial, topic, 'Road Trip Lookout Triangles',
    'On a summer road trip, every lookout stop becomes a triangle problem: distances across lakes and valleys that nobody can walk in a straight line. The sine law and the cosine law take turns, depending on what the sketch gives.',
    [
      qs(40, 90, 30, 'first'),
      qc(5, 5, 60, 'second'),
      qs(30, 90, 45, 'third'),
      qc(6, 8, 90, 'fourth'),
      qs(24, 60, 30, 'fifth'),
    ],
  );
}

ScenarioSet _g11Periodic() {
  const topic = 'Periodic behaviour';
  MathExercise q(int b, String label) {
    final ans = 360.0 / b;
    return _wp(
      GradeLevel.eleven, Strand.spatial, topic,
      'A Ferris wheel light pattern at the $label fair is modelled by y = sin(${b}x), with x in degrees. What is the period of the pattern, in degrees?',
      ans,
      [
        'The period is 360 divided by the number multiplying x.',
        'Period = 360 ÷ $b = ${_f(ans)}.',
        'The period is ${_f(ans)} degrees.',
      ],
      'A bigger multiplier means a shorter period.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.spatial, topic, 'Fairground Light Patterns',
    'Fairground rides flash light patterns that repeat in steady cycles. Each pattern is a sine function, and its period says how long one full cycle lasts before the pattern starts over.',
    [q(2, 'first'), q(3, 'second'), q(4, 'third'), q(6, 'fourth'), q(5, 'fifth')],
  );
}

ScenarioSet _g11Arithmetic() {
  const topic = 'Arithmetic sequences and series';
  MathExercise q(int a, int d, int n, bool askSum, String label) {
    final last = a + (n - 1) * d;
    final ans = (askSum ? n * (a + last) / 2 : last).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.number, topic,
      askSum
          ? 'A training plan for the $label program adds the same load each week: week 1 is $a minutes and each week adds $d minutes. What is the total of the first $n weeks, in minutes?'
          : 'A training plan for the $label program starts at $a minutes and adds $d minutes each week. How many minutes is week $n?',
      ans,
      askSum
          ? [
              'The last term is $a + ${n - 1} × $d = $last.',
              'Sum = $n ÷ 2 × ($a + $last) = ${_f(ans)}.',
              'The total is ${_f(ans)} minutes.',
            ]
          : [
              'The nth term is a + (n $minus 1)d.',
              'Week $n is $a + ${n - 1} × $d = ${_f(ans)}.',
              'Week $n is ${_f(ans)} minutes.',
            ],
      askSum ? 'Average the first and last terms, then multiply by the count.' : 'Start plus the steps of size d.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.number, topic, 'Training Plan Build Up',
    'A gym training plan builds load week by week, adding the same number of minutes each time. That steady build is an arithmetic sequence, and its series gives the total training time over the whole block.',
    [
      q(20, 5, 6, false, 'run'),
      q(15, 4, 8, false, 'swim'),
      q(10, 3, 5, true, 'bike'),
      q(12, 6, 4, true, 'row'),
      q(30, 7, 7, false, 'lift'),
    ],
  );
}

ScenarioSet _g11Geometric() {
  const topic = 'Geometric sequences and series';
  MathExercise q(int a, int r, int n, bool askSum, String label) {
    final nth = a * pow(r, n - 1);
    final sum = a * (pow(r, n) - 1) ~/ (r - 1);
    final ans = (askSum ? sum : nth).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.number, topic,
      askSum
          ? 'A streaming show watch party for the $label series grows by a factor of $r each week, starting at $a viewers in week 1. What is the total number of viewers over the first $n weeks?'
          : 'A streaming show watch party for the $label series starts at $a viewers and multiplies by $r each week. How many viewers are there in week $n?',
      ans,
      askSum
          ? [
              'Sum = a(r^n $minus 1) ÷ (r $minus 1) = $a × (${pow(r, n)} $minus 1) ÷ ${r - 1}.',
              'That is $a × ${pow(r, n) - 1} ÷ ${r - 1} = ${_f(ans)}.',
              'The total is ${_f(ans)} viewers.',
            ]
          : [
              'The nth term is a × r^(n $minus 1).',
              'Week $n is $a × $r^${n - 1} = ${_f(ans)}.',
              'Week $n has ${_f(ans)} viewers.',
            ],
      askSum ? 'Use the geometric sum formula.' : 'Multiply by the ratio one step at a time.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.number, topic, 'Watch Party Growth',
    'A watch party for a hit series keeps doubling or tripling as friends invite friends. The growth is geometric: each week multiplies the last, and the series total counts everyone who has watched so far.',
    [
      q(3, 2, 5, false, 'first'),
      q(5, 3, 4, false, 'second'),
      q(2, 2, 4, true, 'third'),
      q(4, 3, 3, true, 'fourth'),
      q(7, 2, 6, false, 'fifth'),
    ],
  );
}

ScenarioSet _g11Annuities() {
  const topic = 'Annuities and future value';
  MathExercise q(double pmt, double i, int n, String label) {
    final ans = _r2(pmt * (pow(1 + i, n) - 1) / i);
    return _wp(
      GradeLevel.eleven, Strand.financial, topic,
      'For a $label trip fund, \$${_f(pmt)} is deposited at the end of each period, and the account pays ${_f(i * 100)} percent per period. What is the future value after $n periods, in dollars?',
      ans,
      [
        'Future value = PMT × ((1 + i)^n $minus 1) ÷ i.',
        '= ${_f(pmt)} × (${_f4(pow(1 + i, n))} $minus 1) ÷ ${_f4(i)} ≈ ${_f(pmt)} × ${_f4((pow(1 + i, n) - 1) / i)}.',
        'The future value is ${_f(ans)} dollars.',
      ],
      'Each deposit grows for the periods that remain after it lands.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.financial, topic, 'Trip Fund Deposits',
    'A group of friends each runs a trip fund with equal deposits every period. The future value formula adds up every deposit plus the interest each one earns, with later deposits earning less because they arrive later.',
    [
      q(100, 0.05, 2, 'spring'),
      q(200, 0.1, 2, 'summer'),
      q(50, 0.04, 3, 'winter'),
      q(150, 0.02, 2, 'fall'),
      q(300, 0.05, 3, 'festival'),
    ],
  );
}

ScenarioSet _g11Mortgage() {
  const topic = 'Mortgage payments';
  MathExercise q(double principal, double i, int n, String label) {
    final factor = pow(1 + i, n);
    final ans = _r2(principal * i * factor / (factor - 1));
    return _wp(
      GradeLevel.eleven, Strand.financial, topic,
      'A family in the $label example borrows \$${_f(principal)} at a monthly rate of ${_f(i * 100)} percent, to be repaid in $n equal monthly payments. What is the monthly payment, in dollars?',
      ans,
      [
        'Payment = P × i × (1 + i)^n ÷ ((1 + i)^n $minus 1).',
        'With i = ${_f4(i)}, (1 + i)^n is about ${_f4(factor)}, and putting those into the formula gives the payment.',
        'The monthly payment is ${_f(ans)} dollars.',
      ],
      'Use the payment formula exactly as given, with the monthly rate.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.financial, topic, 'First Home Payment Plans',
    'Older cousins share how their first home payments were set: one fixed monthly payment that blends principal and interest so the balance reaches zero right at the end. The payment formula spreads the loan evenly over all the months.',
    [
      q(10000, 0.01, 2, 'first'),
      q(20000, 0.005, 2, 'second'),
      q(5000, 0.02, 2, 'third'),
      q(12000, 0.01, 3, 'fourth'),
      q(8000, 0.025, 2, 'fifth'),
    ],
  );
}

ScenarioSet _g11ExamFunctions() {
  const topic = 'Exam readiness: functions';
  MathExercise q1() {
    const a = 2, b = -3, c = 1, x = 3;
    final ans = (a * x * x + b * x + c).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'Exam week practice: a phone battery model is f(x) = ${a}x² ${_term(b)}x ${_term(c)}. What is f($x)?',
      ans,
      ['Substitute $x for x: ${a * x * x} ${_term(b * x)} ${_term(c)}.', 'Add the parts.', 'f($x) = ${_f(ans)}.'],
      'Substitute with brackets, then simplify one line at a time.',
    );
  }

  MathExercise q2() {
    const a = 3, b = -4, y0 = 20;
    final ans = ((y0 - b) / a).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'Exam week practice: a study points function is f(x) = ${a}x ${_term(b)}. What input gives an output of $y0?',
      ans,
      ['Solve ${a}x ${_term(b)} = $y0.', '${a}x = ${y0 - b}.', 'x = ${_f(ans)}.'],
      'Run the function backwards.',
    );
  }

  MathExercise q3() {
    const b = 8, c = 7;
    final half = b ~/ 2;
    final ans = (c - half * half).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'Exam week practice: completing the square on f(x) = x² ${_term(b)}x ${_term(c)} gives vertex form. What is the minimum value of f?',
      ans,
      ['Half of $b is $half, and $half² = ${half * half}.', 'f(x) = (x ${_term(half)})² ${_term(c - half * half)}.', 'The minimum value is ${_f(ans)}.'],
      'The constant in vertex form is the minimum value.',
    );
  }

  MathExercise q4() {
    const base = 2, m = 2, n = 3, p = 1;
    final ans = pow(base, m + n - p).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'Exam week practice: a savings score in a practice app is $base^$m × $base^$n ÷ $base^$p. What is the value?',
      ans,
      ['Add and subtract exponents: $m + $n $minus $p = ${m + n - p}.', '$base^${m + n - p} = ${_f(ans)}.', 'The value is ${_f(ans)}.'],
      'Same base means the exponents combine.',
    );
  }

  MathExercise q5() {
    const x = 1, y = 4, h = 5, k = -2;
    final ans = (y + k).toDouble();
    return _wp(
      GradeLevel.eleven, Strand.algebra, topic,
      'Exam week practice: the point ($x, $y) is on f, and g shifts f right by $h and up by ${_si(k)}. What is the y coordinate of the matching point on g?',
      ans,
      ['An up shift of ${_si(k)} adds ${_si(k)} to every y coordinate.', '$y ${_term(k)} = ${_f(ans)}.', 'The y coordinate is ${_f(ans)}.'],
      'Vertical shifts change y coordinates only.',
    );
  }

  return _set(
    GradeLevel.eleven, Strand.algebra, topic, 'Exam Week Functions Drill',
    'Exam week practice rotates through the functions unit in everyday settings: a phone battery model, study points, a cost curve, a practice savings score, and a shifted graph. Clean substitution and one line at a time is the whole game.',
    [q1(), q2(), q3(), q4(), q5()],
  );
}

ScenarioSet _g11OneVariableData() {
  const topic = 'One variable data analysis';
  MathExercise q(List<int> set, String kind, String label) {
    final sum = set.fold<int>(0, (s, v) => s + v);
    final sorted = [...set]..sort();
    double ans;
    List<String> steps;
    String hint;
    if (kind == 'mean') {
      ans = sum / set.length;
      steps = ['Add: ${set.join(' + ')} = $sum.', 'Divide by ${set.length}: $sum ÷ ${set.length} = ${_f(ans)}.', 'The mean is ${_f(ans)}.'];
      hint = 'Total divided by count.';
    } else if (kind == 'range') {
      final hi = set.reduce(max);
      final lo = set.reduce(min);
      ans = (hi - lo).toDouble();
      steps = ['Largest value: $hi. Smallest value: $lo.', 'Range: $hi $minus $lo = ${_f(ans)}.', 'The range is ${_f(ans)}.'];
      hint = 'Range is largest minus smallest.';
    } else if (kind == 'mode') {
      final counts = <int, int>{};
      for (final v in set) {
        counts[v] = (counts[v] ?? 0) + 1;
      }
      final mode = counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
      ans = mode.toDouble();
      steps = ['Count how often each value appears.', '$mode appears ${counts[mode]} times, more than any other value.', 'The mode is ${_f(ans)}.'];
      hint = 'The mode is the value that appears most often.';
    } else {
      ans = (sorted[sorted.length ~/ 2 - 1] + sorted[sorted.length ~/ 2]) / 2;
      steps = [
        'Sort the values: ${sorted.join(', ')}.',
        'Average the two middle values: (${sorted[sorted.length ~/ 2 - 1]} + ${sorted[sorted.length ~/ 2]}) ÷ 2 = ${_f(ans)}.',
        'The median is ${_f(ans)}.',
      ];
      hint = 'Average the two middle values when the count is even.';
    }
    return _wp(
      GradeLevel.eleven, Strand.data, topic,
      'A swim club records the $label session laps ${set.join(', ')}. What is the $kind of the data?',
      ans, steps, hint,
    );
  }

  return _set(
    GradeLevel.eleven, Strand.data, topic, 'Swim Club Lap Data',
    'A swim club posts lap counts from each training session. One variable data tools describe the sessions: the mean and median find the centre, the mode finds the most common count, and the range shows how spread out the swimmers are.',
    [
      q([6, 9, 12, 15, 18], 'mean', 'first'),
      q([7, 12, 19, 25, 31], 'range', 'second'),
      q([5, 8, 8, 11, 14, 8], 'mode', 'third'),
      q([8, 11, 14, 17, 20, 23], 'median', 'fourth'),
      q([10, 14, 18, 22, 26], 'mean', 'fifth'),
    ],
  );
}

// ----------------------------------------------------------------
// Grade 12
// ----------------------------------------------------------------

ScenarioSet _g12EvalPoly() {
  const topic = 'Evaluating polynomials';
  MathExercise q(int a, int b, int c, int d, int x, String label) {
    final ans = (a * x * x * x + b * x * x + c * x + d).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A concert sound model for the $label set uses f(x) = ${a}x³ ${_term(b)}x² ${_term(c)}x ${_term(d)}, where x is the dial setting. What is f(${_si(x)})?',
      ans,
      [
        'Put ${_si(x)} in place of x. Powers first: ${_si(x)}² = ${x * x} and ${_si(x)}³ = ${x * x * x}.',
        'f(${_si(x)}) = ${a * x * x * x} ${_term(b * x * x)} ${_term(c * x)} ${_term(d)}.',
        'f(${_si(x)}) = ${_f(ans)}.',
      ],
      'Compute the powers before multiplying.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Concert Sound Dial',
    'A sound technician models volume response with a cubic polynomial in the dial setting. Evaluating the polynomial at a setting predicts the response before the band starts, so the dial can be set right the first time.',
    [q(1, 2, 0, 3, 2, 'first'), q(2, -1, 4, 0, 3, 'second'), q(1, 0, -5, 2, 1, 'third'), q(3, 1, 2, -4, 2, 'fourth'), q(1, -3, 3, 5, 4, 'fifth')],
  );
}

ScenarioSet _g12EndBehaviour() {
  const topic = 'End behaviour of polynomials';
  MathExercise q(String question, String answer, List<String> distractors, String reason) {
    return _mc(
      GradeLevel.twelve, Strand.algebra, topic, question, answer, distractors,
      [
        reason,
        'Even degree keeps both ends in the same direction, odd degree sends them in opposite directions, and the sign of the leading coefficient sets which way is up.',
        'The correct choice is: $answer.',
      ],
      'Look only at the highest power term.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Skate Park Ramp Curves',
    'Friends design skate park ramp profiles with polynomials and zoom far out to see where each curve heads. The end behaviour, decided by the highest power term alone, tells them whether a ramp design climbs, falls, or levels at each end.',
    [
      q('What is the end behaviour of f(x) = 2x³ $minus 5x + 1, the first ramp profile?',
          'The ends go in opposite directions',
          ['Both ends grow large positive', 'Both ends grow large negative', 'The graph levels off at y = 1'],
          'The highest term is cubic with a positive coefficient, so the ends go in opposite directions.'),
      q('What is the end behaviour of f(x) = ${minus}3x⁴ + 2x², the second ramp profile?',
          'Both ends grow large negative',
          ['Both ends grow large positive', 'The ends go in opposite directions', 'The graph levels off at y = 0'],
          'The highest term has an even power and a negative coefficient, so both ends fall.'),
      q('What is the end behaviour of f(x) = 5x² $minus 8x + 4, the third ramp profile?',
          'Both ends grow large positive',
          ['Both ends grow large negative', 'The ends go in opposite directions', 'The graph levels off at y = 4'],
          'The highest term has an even power and a positive coefficient, so both ends rise.'),
      q('What is the end behaviour of f(x) = ${minus}x⁵ + 4x, the fourth ramp profile?',
          'The left end grows large positive and the right end grows large negative',
          ['Both ends grow large positive', 'Both ends grow large negative', 'The ends match the cubic pattern exactly'],
          'An odd power sends the ends in opposite directions, and the negative coefficient flips them.'),
      q('What is the end behaviour of f(x) = x⁴ $minus 3x³ + 2, the fifth ramp profile?',
          'Both ends grow large positive',
          ['Both ends grow large negative', 'The ends go in opposite directions', 'The graph levels off at y = 2'],
          'Only the x to the fourth term matters, and its coefficient is positive.'),
    ],
  );
}

ScenarioSet _g12FactorTheorem() {
  const topic = 'The factor theorem';
  MathExercise q(int p, int qv, int r, int a, String label) {
    final ans = (p * a * a + qv * a + r).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A game points polynomial for the $label level is f(x) = ${p}x² ${_term(qv)}x ${_term(r)}. What is the remainder when f is divided by (x $minus ${_si(a)})?',
      ans,
      [
        'The remainder theorem says the remainder equals f(${_si(a)}).',
        'f(${_si(a)}) = ${p * a * a} ${_term(qv * a)} ${_term(r)}.',
        'The remainder is ${_f(ans)}.',
      ],
      'Evaluate the polynomial at the root of the divisor.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Game Points Remainders',
    'A game studio checks points polynomials by dividing them by level factors. The factor theorem turns every division into a quick evaluation: if the value at the root is zero, the bracket is a factor and the level unlocks cleanly.',
    [q(1, 3, 2, 2, 'first'), q(2, -1, 5, 3, 'second'), q(1, 0, -4, 1, 'third'), q(3, 2, 1, 2, 'fourth'), q(1, -5, 6, 4, 'fifth')],
  );
}

ScenarioSet _g12RatesDerivatives() {
  const topic = 'Rates of change and derivatives';
  MathExercise qa(int a, int b, String label) {
    // f(x) = x squared on [a, b]: average rate = a + b
    final ans = (a + b).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A cycling app records distance with f(x) = x², where x is hours on the $label ride. What is the average rate of change from x = $a to x = $b, in kilometres per hour?',
      ans,
      [
        'f($b) = ${b * b} and f($a) = ${a * a}.',
        'Average rate = (${b * b} $minus ${a * a}) ÷ ($b $minus $a) = ${b * b - a * a} ÷ ${b - a}.',
        'The average rate of change is ${_f(ans)} kilometres per hour.',
      ],
      'Change in output divided by change in input.',
    );
  }

  MathExercise qd(int a, int b, int c, int x0, String label) {
    final ans = (3 * a * x0 * x0 + 2 * b * x0 + c).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A drone climb model for the $label flight is f(x) = ${a}x³ ${_term(b)}x² ${_term(c)}x. What is the value of the derivative at x = ${_si(x0)}?',
      ans,
      [
        'Differentiate term by term: the derivative is ${3 * a}x² ${_term(2 * b)}x ${_term(c)}.',
        'Put x = ${_si(x0)} in: ${3 * a * x0 * x0} ${_term(2 * b * x0)} ${_term(c)}.',
        'The derivative at ${_si(x0)} is ${_f(ans)}.',
      ],
      'Bring each exponent down and reduce it by one.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Ride and Drone Rates',
    'A cycling app and a drone club both live on rates of change. Average rate over a stretch is a slope between two points, and the derivative sharpens that to a single instant, like the exact climb speed of a drone right now.',
    [
      qa(1, 3, 'morning'),
      qd(1, 2, 3, 2, 'first'),
      qa(2, 5, 'evening'),
      qd(2, 0, 5, 1, 'second'),
      qd(1, -3, 4, 3, 'third'),
    ],
  );
}

ScenarioSet _g12LogEval() {
  const topic = 'Evaluating logarithms';
  MathExercise q(int base, int exp, String label) {
    final value = pow(base, exp);
    final ans = (log(value.toDouble()) / log(base.toDouble())).roundToDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A photo app multiplies image detail by $base at each step. On the $label image, the detail count is $value, written as a power of $base. What is log base $base of $value?',
      ans,
      [
        'Log base $base asks: $base raised to what power gives $value?',
        '$base^$exp = $value.',
        'The logarithm is ${_f(ans)}.',
      ],
      'Rewrite the value as a power of the base.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Photo Detail Growth',
    'A photo app sharpens an image in steps, and each mode multiplies the detail count by a fixed factor: one mode doubles it, another triples it, and others multiply it by 5 or by 10. Logarithms answer the backwards question: given the final detail count, how many steps of that factor produced it?',
    [q(2, 5, 'first'), q(3, 3, 'second'), q(10, 4, 'third'), q(5, 2, 'fourth'), q(2, 7, 'fifth')],
  );
}

ScenarioSet _g12LogLaws() {
  const topic = 'Logarithm laws';
  MathExercise q(String question, double ans, List<String> steps, String hint) {
    return _wp(GradeLevel.twelve, Strand.algebra, topic, question, ans, steps, hint);
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Music Loudness Logs',
    'A music app measures signal levels with base 2 logarithms. The log laws let the app combine channels: products become sums, quotients become differences, and powers become products, all in a few quick steps.',
    [
      q('Two channels have log base 2 levels from signals of 8 and 4. Using the product law, what is log base 2 of 8 × 4?',
          (log(32) / log(2)).roundToDouble(),
          ['8 × 4 = 32.', '32 is 2 to the power 5.', 'The logarithm is 5.'],
          'Multiply first, then rewrite as a power of 2.'),
      q('A mix divides a signal of 32 by a signal of 4. Using the quotient law, what is log base 2 of 32 ÷ 4?',
          (log(8) / log(2)).roundToDouble(),
          ['32 ÷ 4 = 8.', '8 is 2 to the power 3.', 'The logarithm is 3.'],
          'Divide first, then rewrite as a power of 2.'),
      q('A signal of 4 is squared in an effect. Using the power law, what is 2 × log base 2 of 4?',
          2 * (log(4) / log(2)),
          ['Log base 2 of 4 is 2, since 2² = 4.', '2 × 2 = 4.', 'The value is 4.'],
          'The power law brings the exponent out front.'),
      q('What is log base 3 of 9 + log base 3 of 3?',
          (log(9) / log(3)) + (log(3) / log(3)),
          ['Log base 3 of 9 is 2 and log base 3 of 3 is 1.', '2 + 1 = 3.', 'The sum is 3.'],
          'Evaluate each log, then add.'),
      q('What is log base 10 of 1000 $minus log base 10 of 10?',
          (log(1000) / log(10)) - (log(10) / log(10)),
          ['Log base 10 of 1000 is 3 and log base 10 of 10 is 1.', '3 $minus 1 = 2.', 'The difference is 2.'],
          'Evaluate each log, then subtract.'),
    ],
  );
}

ScenarioSet _g12SolveExp() {
  const topic = 'Solving exponential equations';
  MathExercise q(int base, int shift, int exp, String label) {
    final value = pow(base, exp);
    final ans = (exp - shift).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A practice account balance puzzle for the $label round gives $base^(x ${_term(shift)}) = $value. What is x?',
      ans,
      [
        'Rewrite $value as a power of $base: $value = $base^$exp.',
        'With the same base, the exponents are equal: x ${_term(shift)} = $exp.',
        'x = ${_f(ans)}.',
      ],
      'Make both sides share one base.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Balance Puzzle Rounds',
    'A practice account game hides its round number inside an exponential equation. Writing the balance as a power of the same base makes the exponents match, and the round number falls out.',
    [q(2, 1, 5, 'first'), q(3, -2, 4, 'second'), q(5, 3, 3, 'third'), q(2, -4, 6, 'fourth'), q(10, 2, 3, 'fifth')],
  );
}

ScenarioSet _g12LogApps() {
  const topic = 'Logarithm applications';
  MathExercise qp(int n, String label) {
    final ans = n.toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A pool testing kit for the $label pool measures a hydrogen ion concentration of 10^($minus$n) moles per litre. The pH is the negative log base 10 of the concentration. What is the pH?',
      ans,
      [
        'pH = negative log base 10 of 10^($minus$n).',
        'Log base 10 of 10^($minus$n) is $minus$n, and the negative of that is $n.',
        'The pH is ${_f(ans)}.',
      ],
      'The exponent is the log; the pH flips its sign.',
    );
  }

  MathExercise qr(double diff, String label) {
    final ans = pow(10, diff).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'A science news clip compares two earthquakes near the $label region. The larger one measures ${_f(diff)} Richter steps above the smaller one. How many times as intense is the larger earthquake?',
      ans,
      [
        'Each Richter step multiplies intensity by 10.',
        'A gap of ${_f(diff)} steps multiplies intensity by 10^${_f(diff)}.',
        'The larger earthquake is ${_f(ans)} times as intense.',
      ],
      'Raise 10 to the size of the Richter gap.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Pool Tests and Earthquakes',
    'Logarithmic scales show up at the pool and on the news. pH compresses tiny concentrations into friendly numbers, and the Richter scale turns enormous earthquake intensity ratios into single steps.',
    [qp(7, 'community'), qp(5, 'school'), qr(2, 'coastal'), qp(3, 'hot tub'), qr(3, 'inland')],
  );
}

ScenarioSet _g12Radians() {
  const topic = 'Radians and degrees';
  MathExercise q(double deg, String label) {
    final ans = deg * pi / 180;
    return _wp(
      GradeLevel.twelve, Strand.spatial, topic,
      'A skateboard trick at the $label park rotates ${_f(deg)} degrees. Convert the rotation to radians, to two decimal places.',
      ans,
      [
        'Multiply by pi over 180.',
        '${_f(deg)} × pi ÷ 180 = ${_f(ans)}.',
        'The angle is ${_f(ans)} radians.',
      ],
      'A full turn is 2 pi radians and also 360 degrees.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.spatial, topic, 'Trick Rotation Angles',
    'Skateboard and snowboard tricks are named by their rotation, and video apps log the same spins in radians. Converting between degrees and radians lets the two descriptions talk to each other.',
    [q(180, 'first'), q(90, 'second'), q(45, 'third'), q(270, 'fourth'), q(120, 'fifth')],
  );
}

ScenarioSet _g12SpecialAngles() {
  const topic = 'Exact trig values at special angles';
  MathExercise q(String ratio, double angle, String label) {
    final r = _rad(angle);
    final val = ratio == 'sin' ? sin(r) : (ratio == 'cos' ? cos(r) : tan(r));
    final ans = _r2(val);
    return _wp(
      GradeLevel.twelve, Strand.spatial, topic,
      'A ramp design app for the $label park needs the exact style value of $ratio of ${_f(angle)} degrees. Give the value to two decimal places.',
      ans,
      [
        'The angle ${_f(angle)} degrees is one of the special angles from the two key triangles.',
        'Its $ratio value, to two decimal places, comes straight from those triangles.',
        'The $ratio of ${_f(angle)} degrees is ${_f(ans)}.',
      ],
      'Picture the 45 45 90 and 30 60 90 triangles.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.spatial, topic, 'Ramp Design Special Angles',
    'A ramp design app leans on the special angles, whose sine, cosine, and tangent values are known exactly from two triangles. Knowing them cold keeps the design work fast and calculator free.',
    [
      q('sin', 30, 'first'),
      q('cos', 60, 'second'),
      q('tan', 45, 'third'),
      q('sin', 90, 'fourth'),
      q('tan', 60, 'fifth'),
    ],
  );
}

ScenarioSet _g12AmpPeriodPhase() {
  const topic = 'Amplitude period and phase shift';
  MathExercise q(int a, int b, int d, int k, String ask, String label) {
    double ans;
    List<String> steps;
    if (ask == 'amplitude') {
      ans = a.toDouble();
      steps = ['The amplitude is the value of A in front of the sine.', 'A = $a.', 'The amplitude is ${_f(ans)}.'];
    } else if (ask == 'period') {
      ans = 360 / b;
      steps = ['The period is 360 divided by B.', '360 ÷ $b = ${_f(ans)}.', 'The period is ${_f(ans)} degrees.'];
    } else if (ask == 'phase shift') {
      ans = d.toDouble();
      steps = ['The phase shift is the d inside the brackets, shifting right.', 'd = $d.', 'The phase shift is ${_f(ans)} degrees.'];
    } else {
      ans = k.toDouble();
      steps = ['The midline is set by k, the constant added at the end.', 'k = ${_si(k)}.', 'The midline value is ${_f(ans)}.'];
    }
    return _wp(
      GradeLevel.twelve, Strand.spatial, topic,
      'A tide chart model for the $label bay is y = $a sin($b(x $minus $d)) ${_term(k)}. What is the $ask of the model?',
      ans, steps,
      'Read the parameters in order: A, then B, then d, then k.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.spatial, topic, 'Tide Chart Models',
    'A kayaking club reads tide charts modelled by sine functions. Amplitude says how high the tide swings, the period says how often, the phase shift says when, and the midline says the level everything swings around.',
    [
      q(3, 2, 15, 4, 'amplitude', 'first'),
      q(2, 3, 10, 1, 'period', 'second'),
      q(5, 1, 40, 2, 'phase shift', 'third'),
      q(4, 6, 20, -3, 'midline', 'fourth'),
      q(7, 4, 25, 6, 'period', 'fifth'),
    ],
  );
}

ScenarioSet _g12SinusoidalModels() {
  const topic = 'Sinusoidal models';
  MathExercise q(int a, double angle, int k, String label) {
    final ans = _r2(a * sin(_rad(angle)) + k);
    return _wp(
      GradeLevel.twelve, Strand.spatial, topic,
      'A Ferris wheel height model for the $label fair is h = $a sin(angle) ${_term(k)}, in metres. At an angle of ${_f(angle)} degrees, what is the height, to two decimal places, in metres?',
      ans,
      [
        'sin(${_f(angle)}°) = ${_f(_r2(sin(_rad(angle))))}.',
        'h = $a × ${_f(_r2(sin(_rad(angle))))} ${_term(k)} = ${_f(ans)}.',
        'The height is ${_f(ans)} metres.',
      ],
      'Compute the angle first, then scale and shift.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.spatial, topic, 'Ferris Wheel Heights',
    'The fairground Ferris wheel rises and falls in a perfect sine pattern. A sinusoidal model turns the wheel angle into a height, so riders can predict exactly when they will be at the top.',
    [q(10, 90, 12, 'morning'), q(8, 30, 10, 'midday'), q(12, 90, 5, 'afternoon'), q(9, 0, 11, 'evening'), q(15, 30, 7, 'night')],
  );
}

ScenarioSet _g12PermComb() {
  const topic = 'Permutations and combinations';
  MathExercise q(int n, int r, bool perm, String label) {
    final ans = (perm ? _nPr(n, r) : _nCr(n, r)).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.data, topic,
      perm
          ? 'At the $label tournament, $n players compete and $r ranked spots are awarded in order. How many ways can the ranked spots be filled?'
          : 'A $label club chooses a committee of $r from $n members, where order does not matter. How many different committees are possible?',
      ans,
      perm
          ? [
              'Order matters, so use permutations: ${n}P$r = $n! ÷ ${n - r}!.',
              '${n}P$r = ${_f(ans)}.',
              'There are ${_f(ans)} ways.',
            ]
          : [
              'Order does not matter, so use combinations: ${n}C$r = $n! ÷ ($r! × ${n - r}!).',
              '${n}C$r = ${_f(ans)}.',
              'There are ${_f(ans)} committees.',
            ],
      perm ? 'Ranked spots mean order matters.' : 'A committee cares only about who is chosen.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.data, topic, 'Tournament and Club Choices',
    'Tournament rankings and club committees both count choices, but they count differently. Rankings care about order, committees do not, and picking permutations or combinations correctly is the whole skill.',
    [
      q(8, 3, true, 'chess'),
      q(10, 3, false, 'robotics'),
      q(6, 2, true, 'track'),
      q(9, 4, false, 'drama'),
      q(7, 3, false, 'coding'),
    ],
  );
}

ScenarioSet _g12ProbCounting() {
  const topic = 'Probability with counting';
  MathExercise q(int fav, int total, String label, String event) {
    final ans = fav / total;
    return _wp(
      GradeLevel.twelve, Strand.data, topic,
      'At the $label fair game, $total equally likely outcomes are possible and $fav of them count as $event. What is the probability of $event, as a decimal?',
      ans,
      [
        'Probability is favourable outcomes over total outcomes.',
        'Probability = $fav ÷ $total = ${_f(ans)}.',
        'The probability is ${_f(ans)}.',
      ],
      'Count the favourable outcomes and the total outcomes.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.data, topic, 'Fair Game Probabilities',
    'Fair games at the school fair are won or lost on counting. With equally likely outcomes, probability is just favourable outcomes over total outcomes, and careful counting beats guessing every time.',
    [
      q(3, 6, 'ring toss', 'a win'),
      q(5, 20, 'raffle', 'a prize'),
      q(1, 4, 'spinner', 'landing on red'),
      q(9, 12, 'card draw', 'drawing a face card style win'),
      q(7, 10, 'dice booth', 'a bonus roll'),
    ],
  );
}

ScenarioSet _g12ExpectedValue() {
  const topic = 'Expected value';
  MathExercise q(List<(double, double)> outcomes, String label) {
    var total = 0.0;
    for (final (v, p) in outcomes) {
      total += v * p;
    }
    final ans = _r2(total);
    final parts = outcomes.map((o) => '${_f(o.$1)} × ${_f(o.$2)}').join(' + ');
    return _wp(
      GradeLevel.twelve, Strand.data, topic,
      'A $label raffle style game pays out dollars with these values and probabilities: ${outcomes.map((o) => '\$${_f(o.$1)} with probability ${_f(o.$2)}').join(', ')}. What is the expected value, in dollars?',
      ans,
      [
        'Multiply each outcome by its probability and add.',
        'Expected value = $parts = ${_f(ans)}.',
        'The expected value is ${_f(ans)} dollars.',
      ],
      'Expected value is the long run average result.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.data, topic, 'Raffle Fair Prices',
    'A school raffle sets ticket prices by expected value, the long run average payout per play. Charge more than the expected value and the raffle profits on average; charge less and it slowly loses money.',
    [
      q([(10, 0.5), (0, 0.5)], 'first'),
      q([(20, 0.25), (4, 0.75)], 'second'),
      q([(5, 0.4), (15, 0.6)], 'third'),
      q([(100, 0.1), (0, 0.9)], 'fourth'),
      q([(8, 0.5), (12, 0.25), (0, 0.25)], 'fifth'),
    ],
  );
}

ScenarioSet _g12MeanSd() {
  const topic = 'Mean and standard deviation';
  MathExercise q(List<int> set, bool askSd, String label) {
    final mean = set.fold<int>(0, (s, v) => s + v) / set.length;
    var sq = 0.0;
    for (final v in set) {
      sq += (v - mean) * (v - mean);
    }
    final sd = sqrt(sq / set.length);
    final ans = askSd ? sd : mean;
    return _wp(
      GradeLevel.twelve, Strand.data, topic,
      'A running club records the $label run times in minutes as ${set.join(', ')}. What is the ${askSd ? 'standard deviation' : 'mean'} of the times?${askSd && (sd * 100).round() / 100 != sd ? ' Give your answer to two decimal places.' : ''}',
      ans,
      askSd
          ? [
              'The mean is ${_f(mean)}.',
              'Square the gaps from the mean, average them, and take the square root: the result is ${_f(sd)}.',
              'The standard deviation is ${_f(ans)}.',
            ]
          : [
              'Add: ${set.join(' + ')} = ${set.fold<int>(0, (s, v) => s + v)}.',
              'Divide by ${set.length}: the mean is ${_f(mean)}.',
              'The mean is ${_f(ans)}.',
            ],
      askSd ? 'Standard deviation measures the typical gap from the mean.' : 'Add everything and divide by the count.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.data, topic, 'Running Club Times',
    'A running club tracks training times to see both the typical run and how consistent the group is. The mean gives the centre, and the standard deviation gives the spread, which tells the coach whether the group runs as one pack.',
    [
      q([2, 4, 4, 4, 5, 5, 7, 9], false, 'first'),
      q([2, 4, 4, 4, 5, 5, 7, 9], true, 'first'),
      q([10, 12, 14, 16, 18], false, 'second'),
      q([5, 5, 5, 5, 5], true, 'third'),
      q([1, 3, 5, 7, 9], true, 'fourth'),
    ],
  );
}

ScenarioSet _g12NormalDist() {
  const topic = 'Normal distribution';
  MathExercise q(String question, String answer, List<String> distractors, String reason) {
    return _mc(
      GradeLevel.twelve, Strand.data, topic, question, answer, distractors,
      [
        reason,
        'The empirical rule says about 68 percent within 1 standard deviation, 95 percent within 2, and 99.7 percent within 3, split evenly at the mean.',
        'The correct choice is: $answer.',
      ],
      'Remember 68, 95, 99.7 and split at the mean.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.data, topic, 'Exam Score Bell Curves',
    'Class exam scores often form a bell curve. The empirical rule turns a mean and a standard deviation into quick percents, so a student can estimate how many scores landed in any band without counting them all.',
    [
      q('Scores have mean 70 and standard deviation 5. About what percent of scores lie between 65 and 75?',
          '68 percent', ['34 percent', '95 percent', '99.7 percent'],
          '65 and 75 are each 1 standard deviation from the mean.'),
      q('Scores have mean 70 and standard deviation 5. About what percent of scores lie between 60 and 80?',
          '95 percent', ['68 percent', '47.5 percent', '99.7 percent'],
          '60 and 80 are each 2 standard deviations from the mean.'),
      q('Scores have mean 50 and standard deviation 4. About what percent of scores lie above 54?',
          '16 percent', ['34 percent', '68 percent', '84 percent'],
          'Above the mean is 50 percent, and the band from 50 to 54 holds about 34 percent, leaving about 16 percent above 54.'),
      q('Scores have mean 100 and standard deviation 15. About what percent of scores lie between 70 and 130?',
          '95 percent', ['68 percent', '99.7 percent', '50 percent'],
          '70 and 130 are each 2 standard deviations from the mean.'),
      q('Scores have mean 80 and standard deviation 2. About what percent of scores lie below 80?',
          '50 percent', ['34 percent', '68 percent', '16 percent'],
          'The bell curve is symmetric, so half the values lie below the mean.'),
    ],
  );
}

ScenarioSet _g12Vectors() {
  const topic = 'Vectors and components';
  MathExercise q(int x, int y, String label) {
    final ans = sqrt((x * x + y * y).toDouble());
    return _wp(
      GradeLevel.twelve, Strand.spatial, topic,
      'A delivery drone on the $label route flies $x km east and $y km north, a vector with components ($x, $y). What is the magnitude of the vector, in kilometres?',
      ans,
      [
        'Magnitude comes from Pythagoras: square both components and add.',
        'Magnitude² = ${x * x} + ${y * y} = ${x * x + y * y}.',
        'The magnitude is ${_f(ans)} km.',
      ],
      'Treat the components as the sides of a right triangle.',
    );
  }

  MathExercise qadd(int x1, int y1, int x2, int y2, bool askX, String label) {
    final ans = (askX ? x1 + x2 : y1 + y2).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.spatial, topic,
      'A delivery drone on the $label route flies vector ($x1, $y1) and then vector ($x2, $y2). What is the ${askX ? 'x' : 'y'} component of the total vector?',
      ans,
      [
        'Add the components one axis at a time.',
        'The total vector is (${x1 + x2}, ${y1 + y2}).',
        'The ${askX ? 'x' : 'y'} component is ${_f(ans)}.',
      ],
      'Vectors add component by component.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.spatial, topic, 'Drone Delivery Routes',
    'A delivery drone describes every route as a vector: how far east and how far north. Components add when routes join, and Pythagoras turns the components into the straight line magnitude the battery has to cover.',
    [
      q(3, 4, 'first'),
      q(6, 8, 'second'),
      qadd(2, 5, 4, 1, true, 'third'),
      q(5, 12, 'fourth'),
      qadd(7, 3, 1, 6, false, 'fifth'),
    ],
  );
}

ScenarioSet _g12SinkingLoan() {
  const topic = 'Sinking funds and loan payments';
  MathExercise qs(double target, double i, int n, String label) {
    final factor = pow(1 + i, n);
    final ans = _r2(target * i / (factor - 1));
    return _wp(
      GradeLevel.twelve, Strand.financial, topic,
      'A $label sinking fund must reach \$${_f(target)} in $n periods at ${_f(i * 100)} percent per period. What equal payment per period is needed, in dollars?',
      ans,
      [
        'Payment = target × i ÷ ((1 + i)^n $minus 1).',
        'With i = ${_f4(i)}, (1 + i)^n is about ${_f4(factor)}, and putting those into the formula gives the payment.',
        'The payment is ${_f(ans)} dollars.',
      ],
      'A sinking fund builds toward a target with regular payments.',
      ansText: '\$${_f(ans)}',
    );
  }

  MathExercise ql(double principal, double i, int n, String label) {
    final factor = pow(1 + i, n);
    final ans = _r2(principal * i * factor / (factor - 1));
    return _wp(
      GradeLevel.twelve, Strand.financial, topic,
      'A $label loan of \$${_f(principal)} at ${_f(i * 100)} percent per period is repaid in $n equal payments. What is each payment, in dollars?',
      ans,
      [
        'Payment = P × i × (1 + i)^n ÷ ((1 + i)^n $minus 1).',
        'With i = ${_f4(i)}, (1 + i)^n is about ${_f4(factor)}, and putting those into the formula gives the payment.',
        'The payment is ${_f(ans)} dollars.',
      ],
      'A loan payment shrinks a balance to zero on schedule.',
      ansText: '\$${_f(ans)}',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.financial, topic, 'Trip Fund and Gear Loan',
    'Saving for a group trip and paying off a gear loan are mirror images. A sinking fund builds to a target with equal payments, and a loan payment schedule shrinks a balance to zero, and both run on the same annuity machinery.',
    [
      qs(2100, 0.05, 2, 'spring trip'),
      ql(10000, 0.01, 2, 'camera gear'),
      qs(4200, 0.1, 2, 'summer trip'),
      ql(5000, 0.02, 2, 'bike'),
      qs(1050, 0.05, 3, 'winter trip'),
    ],
  );
}

ScenarioSet _g12ExamAdvanced() {
  const topic = 'Exam readiness: advanced functions';
  MathExercise q1() {
    const a = 1, b = 2, c = 0, d = 3, x = 2;
    final ans = (a * x * x * x + b * x * x + c * x + d).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'Exam week practice: a stage lighting model is f(x) = ${a}x³ ${_term(b)}x² ${_term(c)}x ${_term(d)}. What is f($x)?',
      ans,
      ['Powers first: $x² = ${x * x} and $x³ = ${x * x * x}.', 'f($x) = ${a * x * x * x} ${_term(b * x * x)} ${_term(c * x)} ${_term(d)}.', 'f($x) = ${_f(ans)}.'],
      'Name the family of the question first: this one is a polynomial.',
    );
  }

  MathExercise q2() {
    final ans = (log(16) / log(2)).roundToDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'Exam week practice: a photo app detail count reaches 16 after doubling steps from 1. What is log base 2 of 16?',
      ans,
      ['2 raised to what power gives 16?', '2^4 = 16.', 'The logarithm is ${_f(ans)}.'],
      'Rewrite the value as a power of the base.',
    );
  }

  MathExercise q3() {
    const base = 3, exp = 4;
    final value = pow(base, exp);
    const ans = 4.0;
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'Exam week practice: a practice account puzzle gives $base^x = $value. What is x?',
      ans,
      ['$value is $base to the power $exp.', 'With the same base, the exponents match.', 'x = ${_f(ans)}.'],
      'Rewrite the number side as a power of the base.',
    );
  }

  MathExercise q4() {
    const a = 1, b = 0, c = -6, x0 = 2;
    final ans = (3 * a * x0 * x0 + 2 * b * x0 + c).toDouble();
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'Exam week practice: for f(x) = ${a}x³ ${_term(c)}x, what is the value of the derivative at x = $x0?',
      ans,
      ['The derivative is ${3 * a}x² ${_term(c)}.', 'Put x = $x0 in: ${3 * a * x0 * x0} ${_term(c)} = ${_f(ans)}.', 'The derivative at $x0 is ${_f(ans)}.'],
      'Differentiate term by term, then substitute.',
    );
  }

  MathExercise q5() {
    final ans = _r2(sin(_rad(30)));
    return _wp(
      GradeLevel.twelve, Strand.algebra, topic,
      'Exam week practice: a ramp app needs sin of 30 degrees. Give the value to two decimal places.',
      ans,
      ['30 degrees is a special angle from the 30 60 90 triangle.', 'Its sine is one half.', 'The value is ${_f(ans)}.'],
      'Special angles have known exact values.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.algebra, topic, 'Exam Week Advanced Functions Drill',
    'Exam week practice blends the whole advanced functions course in real settings: stage lighting, a photo app, a practice account, a drone style derivative, and a ramp app. The winning habit is classification: name the family in the first five seconds, then use that family tools.',
    [q1(), q2(), q3(), q4(), q5()],
  );
}

ScenarioSet _g12PowersNotation() {
  const topic = 'Powers and scientific notation';
  MathExercise qp(int base, int exp, String label) {
    var value = 1;
    for (var i = 0; i < exp; i++) {
      value *= base;
    }
    return _wp(
      GradeLevel.twelve, Strand.number, topic,
      'A storage app for the $label library counts files in groups. One count works out to $base^$exp. What is the value?',
      value.toDouble(),
      ['Multiply the base by itself $exp times.', 'The value is $value.'],
      'The exponent counts the multiplications.',
    );
  }

  MathExercise qs(double coef, int power, String label) {
    var value = coef;
    for (var i = 0; i < power; i++) {
      value *= 10;
    }
    return _wp(
      GradeLevel.twelve, Strand.number, topic,
      'A $label photo library size is written as ${_f(coef)} × 10^$power photos. Write it as a standard number.',
      value,
      ['Move the decimal point $power places to the right.', 'The number is ${_f(value)}.'],
      'A positive power of 10 makes the number bigger.',
    );
  }

  return _set(
    GradeLevel.twelve, Strand.number, topic, 'Photo Library Counts',
    'A photo library app juggles huge counts: files, pixels, and backups. Powers keep the counts short, and scientific notation writes the biggest numbers in a line instead of a paragraph of zeros.',
    [
      qp(2, 6, 'first'),
      qp(3, 4, 'second'),
      qs(4, 3, 'first'),
      qs(2.5, 4, 'second'),
      qs(6.2, 3, 'third'),
    ],
  );
}

final List<ScenarioSet> seniorScenarios = [
  _g10Expanding(),
  _g10Factoring(),
  _g10SolveSquare(),
  _g10VertexFactored(),
  _g10InterceptsFactored(),
  _g10QuadraticFormula(),
  _g10Midpoint(),
  _g10Distance(),
  _g10Slope(),
  _g10LineEquation(),
  _g10Circle(),
  _g10TrigRatios(),
  _g10SineLaw(),
  _g10CosineLaw(),
  _g10Elevation(),
  _g10Systems(),
  _g10LinearQuadratic(),
  _g10ExamQuadratics(),
  _g10ExamTrig(),
  _g10PowersRoots(),
  _g10CentralTendency(),
  _g10SimpleInterest(),
  _g11EvalFunctions(),
  _g11DomainRange(),
  _g11Transformations(),
  _g11Inverse(),
  _g11CompleteSquare(),
  _g11MaxMin(),
  _g11Discriminant(),
  _g11ExponentLaws(),
  _g11PowersRoots(),
  _g11GrowthDecay(),
  _g11CompoundInterest(),
  _g11TrigObtuse(),
  _g11SineCosineLaws(),
  _g11Periodic(),
  _g11Arithmetic(),
  _g11Geometric(),
  _g11Annuities(),
  _g11Mortgage(),
  _g11ExamFunctions(),
  _g11OneVariableData(),
  _g12EvalPoly(),
  _g12EndBehaviour(),
  _g12FactorTheorem(),
  _g12RatesDerivatives(),
  _g12LogEval(),
  _g12LogLaws(),
  _g12SolveExp(),
  _g12LogApps(),
  _g12Radians(),
  _g12SpecialAngles(),
  _g12AmpPeriodPhase(),
  _g12SinusoidalModels(),
  _g12PermComb(),
  _g12ProbCounting(),
  _g12ExpectedValue(),
  _g12MeanSd(),
  _g12NormalDist(),
  _g12Vectors(),
  _g12SinkingLoan(),
  _g12ExamAdvanced(),
  _g12PowersNotation(),
];
