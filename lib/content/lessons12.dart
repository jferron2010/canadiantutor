// Lessons for Grade 12 topics, Ontario MHF4U, MCV4U, and MDM4U.
// Direct explanations written for a high school student.
// All user facing text avoids dashes.

import '../models.dart';

Lesson _l(Strand strand, String topic, String explanation) => Lesson(
      grade: GradeLevel.twelve,
      strand: strand,
      topic: topic,
      explanation: explanation,
    );

List<Lesson> get grade12Lessons => [
      _l(Strand.algebra, 'Evaluating polynomials',
          'Evaluating a polynomial is substitution plus the order of operations. Compute the powers first, then the products, then add. With negative inputs, keep the input in brackets so the signs of the even powers come out right.'),
      _l(Strand.algebra, 'End behaviour of polynomials',
          'End behaviour describes what y does as x grows very large in either direction. Only the highest degree term matters. Even degrees send both ends the same way, odd degrees send them in opposite directions, and the sign of the leading coefficient decides up or down.'),
      _l(Strand.algebra, 'The factor theorem',
          'The remainder when a polynomial is divided by x minus a equals the value of the polynomial at a. If that value is zero, x minus a is a factor. This one fact turns division questions into evaluation questions.'),
      _l(Strand.algebra, 'Rates of change and derivatives',
          'The average rate of change of a function over an interval is the change in the output divided by the change in the input: the slope of the secant line joining the two points. The derivative is the instantaneous version of the same idea. For polynomials, differentiate term by term: bring the exponent down as a multiplier and reduce the exponent by one. Constants vanish, and evaluating the derivative at a point gives the slope of the tangent there.'),
      _l(Strand.algebra, 'Evaluating logarithms',
          'A logarithm is an exponent. Log base b of a value asks: b raised to what power gives this value? If you can rewrite the value as a power of the base, the logarithm is that exponent.'),
      _l(Strand.algebra, 'Logarithm laws',
          'Logs turn multiplication into addition, division into subtraction, and powers into multiplication. The product law says log of a product is the sum of the logs, provided every log shares the same base. Most log questions are one law applied carefully.'),
      _l(Strand.algebra, 'Solving exponential equations',
          'When both sides of an exponential equation can be written with the same base, the exponents must be equal. Rewrite the number side as a power of the base, set the exponents equal, and solve the resulting simple equation.'),
      _l(Strand.algebra, 'Logarithm applications',
          'Logarithmic scales compress huge ranges into manageable numbers. pH is the negative log base 10 of the hydrogen ion concentration, and each Richter step means ten times the intensity. In both cases the log is doing the same job: turning multiplication into addition.'),
      _l(Strand.spatial, 'Radians and degrees',
          'A radian measures an angle by arc length: one full turn is 2 pi radians. To convert degrees to radians multiply by pi over 180, and to go back multiply by 180 over pi. Calculus uses radians almost everywhere, so fluency here matters.'),
      _l(Strand.spatial, 'Exact trig values at special angles',
          'The angles 0, 30, 45, 60, and 90 degrees have exact sine and cosine values built from two triangles: the 45 45 90 and the 30 60 90. Knowing them cold removes calculator dependence and makes exact answer questions fast.'),
      _l(Strand.spatial, 'Amplitude period and phase shift',
          'In y equals A sin of B times x minus d plus k, A is the amplitude, the period is 360 over B in degrees, d is the phase shift, and k sets the midline. Read the parameters off in that order and most graphing questions answer themselves.'),
      _l(Strand.spatial, 'Sinusoidal models',
          'Tides, Ferris wheels, and daylight hours are all modelled with sine functions. To evaluate a model, compute the angle first, take its sine, then scale by the amplitude and shift by the midline. Keep the angle mode consistent with the model.'),
      _l(Strand.data, 'Permutations and combinations',
          'Permutations count arrangements where order matters, and combinations count groups where it does not. Use nPr when ranking or assigning distinct roles, and nCr when choosing a committee or a hand of cards. The combination count is always the smaller of the two.'),
      _l(Strand.data, 'Probability with counting',
          'When outcomes are equally likely, probability is favourable outcomes over total outcomes. Counting both numbers well is the whole skill: list systematically or use permutations and combinations instead of guessing.'),
      _l(Strand.data, 'Expected value',
          'Expected value is the long run average result of a random process. Multiply each outcome by its probability and add. It is the fair price benchmark for games and raffles: pay more than the expected value and you lose on average.'),
      _l(Strand.data, 'Mean and standard deviation',
          'The mean is the balance point of a data set. The standard deviation measures the typical distance of values from the mean: square the gaps, average them, and take the square root. A bigger standard deviation means a more spread out set.'),
      _l(Strand.data, 'Normal distribution',
          'A normal distribution is the familiar bell curve, symmetric about its mean. The empirical rule says about 68 percent of values lie within 1 standard deviation of the mean, 95 percent within 2, and 99.7 percent within 3. Symmetry lets you split those percents at the mean.'),
      _l(Strand.spatial, 'Vectors and components',
          'A vector has size and direction. Its components describe how far it reaches along each axis, and the magnitude comes from Pythagoras applied to the components. Adding vectors means adding components one axis at a time.'),
      _l(Strand.financial, 'Sinking funds and loan payments',
          'A sinking fund builds toward a target amount with regular payments, and a loan payment schedule does the reverse, shrinking a balance to zero. Both use the same annuity machinery. Use the formula exactly as given in the question and keep the rate per period consistent with the payment period.'),
      _l(Strand.algebra, 'Exam readiness: advanced functions',
          'Advanced functions exams blend polynomials, exponentials, logs, and trig in a single paper. The winning habit is classification: name the family of each question in the first five seconds, then use that family tools. Show the substitution line; it protects part marks even when arithmetic slips.'),
    ];
