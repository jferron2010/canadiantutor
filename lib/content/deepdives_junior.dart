// Deep dive texts for grades 7 to 9, keyed by grade number and
// topic. Each entry gives a second method or a deeper insight in
// plain words, in two to four sentences. All text avoids dashes.

const Map<String, String> juniorDeepDives = {
  // Grade 7
  '7|Adding and subtracting integers':
      'Counters give another way to see integer adding: picture positive chips and negative chips, and let one of each cancel out as a zero pair. Whatever chips remain after the cancelling are the answer. This picture explains why subtracting a negative adds, because taking away negative chips leaves more positives behind.',
  '7|Fractions with unlike denominators':
      'A faster route is to multiply the two bottom numbers to get a common bottom, then simplify at the end. It always works, even when it is not the smallest common bottom. Checking that your answer is in lowest terms keeps the two routes in agreement. For 1/2 + 1/3, that route gives 3/6 + 2/6 = 5/6 directly.',
  '7|Factors and multiples':
      'Prime factorization unlocks both skills at once: the greatest common factor uses the primes the two numbers share, and the least common multiple uses every prime at its highest power. Writing numbers as products of primes turns listing into reading. For 12 and 18, the shared primes give 2 × 3 = 6 as the greatest common factor, and the highest powers give 36 as the least common multiple.',
  '7|Exponents and square roots':
      'Square roots can be estimated between neighbours: since 50 sits between 49 and 64, its square root sits between 7 and 8. That estimate is a strong check on calculator work. It also shows why most square roots are not whole numbers. For the square root of 50, start with that estimate and refine it toward about 7.07 when a closer value is needed.',
  '7|Fractions, decimals, and percents':
      'A percent is just a fraction with bottom 100 wearing a different outfit, so every conversion is really one idea. Thinking of 0.35 as 35 hundredths makes the fraction, decimal, and percent forms easy to jump between. Pick whichever form the question makes cheapest to use. So 35 percent, 0.35, and 35/100 all name the same amount in a test score or a sale.',
  '7|Whole numbers to 1 billion':
      'Reading a big number in groups of three digits works because each group repeats the same pattern of ones, tens, and hundreds at a new scale. Billions, millions, and thousands are just group names. This is why a comma every three digits makes huge numbers readable at a glance. The number 2,340,000, for example, is read as two million, three hundred forty thousand, with no ones group spoken.',
  '7|Comparing and ordering rational numbers':
      'Benchmarks speed up comparing: check each number against 0, against one half, and against 1 before doing any exact work. Most comparisons are settled by benchmarks alone. Exact conversion to decimals is only needed when two numbers land in the same benchmark zone. The numbers negative one half and 0.25, for instance, are settled at once because one sits below zero and the other sits above it.',
  '7|Numbers between two amounts':
      'Between any two different numbers there are always more numbers, no matter how close the pair is. Adding one more decimal place always finds room, and adding two places finds even more. Mathematicians call this density, and it is why measurement answers can keep getting more precise. Between 1.3 and 1.4, for instance, sit 1.31, 1.35, and 1.39, and each one can be split again the same way.',
  '7|Rounding decimals':
      'Rounding is really a question about which neighbour is closer on the number line. The digit after the rounding place is a shortcut for that distance check. When the digit is exactly 5, the convention is to round up, which keeps long lists of roundings from drifting downward. Rounding 3.76 to one decimal place gives 3.8, because 6 in the next place pulls it up toward the nearer neighbour.',
  '7|Multiplying integers':
      'The sign rules come from patterns: as one factor drops by 1 through zero, the products drop by a steady amount, and the pattern forces negative times negative to be positive. Repeated addition explains negative times positive, but the pattern argument covers every case. Trust the pattern and the rules stop feeling arbitrary.',
  '7|Dividing integers':
      'Division answers can be checked by the multiplication they undo: if a division gives 7, then divisor times 7 must return the starting number. This check also proves the sign rules for division must match the ones for multiplication. When in doubt, multiply back. If negative 20 divided by 4 gives negative 5, then 4 times negative 5 returns negative 20, so the check closes the loop.',
  '7|Multiplying fractions':
      'Cancelling shared factors before multiplying keeps the numbers small and the simplifying easy. A factor on any top can cancel with the same factor on any bottom, because multiplication can be reordered freely. The answer arrives already close to lowest terms. In 2/3 times 3/4, cancelling the two 3s first leaves 2/4, which is 1/2 without any large multiplication at all.',
  '7|Dividing fractions':
      'Flipping works because dividing by a fraction asks how many of those pieces fit, and the reciprocal converts the question into multiplication. A common bottom method also works: rewrite both fractions with the same bottom and divide the tops. Both routes always agree, which is a good self check. For 3/4 divided by 1/2, the common bottom route gives 3/4 divided by 2/4, and dividing the tops gives 3/2, matching the flip method.',
  '7|Multiplying and dividing decimals':
      'Estimation guards every decimal calculation: round the numbers to whole values first and get a rough answer. If the exact answer lands far from the estimate, the decimal point is probably in the wrong place. This habit catches the most common decimal error before it sticks. For 1.2 times 3, the estimate is about 3 or 4, so the exact answer 3.6 passes while 36 would fail the check instantly.',
  '7|Percent increase and decrease':
      'A single multiplier does the whole job: an increase of 20 percent is multiplying by 1.20, and a decrease of 20 percent is multiplying by 0.80. This is faster than two steps and it chains cleanly when changes stack. It also reveals why a 20 percent rise followed by a 20 percent fall does not return to the start.',
  '7|Common equivalents':
      'The equivalents form a family tree: halves split into quarters, quarters into eighths, and fifths pair with tenths because 5 times 2 makes 10. Knowing one value in a family gives the rest by doubling or halving. Anchor on 1/2, 1/4, and 1/5 and rebuild everything else. That is why 2/5 rebuilds from 1/5: double 0.2 gives 0.4, which is 40 percent, with no long division needed.',
  '7|Order of operations':
      'The order is a reading convention, like punctuation in a sentence, agreed so that everyone reads an expression the same way. Multiplication before addition feels natural once you see that 3 + 4 × 2 means 3 plus two groups of 4. Brackets exist to override the default reading whenever a different grouping is intended.',
  '7|Equations with x on both sides':
      'Graphing both sides as two lines shows the solution as the point where the lines cross. That picture explains why some equations have exactly one solution, and it previews what happens when lines are parallel and never meet. The algebra and the picture always tell the same story. For 5x + 2 = 3x + 10, the crossing point sits at x = 4, where both sides give 22, exactly as the algebra found.',
  '7|Proportional relationships':
      'Every proportional relationship has a unit rate hiding inside it, and the graph of the relationship is a straight line through the origin. If a graph misses the origin, the relationship is not proportional, no matter how straight it looks. The equation y equals k times x names that unit rate k directly.',
  '7|Evaluating expressions':
      'An expression is a recipe and a value is one serving of it: swap the value in and follow the steps in order. Writing the substitution on its own line, with the value in brackets, prevents most errors. Negative values especially deserve brackets, because signs are easy to drop. Evaluating 3x + 4 at x = 5 shows the habit clearly: write 3 times 5 plus 4 on its own line and the answer 19 follows safely.',
  '7|Combining like terms':
      'Like terms combine because of the distributive law in disguise: 3x + 5x is really (3 + 5) copies of x. Terms with different letters are different kinds of objects, like apples and oranges, so they can be listed together but never merged. Counting copies is the whole idea. So 4x + 2y + 3x collects into 7x + 2y, with the y term carried along unchanged because it has no partner.',
  '7|Inequalities':
      'An inequality solution is a whole region of the number line, not a single point, and it is drawn as a ray with an open or closed circle at the boundary. Testing one easy number inside the region, like 0 or 10, is a quick way to confirm you shaded the right side. The flip on multiplying by a negative keeps the region pointing the correct way.',
  '7|Patterns with integers':
      'Any pattern that adds the same amount each time can be jumped with one formula: start plus steps times the change. Counting steps from the first term is the part most people get wrong, because the first term needs zero steps. Drawing the first few terms in a table makes the step count visible.',
  '7|Reading a circle graph':
      'A circle graph slice can also be read as an angle: each percent is worth 3.6 degrees, since the full circle is 360 degrees. That makes circle graphs easy to draw with a protractor and easy to check. If the percents do not add to 100, the graph itself is wrong before any calculation starts.',
  '7|Independent events':
      'Tree diagrams show why the chances multiply: each branch of the first event splits into all branches of the second, so the total paths are the product of the two counts. The fraction of paths that win is exactly the multiplied probability. Trees also handle three or more events without new ideas.',
  '7|Mean, median, and mode changes':
      'The mean uses every value, so one extreme score can drag it far, while the median only cares about position and barely moves. That is why reports often prefer the median for things like house prices, where a few mansions would pull the mean upward. Choosing the right summary is a judgement call, not just a calculation.',
  '7|Dependent events':
      'The key habit is updating the counts after every draw before writing the next fraction. The total drops by one each time, and the winning count drops only when a winner was actually drawn. Keeping a tiny before and after table makes dependent events almost mechanical. Drawing from 3 red and 2 blue marbles, a red first changes the next red chance from 3/5 to 2/4, and the table shows both steps plainly.',
  '7|Area of a circle':
      'The area formula can be believed by slicing the circle into many thin wedges and laying them out as a near rectangle with height r and length half the circumference. That rectangle has area r times pi times r, which is pi r squared. More slices make the rectangle straighter and the argument tighter.',
  '7|Volume of a cylinder':
      'A cylinder is a stack of identical circles, so its volume is one circle area repeated through the height. The same stacking idea gives the volume of any prism: base area times height. If you know the base and the height, the shape of the base is the only thing that changes.',
  '7|Scale and dilations':
      'Scale factors below 1 shrink and above 1 enlarge, and the factor is always new length divided by old length. Areas grow by the factor squared, which is why a poster twice as wide has four times the paper. That squared effect surprises people and is worth remembering. A photo enlarged by factor 3, for example, turns a 4 by 6 print into 12 by 18, and its area grows ninefold, not threefold.',
  '7|Circumference of a circle':
      'Pi is not just a button on the calculator: it is the ratio of circumference to diameter for every circle ever drawn. Measuring string around cans of different sizes and dividing by the diameter lands near 3.14 every time. The constancy of that ratio is the real discovery. A wheel with diameter 0.5 metres, for instance, rolls about 1.57 metres in one full turn, because 3.14 times 0.5 is 1.57.',
  '7|Surface area of a cylinder':
      'Unrolling the curved side into a rectangle is the whole trick, and the rectangle width must be the circumference because it wraps exactly once around. Drawing the flat net of the can on paper makes every piece visible. Nets turn surface area into ordinary rectangle and circle areas. For a can with radius 3 and height 4, the net shows two circles of 28.26 and a rectangle of 75.36, totalling 131.88 square units.',
  '7|Volume and capacity':
      'Volume and capacity are the same measurement wearing different units: cubic centimetres count space, and millilitres count what fits in that space, one for one. Litres bridge the two worlds, with one litre equal to 1000 of both. Keeping the unit in every line of work prevents the classic factor of 1000 error.',
  '7|Transformations on a coordinate grid':
      'Every transformation is a rule applied to coordinates: translations add, reflections flip one sign, and rotations swap coordinates with sign changes. Writing the rule first, then applying it point by point, keeps big shapes manageable. The image always has the same size and shape for these three moves. The point (1, 2) under the rule add 3 to x and subtract 1 from y lands at (4, 1), and every other point of the shape follows it there.',
  '7|Exchange rates':
      'An exchange rate is a unit rate, so the same divide to find one method works here. One Canadian dollar buys a fixed amount of the other currency, and any amount scales from that single fact. Checking the size of the answer matters: if the other currency is worth more per unit, the converted number should shrink.',
  '7|Interest on savings and loans':
      'Simple interest grows in a straight line because it is always calculated on the original amount. Each year adds the same number of dollars, which makes it an arithmetic pattern in disguise. That steady growth is exactly why it is called simple. On 400 dollars at 5 percent, for example, simple interest adds the same 20 dollars each year, reaching 60 dollars after three years.',
  '7|Exchange rates, Canadian to US':
      'Since one Canadian dollar is worth less than one US dollar, converting Canadian to US must make the number smaller, and converting back must make it bigger. That direction check catches most exchange errors instantly. The rate 0.75 also means the return rate is its reciprocal, about 1.33 Canadian per US dollar.',
  '7|Budgets for savings goals':
      'A savings goal is a division problem, but a good budget also survives real life: rounding the weekly amount up a little builds a cushion for a missed week. Checking the plan against the calendar matters too, because months are not exactly four weeks. Small weekly amounts feel painless, which is why the method works.',
  '7|Comparing loan rates':
      'The honest comparison is total cost over the full life of the loan, because a lower rate stretched over more years can quietly cost more. Monthly payment size alone hides the total. Lining up the principal, the rate, and the time side by side makes the better offer obvious. Borrowing 2,000 dollars for two years at 5 percent simple interest costs 200 dollars, while 8 percent costs 320 dollars, a gap the monthly figures alone might hide.',
  '7|Multiplying 4 digit numbers':
      'Splitting by place value works because of the distributive law: each part of the big number is multiplied separately and the parts are added. The same split scales to any size of number, which is why the method never expires. Estimating first, by rounding the big number, checks that the parts were added in the right places.',
  // Grade 8
  '8|Multiplying and dividing integers':
      'Multiplication and division of integers share one sign rule because they undo each other. If a product is negative, then dividing it back must return a negative factor. Checking any division with its matching multiplication settles the sign every time. Negative 18 divided by 3, for instance, gives negative 6, and checking gives 3 times negative 6 equals negative 18, confirming both size and sign.',
  '8|Fraction operations review':
      'All four operations rest on two moves: matching bottoms for adding and subtracting, and flipping for dividing. Simplifying at the end is not decoration, because unsimplified answers hide whether two results are actually equal. A quick estimate with benchmarks catches most slips. The review set 1/2 + 1/4 = 3/4 and 2/3 times 3/5 = 2/5 shows both moves landing on simplified answers that estimates confirm.',
  '8|Percent and percent change':
      'Percent change always divides by the starting amount, never the ending one, because the change is being measured against where you began. A rise of 50 percent followed by a fall of 50 percent does not cancel out, since the second percent is taken from a bigger amount. Naming the start clearly prevents the classic mix up.',
  '8|Rates ratios and proportions':
      'Cross multiplication works because equal ratios stay equal when both are written over a common bottom, and the products are that common form in disguise. Unit rates are the comparison tool: once two rates share the unit, the better or faster one is visible at a glance. Proportions are just the claim that two unit rates match.',
  '8|Exponents and square roots':
      'Powers grow shockingly fast: each extra factor of 2 doubles the result, which is why paper folded fifty times would reach past the Moon in thickness. Square roots grow the opposite way, slowing down as numbers grow. Holding both pictures at once makes exponent questions feel predictable. Estimating the square root of 90 works the same way: it sits between 9 and 10, closer to 9, and 9.5 squared gives 90.25, very near the target.',
  '8|Scientific notation':
      'Scientific notation is a compression system: the coefficient carries the digits that matter and the exponent carries the size. Multiplying numbers in this form means multiplying coefficients and adding exponents, which is why scientists love it for enormous and tiny quantities alike. The coefficient must stay between 1 and 10, or the form is not finished.',
  '8|Solving multi step equations':
      'Solving is undoing in reverse order, like unwrapping a parcel: the last operation applied is the first one removed. Keeping the equation balanced is the golden rule, and every step should be written on both sides. Substituting the answer back into the original equation is a complete proof that it works.',
  '8|Solving simple inequalities':
      'The boundary value splits the number line into a side that works and a side that does not. Testing one convenient number from your chosen side confirms the direction before you commit. Strict signs exclude the boundary itself, while the other signs include it, and that single detail changes many contest answers.',
  '8|Slope from two points':
      'Slope is a rate in disguise: it tells how much y changes when x grows by exactly 1. The order of subtraction must match between top and bottom, or the sign flips wrongly. A slope can be read between any two points on the line and always gives the same value.',
  '8|Equation from a table':
      'A linear table is an equation wearing a disguise of numbers: the steady jump between rows is the multiplier, and stepping back to x equals 0 reveals the starting value. If the jumps are not steady, no single line fits the table. Checking your equation against a middle row is a fast way to confirm both parts.',
  '8|Coding and patterns':
      'Loops and patterns are the same idea in two languages: a loop count times a repeated change gives the total change. Code that multiplies inside the loop grows by powers instead, which programmers use for doubling timers and backoff delays. Writing the first few outputs in a table exposes which kind of growth a loop produces.',
  '8|Mean median and mode':
      'Each summary answers a different question: the mean shares the total fairly, the median finds the middle performer, and the mode finds the most common result. Outliers drag the mean but leave the median almost untouched. Reporting two summaries together gives a far truer picture than either alone. In the set 3, 5, 5, 7, and 10, the mean is 6 while the median and mode are both 5, a small example where the three summaries visibly part company.',
  '8|Probability of independent and dependent events':
      'The dividing line is whether the first event changes the counts for the second. Replacement restores the counts and makes events independent, while keeping the item changes both the total and often the winning count. Updating the fraction after each draw is the whole technique for dependent events. With 2 red and 3 blue marbles, drawing red then red gives 2/5 times 2/5 with replacement, but only 2/5 times 1/4 without it, and that gap is the whole distinction.',
  '8|Reading scatter plots':
      'A scatter plot is read point by point first and as a cloud second: each point is one pair of measurements, and the cloud shape hints at the relationship. Points climbing to the right suggest the two quantities grow together. A single far away point, called an outlier, deserves a second look because it often signals a recording error.',
  '8|Circle graphs':
      'Every circle graph slice lives three lives at once: a percent, a count, and an angle, and fluency means translating freely among the three. The angle is the percent of 360 degrees, and the count is the percent of the total surveyed. If the three views disagree, one of the translations went wrong.',
  '8|Pythagorean theorem':
      'The theorem can be checked before it is used: the hypotenuse must be the longest side, but shorter than the two legs added together. Those two bounds catch most arithmetic slips. Rearranging to find a leg is the same theorem read backwards, subtracting squares instead of adding them. Legs of 6 and 8, for example, give a hypotenuse of 10, which passes both bounds: it beats 8 yet stays below the 14 that the legs add to.',
  '8|Area of circles':
      'Given the diameter, halving it before squaring is the step that protects the whole calculation, since using the diameter in the formula quadruples the answer wrongly. Estimating with pi near 3 gives a quick reasonableness check. Area answers carry squared units, a small detail that signals whether the work stayed on track.',
  '8|Surface area and volume of cylinders and prisms':
      'Volume counts how much fits inside and grows with the cube of the scale, while surface area counts wrapping and grows with the square. Keeping the two questions separate, filling versus wrapping, prevents the most common mix up. Both start from the base: its area drives volume, and its perimeter drives the side faces.',
  '8|Transformations and congruence':
      'Translations, reflections, and rotations are called rigid motions because distances and angles survive them perfectly. Congruence is exactly the claim that one shape can be moved onto another by rigid motions alone. A dilation breaks the spell by scaling distances, which is why its image is similar but not congruent.',
  '8|Angle theorems with parallel lines':
      'Most parallel line facts grow from one seed: corresponding angles are equal. Alternate interior angles are corresponding angles moved by a vertical angle, and co interior angles are corresponding angles plus a straight line. Learning the one seed and the two moves rebuilds the whole family on demand. If one corresponding angle measures 70 degrees, its alternate interior partner also measures 70, while the co interior partner beside it measures 110, since 70 plus 110 makes 180.',
  '8|Simple interest':
      'Simple interest is an arithmetic pattern: the balance grows by the same amount each year, so the balance after t years is the principal plus t copies of one year of interest. That is why the formula multiplies rate by time directly. Banks rarely offer it on savings anymore, but it remains the cleanest model of steady growth.',
  '8|Unit pricing and tax':
      'Unit pricing only compares fairly when the units match, so converting grams to kilograms or items to dozens first is part of the skill. Tax works the same way as any percent: the total with HST is the price times 1.13 in Ontario, a single multiplication. Combining both ideas lets you compare the true till price of different pack sizes.',
  // Grade 9
  '9|Exponent laws':
      'Every exponent law is bookkeeping for repeated multiplication: adding exponents counts total factors when powers multiply, and multiplying exponents counts factors of factors. A zero exponent gives 1 because dividing a power by itself must leave the base zero times. Negative exponents extend the pattern downward, turning into reciprocals. So 2 cubed times 2 squared counts five factors of 2 in total, giving 2 to the fifth power, which is 32.',
  '9|Rational numbers':
      'Rational numbers are closed under all four operations: adding, subtracting, multiplying, or dividing two of them always lands on another rational number. Converting everything to fractions gives one uniform method when decimals get messy, especially with repeats. Sign rules from integers carry over unchanged, because fractions are just divisions waiting to happen.',
  '9|Percent and proportional reasoning':
      'Percent problems and proportion problems are the same shape: part over whole equals percent over 100. Setting up that one proportion handles discounts, taxes, scales, and survey results with no new machinery. Cross multiplying then solves for whichever of the four values is missing. A jacket marked from 80 dollars to 60 dollars, for example, fell by 20 over 80, which is 25 percent, and the proportion setup finds it in one line.',
  '9|Solving linear equations':
      'Checking by substitution is not extra work; it is the definition of a solution, since a solution is exactly a value that makes the equation true. Equations with brackets reward expanding first, and equations with fractions reward multiplying every term by the common bottom to clear them. Each form has a tidiest first move.',
  '9|Solving linear inequalities':
      'An inequality has infinitely many solutions, so answers describe a region and the boundary behaviour matters as much as the number. Multiplying or dividing by a negative flips the sign because the order of numbers reverses when they are reflected through zero. Graphing the solution ray is the fastest way to see whether the direction makes sense.',
  '9|Rearranging formulas':
      'Rearranging is solving with letters instead of numbers: the same inverse operations, in the same reverse order, isolate the target variable. The payoff is reuse, since a rearranged formula answers every version of the question at once. Scientists rearrange first and substitute last so that units and errors stay visible.',
  '9|Linear relations slope and intercepts':
      'Slope and intercept each own one job: the intercept says where the relation starts, and the slope says how it grows from there. Two points determine both, because the slope comes from their differences and the intercept follows by substitution. A relation with zero slope is a constant, and its graph is perfectly flat.',
  '9|Parallel and perpendicular slopes':
      'Perpendicular slopes multiply to negative 1, and that single test replaces a page of geometry. The negative reciprocal pattern comes from rotating a line by a quarter turn, which swaps the rise and run and flips one sign. Horizontal and vertical lines are the special pair: one has slope 0 and the other has no defined slope.',
  '9|Systems of two equations':
      'A system asks where two lines cross, and elimination is just arithmetic for finding that crossing without drawing it. Scaling an equation by a constant never changes its line, which is why scaling to cancel is legal. If the unknowns cancel completely, the lines are parallel or identical, and the system has no single answer.',
  '9|Expanding and factoring expressions':
      'Expanding and factoring are inverse processes, so each one checks the other: factor an expression, then expand your answer to see whether you return to the start. The greatest common factor is found term by term, including the variable parts with their lowest powers. Area models make both directions visible as rectangles.',
  '9|Sampling and bias':
      'Bias is a design flaw, not a size flaw: a huge biased sample is still wrong, because it measures the wrong crowd very precisely. Random selection is the gold standard because it gives every member a known, equal chance. Stratified sampling goes one step further by guaranteeing each subgroup a fair share of the sample.',
  '9|Single variable data measures':
      'Adding a new value moves the mean toward it by an amount that depends on the count: with many values, one newcomer barely shifts the mean, and with few values it shifts a lot. The median resists newcomers unless they land near the middle. Watching both measures move teaches what each one is really summarizing.',
  '9|Scatter plots and correlation':
      'Correlation describes how tightly points hug a trend, not just whether they climb or fall. A line of best fit balances points above and below it, and predictions from it are estimates, not promises. Correlation also never proves that one quantity causes the other, a caution that matters in every science headline.',
  '9|Pythagorean theorem and 3D problems':
      'The 3D diagonal formula is Pythagoras applied twice: first across the base to get one diagonal, then up the side using that diagonal as a leg. Squaring all three edges and adding skips the middle step because the algebra collapses to the same total. The longest inside line is always the space diagonal, never a face diagonal.',
  '9|Volume and surface area':
      'Cones and pyramids hold exactly one third of their matching prism or cylinder, a fact that can be shown by pouring sand or water three times to fill the partner solid. Spheres sit between: their volume is four thirds pi r cubed, which is four cones of the same radius and height. Keeping a small table of the five formulas beside you until they are memorized is a legitimate strategy.',
  '9|Angle properties':
      'The exterior angle theorem is a shortcut worth memorizing: an exterior angle equals the two far interior angles added, skipping the third angle entirely. Polygon interior sums grow by 180 degrees with each added side, because each new side adds one more triangle to the fan inside. Exterior angles stay at 360 for every polygon, which makes them the easier total to use.',
  '9|Properties of triangles and quadrilaterals':
      'Shape families form a hierarchy: every square is a rectangle and a rhombus, and every rhombus is a parallelogram, because the definitions nest inside each other. Classifying by properties instead of looks protects against rotated or stretched examples that fool the eye. The interior angle totals, 180 for triangles and 360 for quadrilaterals, anchor the whole family tree.',
  '9|Simple and compound interest':
      'Compound interest is an exponential pattern: each year multiplies the balance by the same factor, so the balance follows the principal times that factor to the power of the years. Simple interest only adds, which is why compounding pulls ahead more every year. Even a small rate gap becomes a large money gap over long times.',
  '9|Percent change and budgeting':
      'Appreciation and depreciation are percent change wearing work clothes, and repeated changes multiply rather than add: two years of 10 percent depreciation is multiplying by 0.9 twice, not subtracting 20 percent once. A budget written in percents scales automatically when income changes, which is why percent based budgets survive raises and lean months alike.',
  '9|EQAO style mixed review':
      'Mixed review works because switching topics forces you to choose a method, not just repeat one, and choosing the method is the real exam skill. A steady routine helps: name the topic, write the governing fact, compute, then sanity check the size of the answer. Questions are short by design, so a stuck question should be flagged and revisited rather than fought.',
  '9|Exam readiness: linear relations':
      'Exam questions on linear relations recycle four moves: find the slope, find the intercept, build the equation, and use the equation. Mastering the order means any starting format, graph, table, points, or words, funnels into the same routine. Checking the equation against a known point takes seconds and catches most errors.',
  '9|Exam readiness: number sense':
      'Number sense questions reward estimation first: a rough answer tells you the size and sign to expect, so a wild result gets caught immediately. Exponent laws, rational operations, and percents share one habit of writing the governing rule before touching numbers. Clean layout is a scoring asset, because each correct step can earn credit even if the final line slips.',
};
