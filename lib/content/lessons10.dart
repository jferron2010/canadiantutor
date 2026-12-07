// Lessons for Grade 10 topics, Ontario MPM2D and MFM2P.
// Direct explanations written for a high school student.
// All user facing text avoids dashes.

import '../models.dart';

Lesson _l(Strand strand, String topic, String explanation) => Lesson(
      grade: GradeLevel.ten,
      strand: strand,
      topic: topic,
      explanation: explanation,
    );

List<Lesson> get grade10Lessons => [
      _l(Strand.algebra, 'Expanding binomials',
          'Expanding means multiplying out brackets. Each term in the first bracket multiplies each term in the second. To evaluate an expansion at a given x, you can substitute first and then multiply the two numbers, which is usually faster and less error prone.'),
      _l(Strand.algebra, 'Factoring simple trinomials',
          'A trinomial x squared plus bx plus c factors when you can find two numbers that multiply to c and add to b. Those two numbers go into the brackets. Setting each bracket to zero then gives the solutions of the related equation.'),
      _l(Strand.algebra, 'Solving x squared equals k',
          'If x squared equals a number, x is the square root of that number or its negative. Exams often ask for the positive solution only, so read the question. If k is negative there is no real solution.'),
      _l(Strand.algebra, 'Vertex from factored form',
          'In factored form the zeros are visible: they are the values that make each bracket zero. The vertex lies on the axis of symmetry, which is exactly halfway between the two zeros, so average the zeros to get the x coordinate of the vertex.'),
      _l(Strand.algebra, 'Intercepts from factored form',
          'The x intercepts are the zeros of the function. The y intercept is the value at x equals zero, which in factored form is just the product of the two constant terms in the brackets.'),
      _l(Strand.algebra, 'The quadratic formula',
          'The quadratic formula solves any quadratic equation ax squared plus bx plus c equals zero. The part under the square root, b squared minus 4ac, is the discriminant. When it is a perfect square the solutions are whole numbers or simple fractions.'),
      _l(Strand.spatial, 'Midpoint of a line segment',
          'The midpoint of a segment is the average of the endpoints, coordinate by coordinate. Average the x values for the x coordinate and the y values for the y coordinate.'),
      _l(Strand.spatial, 'Distance between two points',
          'Distance comes from Pythagoras. Find the horizontal and vertical changes between the points, square them, add, and take the square root. Watch for the classic triples such as 3 4 5 and 5 12 13, which save time.'),
      _l(Strand.spatial, 'Slope of a line',
          'Slope is rise over run: the change in y divided by the change in x. Keep the order consistent, subtracting the same point first in both the top and the bottom. A negative slope means the line falls as x increases.'),
      _l(Strand.spatial, 'Equation of a line',
          'In y equals mx plus b, m is the slope and b is the y intercept. Given a slope and a point, substitute the point into the equation and solve for b. That completes the equation.'),
      _l(Strand.spatial, 'Equation of a circle',
          'A circle centred at the origin with radius r has equation x squared plus y squared equals r squared. Any point on the circle satisfies it, so the radius is the distance from the origin to any point on the circle.'),
      _l(Strand.spatial, 'Sine cosine and tangent ratios',
          'In a right triangle, sine is opposite over hypotenuse, cosine is adjacent over hypotenuse, and tangent is opposite over adjacent. Label the sides relative to the angle you are using before you pick a ratio. Answers here are rounded to two decimal places.'),
      _l(Strand.spatial, 'The sine law',
          'The sine law says each side divided by the sine of its opposite angle is the same for all three sides of any triangle. Use it when you know a side and its opposite angle plus one more piece of information.'),
      _l(Strand.spatial, 'The cosine law',
          'The cosine law generalizes Pythagoras to any triangle: a squared equals b squared plus c squared minus 2bc cos A. Use it when you know two sides and the angle between them, or all three sides.'),
      _l(Strand.spatial, 'Angles of elevation',
          'The angle of elevation is measured upward from the horizontal. These problems are right triangles in disguise: the distance along the ground is the adjacent side and the height is the opposite side, so tangent is usually the ratio you need.'),
      _l(Strand.algebra, 'Systems of equations',
          'A system asks for values that satisfy two equations at once. Adding or subtracting the equations can eliminate one variable. Always check the solution in both original equations before moving on.'),
      _l(Strand.algebra, 'Linear and quadratic relations',
          'Linear relations graph as straight lines and have constant first differences. Quadratic relations involve x squared, graph as parabolas, and have constant second differences. Checking differences in a table is the fastest way to classify a relation.'),
      _l(Strand.algebra, 'Exam readiness: quadratics',
          'Exam questions mix the whole quadratics unit: expanding, factoring, the quadratic formula, vertices, and intercepts. Before calculating, decide which form the question is really about. Factored form shows zeros, vertex form shows the vertex, and standard form shows the y intercept immediately.'),
      _l(Strand.spatial, 'Exam readiness: trigonometry',
          'Exam trigonometry mixes right triangle ratios with the sine and cosine laws and angles of elevation. Start every question with a labelled diagram. If the triangle is not right angled, reach for the sine or cosine law instead of SOH CAH TOA.'),
    ];
