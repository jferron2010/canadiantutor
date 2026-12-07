// Lessons for Grade 11 topics, Ontario MCR3U, MCF3M, and MBF3C.
// Direct explanations written for a high school student.
// All user facing text avoids dashes.

import '../models.dart';

Lesson _l(Strand strand, String topic, String explanation) => Lesson(
      grade: GradeLevel.eleven,
      strand: strand,
      topic: topic,
      explanation: explanation,
    );

List<Lesson> get grade11Lessons => [
      _l(Strand.algebra, 'Evaluating functions',
          'Function notation f of x means: take the rule and apply it to the input x. Evaluating is substitution, nothing more. Replace every x with the given value, use brackets for negative inputs, and follow the order of operations.'),
      _l(Strand.algebra, 'Domain and range',
          'The domain is the set of inputs a function accepts and the range is the set of outputs it can produce. Square roots restrict the domain because the inside cannot be negative, and fractions restrict it because the bottom cannot be zero.'),
      _l(Strand.algebra, 'Transformations of functions',
          'In g of x equals f of x minus h plus k, the graph of f shifts right by h and up by k. Changes inside the brackets act on x coordinates and often feel backwards, while changes outside act on y coordinates in the direction you expect.'),
      _l(Strand.algebra, 'Inverse functions',
          'An inverse undoes a function: it takes an output back to the input that produced it. To find an inverse value, solve the equation output equals rule for the input. Graphically, the inverse is the reflection of the function in the line y equals x.'),
      _l(Strand.algebra, 'Completing the square',
          'Completing the square rewrites x squared plus bx plus c in vertex form. Take half of b, square it, and use it to build a perfect square bracket. The constant left over is the y coordinate of the vertex when the leading coefficient is 1.'),
      _l(Strand.algebra, 'Maximum and minimum values',
          'A parabola that opens upward has a minimum at its vertex, and one that opens downward has a maximum. The x coordinate of the vertex is negative b over 2a. Substitute that x back in to get the extreme value itself.'),
      _l(Strand.algebra, 'Discriminant and number of roots',
          'The discriminant b squared minus 4ac tells you how many real roots a quadratic has before you solve it. Positive means two different real roots, zero means one repeated root, and negative means no real roots.'),
      _l(Strand.number, 'Exponent laws',
          'Multiplying powers with the same base adds the exponents, dividing subtracts them, and a power of a power multiplies them. A zero exponent gives 1, and a negative exponent means the reciprocal. These laws are the engine behind most exponential questions.'),
      _l(Strand.number, 'Evaluating powers and roots',
          'A fractional exponent combines a power and a root: the bottom of the fraction is the root and the top is the power. So 8 to the power 2 over 3 means the cube root of 8, squared, which is 4. Taking the root first keeps the numbers small.'),
      _l(Strand.number, 'Exponential growth and decay',
          'Repeated percent change is exponential. Growth by r percent each period multiplies by 1 plus r over 100 each time, and decay multiplies by 1 minus r over 100. After n periods the amount is the start times that factor to the power n.'),
      _l(Strand.financial, 'Compound interest',
          'Compound interest pays interest on interest. The amount after n periods is A equals P times 1 plus r to the power n, where r is the rate per compounding period. Match the rate and the count to the compounding frequency, for example monthly means 12 periods per year.'),
      _l(Strand.spatial, 'Trig ratios for obtuse angles',
          'For angles between 90 and 180 degrees, use the reference angle, which is 180 minus the angle. Sine stays positive in the second quadrant, while cosine and tangent are negative. Compute the ratio of the reference angle, then apply the sign.'),
      _l(Strand.spatial, 'Sine and cosine laws',
          'The sine law pairs each side with its opposite angle and works in any triangle. The cosine law handles the cases the sine law cannot start, namely two sides with the included angle, or three sides. Choosing the right law is most of the problem.'),
      _l(Strand.spatial, 'Periodic behaviour',
          'A periodic function repeats its values in regular cycles. The period is the length of one full cycle. For y equals sin of Bx with x in degrees, the period is 360 divided by B, so a larger B squeezes the cycles closer together.'),
      _l(Strand.number, 'Arithmetic sequences and series',
          'An arithmetic sequence adds the same difference each step. The nth term is a plus n minus 1 times d. The sum of the first n terms is n over 2 times the first term plus the last term, which is just the average term times the count.'),
      _l(Strand.number, 'Geometric sequences and series',
          'A geometric sequence multiplies by the same ratio each step. The nth term is a times r to the power n minus 1. The sum formula is a times r to the n minus 1, all over r minus 1, valid whenever r is not 1.'),
      _l(Strand.financial, 'Annuities and future value',
          'An annuity is a series of equal deposits. Its future value is PMT times the quantity 1 plus i to the n minus 1, divided by i. Later deposits earn less interest because they sit in the account for fewer periods, and the formula accounts for that automatically.'),
      _l(Strand.financial, 'Mortgage payments',
          'A mortgage payment blends principal and interest so the balance reaches zero exactly at the end of the term. The payment formula given in class spreads the loan evenly: M equals P times i times 1 plus i to the n, divided by 1 plus i to the n minus 1. The monthly rate i is the yearly rate divided by 12 in most textbook questions.'),
      _l(Strand.algebra, 'Exam readiness: functions',
          'Function exams reward clean substitution and clear reasoning about domain, inverses, and vertices. Write the rule, substitute with brackets, and simplify one line at a time. Most lost marks come from sign errors, not from hard ideas.'),
    ];
