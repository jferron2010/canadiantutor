// Deep dive texts for grades 10 to 12, phase 2.
// One entry for every lesson topic in the senior grades, including
// the strand fill topics, keyed by grade number and topic.
// Each entry gives a second method or a deeper insight in plain
// words. All user facing text avoids dashes.

const Map<String, String> seniorDeepDives = {
  // Grade 10
  '10|Expanding binomials':
      'A second way to expand is to draw an area grid with the two parts of each bracket on the sides and add the four small areas. The grid shows why every term in one bracket must meet every term in the other, and it makes missing a product much harder.',
  '10|Factoring simple trinomials':
      'A deeper check is to multiply your two brackets back out and compare all three terms, not just the last one. If the middle term is wrong, the two numbers have the right product but the wrong sum, so swap in a different factor pair of c.',
  '10|Solving x squared equals k':
      'Every equation of this shape has two solutions, a positive root and its negative twin, because a negative number squared also gives a positive result. Story questions about lengths use the positive root, but pure equations expect both, so note which kind you are answering.',
  '10|Vertex from factored form':
      'Once you have the x coordinate of the vertex, putting it back into the original equation gives the y coordinate, which is the maximum or minimum value. The two zeros and the vertex together let you sketch the whole parabola in seconds.',
  '10|Intercepts from factored form':
      'The x intercepts come from setting each bracket to zero, which is really the factoring work in reverse. A useful picture is that a parabola can cross the x axis twice, touch it once, or miss it entirely, and the factored form tells you which case you have.',
  '10|The quadratic formula':
      'The discriminant inside the formula is a preview: a perfect square means tidy roots, a positive non square means messy decimal roots, and a negative means no real roots at all. Checking it first tells you what kind of answer to expect before you compute anything.',
  '10|Midpoint of a line segment':
      'The midpoint formula is just averaging, and averaging works one coordinate at a time because x and y move independently. You can run it backwards too: given one endpoint and the midpoint, double the midpoint and subtract the known endpoint to find the other end.',
  '10|Distance between two points':
      'Distance is Pythagoras wearing a coordinate costume: the two points and the corner between them always form a right triangle. Memorizing the common triples, such as 3 4 5 and 5 12 13 and their multiples, lets you skip the square root step on many questions.',
  '10|Slope of a line':
      'Slope is a rate, so it always carries units in a story, like metres of height per kilometre of trail. A slope of zero means flat, a positive slope climbs, a negative slope falls, and a vertical line has no defined slope at all.',
  '10|Equation of a line':
      'Another route to b is to graph the line and read where it crosses the y axis, which is exactly what b means. In stories, b is the starting value before anything changes, like the monthly fee before any data is used.',
  '10|Equation of a circle':
      'Any point can be tested against the circle equation: if x squared plus y squared equals r squared the point is on the circle, if it is smaller the point is inside, and if it is larger the point is outside. That one test answers a whole family of questions.',
  '10|Sine cosine and tangent ratios':
      'The three ratios are linked: tangent is sine divided by cosine, which is why tangent passes 1 exactly at 45 degrees. Choosing a ratio is really choosing the pair of sides in the question, so label opposite, adjacent, and hypotenuse before touching the calculator.',
  '10|The sine law':
      'The sine law hides a neat fact: each side divided by the sine of its opposite angle equals twice the radius of the circle drawn through all three corners of the triangle. It also explains the ambiguous case, where one set of data can describe two different triangles.',
  '10|The cosine law':
      'When the included angle is exactly 90 degrees, cosine is zero and the cosine law collapses into plain Pythagoras. Seeing the law as Pythagoras with a correction term makes it easier to remember and to trust.',
  '10|Angles of elevation':
      'The angle of depression from the top of an object equals the angle of elevation from the bottom, because the two horizontal lines are parallel. That swap lets you solve problems measured from a balcony or a cliff top with the same tangent setup.',
  '10|Systems of equations':
      'Graphing a system shows the solution as the single point where the two lines cross, which is why some systems have no solution (parallel lines) or endless solutions (the same line twice). Elimination and substitution are just faster ways of finding that crossing point.',
  '10|Linear and quadratic relations':
      'Second differences being constant is the fingerprint of a quadratic, just as constant first differences fingerprint a linear relation. If neither is constant, the relation may be exponential, which is a hint to look at ratios between terms instead.',
  '10|Exam readiness: quadratics':
      'On an exam, form is a strategy choice: factored form for zeros, vertex form for the extreme value, and standard form for the y intercept and the formula. Converting between forms is often the whole question wearing a disguise.',
  '10|Exam readiness: trigonometry':
      'The fastest exam habit is a labelled sketch before any formula, because most errors are setup errors, not arithmetic errors. If the triangle has a right angle, ratios and Pythagoras are in play; if not, go straight to the sine or cosine law.',
  '10|Powers and square roots':
      'Powers and roots undo each other, so estimating a root between two known squares gives a strong sanity check. Knowing the squares up to 20 by heart turns most root questions into recognition instead of calculation.',
  '10|Measures of central tendency':
      'The mean uses every value, so one extreme score can drag it, while the median ignores extremes and stays put. Choosing which centre to report is a judgement call, and good data work names both when they disagree.',
  '10|Simple interest and saving':
      'Simple interest grows in a straight line because the interest is always computed on the original amount. That makes it easy to predict, but slower than compound growth, where the line bends upward over time.',
  // Grade 11
  '11|Evaluating functions':
      'Function notation is a machine label: f of 3 means the machine ran on the input 3, and the answer is the output, not a multiplication. Reading it that way prevents the classic slip of treating f(x) as f times x.',
  '11|Domain and range':
      'Domain and range swap when you pass to the inverse function, because inputs and outputs trade places. Restrictions also travel: a square root in the original becomes a range restriction in the inverse.',
  '11|Transformations of functions':
      'Changes inside the brackets act on x and often feel backwards, while changes outside act on y exactly as written. A reliable method is to track three or four key points through the shift instead of trying to picture the whole graph at once.',
  '11|Inverse functions':
      'A function only has an inverse that is itself a function when each output comes from exactly one input. Graphically the inverse is the reflection in the line y equals x, so every point (a, b) becomes the point (b, a).',
  '11|Completing the square':
      'Completing the square is the engine that proves the quadratic formula and builds the equation of a circle. The core move never changes: take half of the middle coefficient, square it, and balance what you added.',
  '11|Maximum and minimum values':
      'The vertex formula negative b over 2a comes from the axis of symmetry sitting halfway between the roots. Whether the vertex is a maximum or a minimum depends only on the sign of a: positive opens up, negative opens down.',
  '11|Discriminant and number of roots':
      'The discriminant also measures how close a parabola comes to touching the x axis. A discriminant of zero means the vertex sits exactly on the axis, which is why the root repeats.',
  '11|Exponent laws':
      'Every exponent law is repeated multiplication in disguise: adding exponents is just counting total factors of the base. A negative exponent means the reciprocal because dividing by the base enough times crosses below 1 into fractions.',
  '11|Evaluating powers and roots':
      'A fractional exponent can be read two ways, root then power or power then root, and both give the same value. Taking the root first keeps the numbers small, which is why calculators and good students do it in that order.',
  '11|Exponential growth and decay':
      'Exponential change has a doubling time (or a halving time for decay) that never changes, no matter where you start. That constant doubling time is the surest way to tell exponential growth from linear growth in a table.',
  '11|Compound interest':
      'Compounding frequency matters: the same yearly rate compounded monthly grows a little faster than compounded yearly, because interest starts earning interest sooner. Comparing offers means matching the rate and the period before comparing anything else.',
  '11|Trig ratios for obtuse angles':
      'The unit circle explains the signs: sine follows the height of a point on the circle, cosine follows its horizontal position. Past 90 degrees the height is still positive but the horizontal position turns negative, which is exactly the second quadrant pattern.',
  '11|Sine and cosine laws':
      'Choosing between the laws is a data question: a side with its opposite angle starts the sine law, while two sides with the included angle, or three sides, start the cosine law. The cosine law can also find an angle once all three sides are known.',
  '11|Periodic behaviour':
      'Real periodic patterns, like tides and daylight, rarely start at zero, so their models add a phase shift and a midline to the basic sine wave. The period still comes from the same place: how much input one full cycle consumes.',
  '11|Arithmetic sequences and series':
      'The series formula works because pairing the first and last terms, the second and second last, and so on always gives the same sum. That pairing trick is credited to the young Gauss and it turns a long addition into one multiplication.',
  '11|Geometric sequences and series':
      'When the ratio sits between negative 1 and 1, the terms shrink and the endless sum settles at a finite value, a over 1 minus r. When the ratio is 1 or larger in size, the sum grows without bound instead.',
  '11|Annuities and future value':
      'An annuity due, where deposits land at the start of each period, is worth exactly one extra period of interest on the ordinary annuity value. Spotting which kind a question describes is worth real marks.',
  '11|Mortgage payments':
      'Early mortgage payments are mostly interest and later ones are mostly principal, even though the payment itself never changes. That is why the balance falls slowly at first and faster near the end of the term.',
  '11|Exam readiness: functions':
      'Function exams are won on setup: write the rule, substitute with brackets, and simplify one line at a time. Most lost marks come from sign slips with negative inputs, so slow down exactly there.',
  '11|One variable data analysis':
      'The mean and median can tell different stories about the same data when a few very large or small values pull the mean away from the centre. Reporting the range beside them warns the reader how spread out the story really is.',
  // Grade 12
  '12|Evaluating polynomials':
      'A faster evaluation method is nesting, also called Horner method: multiply by x and add the next coefficient, over and over. It uses fewer operations and is the same process as synthetic division, so the last number it produces is also a remainder.',
  '12|End behaviour of polynomials':
      'End behaviour ignores every term except the leading one because, for very large x, the highest power outgrows all the others combined. Near zero the picture flips: the constant and low power terms shape the middle of the graph.',
  '12|The factor theorem':
      'Testing possible roots is a search problem: for a polynomial with whole number coefficients, any tidy root must be a factor of the constant term divided by a factor of the leading coefficient. That short list is where exam questions expect you to look first.',
  '12|Rates of change and derivatives':
      'Average rate is the slope of a secant line, and the derivative is what that slope approaches as the interval shrinks to a single point. That limit idea is why the derivative gives the slope of the tangent, the line that just touches the curve.',
  '12|Evaluating logarithms':
      'A logarithm is an exponent wearing a different outfit, so every log question can be rewritten as a power question. If a log has no tidy answer, it sits between two whole numbers, and naming those neighbours is a useful estimate.',
  '12|Logarithm laws':
      'The log laws are the exponent laws translated: products become sums because powers add when bases multiply. The laws only work when every log shares the same base, which is the first thing to check.',
  '12|Solving exponential equations':
      'When the two sides cannot share a base, logarithms unlock the equation instead: take a log of both sides and the exponent comes down as a multiplier. That single move handles almost every exponential equation ever set.',
  '12|Logarithm applications':
      'Decibels, pH, and Richter all compress multiplication into addition, which is why a change of 1 on the scale always means ten times the underlying quantity. Adding two steps never means double; it means a hundred times.',
  '12|Radians and degrees':
      'Radians are natural in calculus because the arc length formula becomes simply radius times angle, with no conversion factor. That is why derivative rules for sine and cosine only hold when the angle is measured in radians.',
  '12|Exact trig values at special angles':
      'All the special angle values come from just two triangles: half of a square gives the 45 degree values, and half of an equilateral triangle gives the 30 and 60 degree values. Redrawing those two triangles is faster and safer than memorizing a table.',
  '12|Amplitude period and phase shift':
      'Phase shift is the parameter students most often misread, because the shift is the value that makes the inside of the brackets zero. Writing the function as A sin of B times (x minus d) plus k keeps d honest.',
  '12|Sinusoidal models':
      'Building a model from a story runs in a fixed order: the midline is the average of the highest and lowest values, the amplitude is half their gap, and the period comes from the cycle length. With those three set, the phase shift just lines the model up with the starting point.',
  '12|Permutations and combinations':
      'Combinations equal permutations divided by the arrangements of the chosen items, which is why the combination count is always smaller. If a question mentions order, ranking, or distinct roles, that division should not happen.',
  '12|Probability with counting':
      'Counting the complement is often easier: the probability of at least one success is 1 minus the probability of none. Many hard looking probability questions collapse once you count the outcomes you do not want instead.',
  '12|Expected value':
      'Expected value is a weighted mean, so it does not have to be an outcome that can actually happen. A fair game is priced exactly at its expected value, and any price above it favours the house in the long run.',
  '12|Mean and standard deviation':
      'Squaring the gaps does two jobs: it makes every gap positive and it punishes large gaps more than small ones. About two thirds of typical data falls within one standard deviation of the mean, which makes the number a quick spread check.',
  '12|Normal distribution':
      'Any normal value can be located by counting how many standard deviations it sits from the mean, a count often called a z score. Symmetry does the rest: the percent on one side of the mean mirrors the other side.',
  '12|Vectors and components':
      'Components let a two dimensional problem split into two one dimensional problems, one per axis. The magnitude and direction can always be rebuilt from the components with Pythagoras and an inverse tangent.',
  '12|Sinking funds and loan payments':
      'A sinking fund and a loan are the same formula read in opposite directions: one grows payments into a future target, the other shrinks a present balance to zero. Keeping the rate per period matched to the payment period is the step that protects the answer.',
  '12|Exam readiness: advanced functions':
      'Classification is the exam skill that pays for all the others: name the family of each question in the first seconds, then reach for that family tools. Showing the substitution line protects part marks even when a later arithmetic slip happens.',
  '12|Powers and scientific notation':
      'Scientific notation makes size comparisons instant because the power of ten does most of the talking before the decimal part matters. It also keeps multiplication tidy: multiply the decimals and add the powers of ten.',
};
