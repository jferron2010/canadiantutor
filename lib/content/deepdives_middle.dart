// Deep dive texts for grades 4 to 6, keyed by grade number and
// topic. Each one gives a second method or a deeper insight in
// plain words. All user facing text avoids dashes.

const Map<String, String> middleDeepDives = {
  // Grade 4
  '4|Place value to 10,000':
      'A faster way to compare big numbers is to count the digits first, because a number with more digits is always bigger. When the digit counts match, the leftmost place where they differ decides everything, and the places after it do not matter at all. For example, 4,321 beats 987 every time, because four digits always outrank three digits, even though 987 ends with big looking digits.',
  '4|Rounding whole numbers':
      'Rounding is really about choosing the closest landmark number on a number line. A number ending in exactly 5 sits halfway between two landmarks, and the convention is to round it up so everyone gets the same answer. For example, 750 sits exactly halfway between 700 and 800 on the number line, so by the shared rule it rounds up to 800. A number like 730 sits closer to 700, so it rounds down to 700 instead.',
  '4|Adding numbers to 10,000':
      'You can also add by rounding first and adjusting later: add 2,456 and 1,300 to get 3,756, then add the extra 28 to reach 3,784. Estimating first with round numbers gives you a target, so a wild answer stands out right away. If your exact answer lands far away from your round number estimate, stop and check the columns again before you move on to the next question.',
  '4|Subtracting numbers to 10,000':
      'Counting up is a second way to subtract: to find 5,238 minus 2,479, count from 2,479 up to 5,238 in easy jumps. Shops once made change this way, adding coins until they reached the bill you paid with. Work the example in jumps: from 2,479 up to 2,500 is 21, from 2,500 up to 5,000 is 2,500, and from 5,000 up to 5,238 is 238. The jumps add to 2,759, which matches the borrowing answer exactly.',
  '4|Multiplication facts':
      'Facts you find hard can be built from facts you know: 7 times 8 is 7 times 4 doubled, and 6 times 7 is 5 times 7 plus one more 7. Doubling and adding one group are the two most useful building tricks. One more building trick uses the fact above: 9 times 6 is 10 times 6 minus one group of 6, which is 60 minus 6, giving 54.',
  '4|Multiplying by a 1 digit number':
      'The splitting method works because multiplication spreads over addition, which is the same reason area models work: a rectangle 234 wide and 3 tall covers the same space as three smaller rectangles side by side. Drawing the boxes makes the partial products impossible to lose. In the area picture the three boxes hold 600, 90, and 12 squares, and adding the boxes gives the same 702 as the number method, so the two methods check each other.',
  '4|Dividing by a 1 digit number':
      'You can check any division with multiplication: multiply your answer by the divisor and you should land back on the number you started with. Sharing and grouping are two views of the same division, so a question about groups of 6 can be solved by sharing into 6 groups instead.',
  '4|Equivalent fractions':
      'Equivalent fractions are like renaming a measurement: half a metre and 50 centimetres are the same length with different numbers. On a number line every equivalent fraction lands on exactly the same point. Try it with a ruler: 1/4 of a metre is 25 centimetres and 2/8 of a metre is also 25 centimetres, so the two fractions must name the same length.',
  '4|Comparing fractions':
      'A benchmark strategy is faster than common bottoms for many pairs: compare each fraction to one half first. If one is below half and the other is above half, you are done without any multiplying. For example, 2/5 sits below one half and 3/5 sits above one half, so 3/5 is bigger straight away, with no common bottoms and no multiplying needed at all.',
  '4|Fractions with like denominators':
      'The bottom of a fraction names the size of the pieces, and the top counts them, which is why only the tops add. It works exactly like units: 3 apples plus 2 apples is 5 apples, and 3 eighths plus 2 eighths is 5 eighths. That is also why a mistake like writing 3/8 plus 2/8 as 5/16 feels wrong once you picture the pieces: the pieces never changed size, so their name cannot change either.',
  '4|Decimals to hundredths':
      'Money is a perfect model for hundredths, because dollars and cents behave exactly like ones and hundredths. If a decimal question feels abstract, rewrite it as dollars and cents and the columns line themselves up. For example, 47 cents plus 53 cents makes exactly one dollar, and written as decimals that is 0.47 plus 0.53 equals 1.00, with the hundredths lining up perfectly.',
  '4|Growing and shrinking patterns':
      'A pattern rule can be checked by running it backwards: if the rule is add 4, then subtracting 4 from any term should give the term before it. Patterns that multiply grow much faster than patterns that add, even when they start at the same number. Compare two patterns that both start at 3: adding 3 gives 3, 6, 9, 12, while multiplying by 2 gives 3, 6, 12, 24, and by the fourth term the multiplying pattern is already twice as big.',
  '4|One step equations':
      'You can always check an equation answer by putting it back in place of the letter and seeing whether both sides match. Thinking of the equation as a balance that must stay level explains why the same operation must happen on both sides. Picture removing the same weight from both pans of a balance: the pans stay level, and the letter is left standing alone so its value can be read off.',
  '4|Reading graphs and tables':
      'The scale of a graph can trick your eyes: a bar that looks twice as tall might not be worth twice as much if the scale skips numbers. Always read the actual values before comparing bar sizes. For example, if each line on the scale stands for 10 and a bar reaches the third line, the bar is worth 30, even if a neighbouring bar looks only a little shorter.',
  '4|Finding the mean':
      'The mean is the balance point of the numbers: the amounts above it and below it cancel out. If you move one value up by 4, the mean moves up by 4 divided by how many values there are. Test it with 2, 4, and 9, whose mean is 5. The 9 sits 4 above the mean, while 2 sits 3 below and 4 sits 1 below, and 3 plus 1 makes the same 4, so the two sides balance.',
  '4|Probability':
      'Probability lives between 0 and 1, so an answer bigger than 1 is a sure sign of a mix up. Writing every fraction in lowest terms makes two chances easy to compare at a glance. For example, a chance written as 3/6 and a chance written as 1/2 are the same chance, and simplifying 3/6 to 1/2 is what makes that sameness easy to see.',
  '4|Angles':
      'A clever way to estimate an angle is to compare it with a right angle and with half a right angle, which is 45 degrees. Most angles you meet in grade 4 can be sorted just by asking whether they are smaller or bigger than those two landmarks. An angle of 30 degrees is smaller than the 45 degree landmark, so it is clearly acute, while an angle of 100 degrees is bigger than a right angle, so it is obtuse.',
  '4|Symmetry and transformations':
      'A shape can have more than one line of symmetry: a square has four, and a circle has more than you could ever count. Slides, flips, and turns are called rigid moves because the shape itself never stretches or bends. An equilateral triangle has three lines of symmetry, one through each corner, while a rectangle has two, which shows that counting fold lines is a quick way to compare how balanced two shapes are.',
  '4|Area perimeter and volume':
      'Area and perimeter answer different questions: perimeter measures the fence and area measures the field inside it. Two rectangles can share the same perimeter but cover very different areas, which is why both measures matter. Here is a concrete case: a rectangle 6 by 4 has perimeter 20 and area 24, while a rectangle 8 by 2 also has perimeter 20 but covers only 16 squares of area.',
  '4|Metric conversions':
      'Metric conversions are just place value in disguise: changing metres to centimetres shifts every digit two places, the same shift as multiplying by 100. That is why the metric system needs no new facts beyond the powers of ten. For example, 250 centimetres becomes 2.5 metres when you divide by 100, and every digit shifts two places, exactly as the place value idea promises.',
  '4|Money and making change':
      'Counting up from the cost to the amount paid is a reliable way to make change without borrowing across zeros. Percent shortcuts come from fractions: half, quarter, and tenth cover 50, 25, and 10 percent. Try counting up with real money: a cost of 7 dollars and 25 cents paid with 10 dollars needs 75 cents to reach 8 dollars and 2 more dollars to reach 10, so the change is 2 dollars and 75 cents.',
  '4|Unit rates and budgets':
      'A unit rate turns any pack into a fair comparison, because prices per one item can be compared directly no matter how the packs are sized. A budget works the same way in reverse: every dollar already spent is a dollar the plan cannot spend again. For example, a pack of 6 items for 12 dollars has a unit rate of 2 dollars per item, so it beats a pack priced at 2 dollars and 50 cents per item at any pack size.',
  // Grade 5
  '5|Adding 4 digit numbers':
      'Adding in a different order is a good self check: add the thousands first for a rough total, then the rest for the exact one. If the two passes disagree, the error is usually a missed carry. Try the two pass check on 3,456 plus 1,328: the thousands give 4,000 and the rest gives 456 plus 328, which is 784, for a total of 4,784, matching the column answer.',
  '5|Subtracting 4 digit numbers':
      'Adding your answer back to the smaller number should return the bigger number, which makes a perfect check. Subtracting a round number and then adjusting, like subtracting 2,800 and adding back 19, avoids most borrowing. See the shortcut at work: to find 5,432 minus 2,781, subtract 2,800 to get 2,632, then add back the extra 19 you took away, giving 2,651, and adding 2,651 to 2,781 returns 5,432.',
  '5|Multiplication facts':
      'The facts form a family: if you know 6 times 7 is 42, then 7 times 6, 42 divided by 6, and 42 divided by 7 all come free. Learning facts in families cuts the memorising to a fraction of the full table. Use the family idea as a self test: once 42 divided by 6 gives 7, you can trust 6 times 7 and 7 times 6 as well, because all four facts describe the same three numbers.',
  '5|Division facts':
      'Every division fact is a multiplication fact read backwards, so a shaky division can always be rescued by asking what times the divisor gives the dividend. Remainders appear when the dividend is not on the multiplication table at all. For example, 63 divided by 7 equals 9 because 9 times 7 equals 63, while 65 divided by 7 leaves a remainder of 2, because 65 sits between the table facts 63 and 70.',
  '5|Fractions with like denominators':
      'When a sum of like fractions passes one whole, trade the improper fraction for a mixed number at the end, like turning 9/8 into 1 and 1/8. The bottom never changes because the piece size never changes. Picture a pizza cut into 8 equal slices: eating 9 slices worth of pizza only makes sense as one whole pizza plus 1 extra slice, which is exactly what the mixed number says.',
  '5|Adding decimals':
      'Estimating with whole numbers first tells you where the decimal point belongs: 4.25 plus 1.6 must land near 6, so an answer of 58.5 or 0.585 is clearly misplaced. The point in the answer is a place value decision, not a decoration. The estimate trick catches the classic slip: a student who lines up the last digits instead of the points gets an answer far from 6, and the estimate exposes the mistake before any checking of columns begins.',
  '5|Percentages':
      'Ten percent is the master key of mental percent work: halve it for 5 percent, double it for 20 percent, and triple it for 30 percent. Almost every friendly percent is built from 10, 25, and 50 percent blocks. Watch the blocks build a price cut: 20 percent of 50 dollars is double the 10 percent block of 5 dollars, so the saving is 10 dollars and the new price is 40 dollars.',
  '5|Comparing whole numbers':
      'Reading numbers in groups of three digits, thousands then ones, keeps big comparisons calm and quick. The first group where two numbers differ settles the comparison, no matter how long the numbers are. For example, 125,400 and 125,350 share the same thousands group of 125, so the ones groups decide it: 400 beats 350, and the first number is bigger.',
  '5|Multiplying 2 digit numbers':
      'An area picture explains the splitting: a 23 by 4 garden is one 20 by 4 strip plus one 3 by 4 strip. The same picture grows into the full grid method for two digit times two digit in later grades. The garden picture also gives the answer away: the two strips cover 80 and 12 squares, and 80 plus 12 equals 92, so the whole garden covers 92 squares.',
  '5|Dividing 3 digit numbers':
      'Chunking is long division with the training wheels off: you choose the chunks, so friendly chunks like ten times the divisor make the arithmetic easy. Whatever chunk sizes you pick, the quotient pieces always add to the same answer. For example, divide 168 by 7 with chunks of 20 times 7 and 4 times 7. The chunks remove 140 and then 28, and the quotient pieces 20 and 4 add to 24.',
  '5|Multiplying and dividing by unit fractions':
      'Multiplying by a unit fraction and dividing by it are opposites: one shrinks a number into parts, the other counts how many parts fit. Drawing the number line shows both moves at once. Numbers make the contrast plain: multiplying 12 by 1/3 shrinks it to 4, while dividing 2 by 1/3 grows it to 6, because six thirds fit inside 2 wholes.',
  '5|Equivalent fractions':
      'Multiplying the top and bottom by the same number is really multiplying by one, written as 3/3 or 4/4, which is why the value cannot change. Simplifying is the same trip in reverse, dividing by a disguised one. See the disguised one at work: multiplying 2/5 by 3/3 gives 6/15, and the amount is unchanged because 3/3 is just another name for one whole.',
  '5|Comparing fractions':
      'Cross multiplying is a shortcut for common bottoms: compare 3/4 and 2/3 by checking 3 times 3 against 2 times 4. The bigger product belongs to the bigger fraction. Work it through slowly: multiply the top of the first fraction by the bottom of the second, giving 3 times 3 equals 9, and multiply the top of the second by the bottom of the first, giving 2 times 4 equals 8. Since 9 is bigger than 8, the first fraction, 3/4, is the bigger one, and the method wins when common bottoms would need big numbers.',
  '5|Fractions of a set':
      'The bottom of the fraction chooses the group size before the top chooses how many groups to take, so order matters in the method even though the arithmetic is just divide then multiply. Fractions of a set are the same skill as fractions of a number line, only the whole is a collection.',
  '5|Comparing and ordering decimals':
      'Padding decimals with zeros to the same length turns a tricky comparison into a whole number comparison: 0.5 and 0.47 become 50 hundredths and 47 hundredths. The zeros change the writing, never the value. Put it to work on a short list: 0.47, 0.5, and 0.52 pad out to 47, 50, and 52 hundredths, so the order from smallest to biggest is clear at a glance.',
  '5|Rounding decimals':
      'Rounding a decimal is the same game as rounding a whole number, only the landmarks are tenths and hundredths. A number exactly halfway, like 2.5, rounds up by agreement so that answers match everywhere. For example, 2.47 rounds to 2.5 to the nearest tenth, because the hundredths digit is 7, while 2.43 rounds to 2.4, because its hundredths digit is only 3.',
  '5|Subtracting decimals':
      'Counting up works for decimals too: from 0.75 up to 2.50 is 0.25 to reach 1, then 1.50 more, totalling 1.75. This method shines when the top number has zeros that would force messy borrowing. This is exactly where counting up beats borrowing: the top number 2.50 is full of zeros that make borrowing a chain of trades, while the counting up jumps stay simple from start to finish.',
  '5|Tenths and hundredths':
      'Tenths and hundredths connect straight to money and metres: 0.1 of a dollar is a dime at 10 cents, and 0.01 is a penny. Ten hundredths always trade for exactly one tenth, just like ten pennies trade for a dime. Money shows the trade clearly: 0.3 of a dollar is 3 dimes, and 3 dimes are worth 30 pennies, so 3 tenths and 30 hundredths really are the same amount of money.',
  '5|Equivalent ratios and rates':
      'A ratio table is a patient way to scale: list pairs step by step until you reach the amount you need. Equivalent ratios all land on the same straight line when graphed, which is a neat way to spot a wrong one. A ratio table for 2 cups of flour to 3 cups of water grows as 4 to 6 and then 6 to 9, and each pair keeps the same taste because the comparison never changes.',
  '5|Number patterns':
      'Describing a pattern with words for the jump is only half the job: a complete description also names the starting term. Two patterns can share the same jump and still never meet because they started in different places. For example, a pattern starting at 2 and jumping by 5 runs 2, 7, 12, 17, while one starting at 4 with the same jump runs 4, 9, 14, 19, and the two lists never share a term.',
  '5|One step equations':
      'Bar models make equations visible: draw the total as one bar, mark the known part, and the missing part is whatever length is left. The drawing and the algebra always agree, so use whichever one you trust more to check the other. For example, a bar showing a total of 12 with a known part of 5 leaves a missing part of 7, and the equation x plus 5 equals 12 gives the very same 7.',
  '5|Evaluating expressions':
      'The order of operations exists so that everyone reads an expression the same way, like punctuation in a sentence. Brackets are the strongest signal, then multiplying and dividing, then adding and subtracting, always left to right inside a level. Punctuation changes answers here too: brackets turn 2 plus 3 times 4 into 5 times 4, which is 20, while without brackets the same symbols give 2 plus 12, which is 14.',
  '5|Inequalities':
      'An inequality usually has many solutions, not one: x plus 4 less than 10 is true for 0, 1, 2, 3, 4, and 5. That is why inequality answers are often described as a range or shown shaded on a number line. Testing values proves the range: putting 5 into x plus 4 gives 9, which is less than 10 and works, while putting 6 in gives 10, which is not less than 10 and fails.',
  '5|Reading a bar graph':
      'Choosing the scale is a design decision: a scale that jumps by 2s makes small differences visible, while a scale that jumps by 10s keeps a graph compact. Two graphs of the same data can look very different and both be honest. Picture data of 20 cats and 10 dogs: a scale jumping by 10 shows bars of 2 units and 1 unit, while a scale jumping by 2 stretches them to 10 units and 5 units, and both graphs report the same counts.',
  '5|Probability':
      'Equally likely outcomes are what make the fraction method work: every section of a fair spinner must be the same size. If outcomes are not equally likely, counting them is not enough and you need real data from trials instead. A fair spinner with 4 equal sections gives each colour a chance of 1/4, but if one colour fills half the spinner its chance is 1/2, no matter how many colour names are listed.',
  '5|Mean, median, and mode':
      'Each average answers a different question: the mean shares fairly, the median finds the middle, and the mode finds the most common. One wild value can drag the mean far away while the median barely moves, which is why weather and sports reports often prefer the median. One wild value shows the split: for 2, 3, 3, 4, and 100, the mean is 112 divided by 5, which is 22.4, while the median stays at 3, close to most of the data.',
  '5|Angles in a triangle':
      'You can prove the 180 degree rule to yourself by tearing the corners off a paper triangle and lining them up: they always form a straight line. That picture also explains why a triangle can never have two right angles. That straight line picture also settles a common question: two right angles would already add to 180 degrees, leaving nothing for the third corner, so such a triangle could never close up.',
  '5|Metric conversions':
      'A conversion is a multiplication or division by a power of ten, so the digits never change, only their places move. Going to a smaller unit makes the number bigger, and going to a bigger unit makes the number smaller, every single time. For example, 3 metres becomes 300 centimetres and the number grows, while 300 centimetres becomes 3 metres and the number shrinks, with the actual length staying exactly the same both times.',
  '5|Area of a rectangle':
      'Area counts unit squares, and multiplication works because the squares form neat rows. A rectangle 9 by 6 holds 9 rows of 6 squares, which is why length times width is a counting shortcut rather than a rule to memorise. The rows also give a checking trick: divide the area by one side and you should get the other side, so 54 divided by 9 returns the width of 6 for the 9 by 6 rectangle.',
  '5|Perimeter':
      'Perimeter is measured in plain units while area is measured in square units, and mixing them up is the most common slip in this topic. For a rectangle, doubling the length plus width works because opposite sides always match. A rectangle 9 long and 6 wide makes the contrast concrete: its perimeter is 30 plain units of fence, while its area is 54 square units of ground inside the fence.',
  '5|Coordinate grid':
      'Coordinates are an address system: across first, then up, always in that order, like reading a map grid at the library. The point (0, 0), called the origin, is home base for every grid. The order rule shows itself with two points: (2, 5) sits low across and high up, while (5, 2) sits far across and low up, and the two points land in clearly different places.',
  '5|Slides, flips, and turns':
      'Tracing paper is the hands on way to test a transformation: trace the shape, then slide, flip, or turn the paper and see where it lands. Flips are the sneaky ones, because the shape comes out as a mirror image that no slide can copy. An arrow is the clearest test shape: slide it and it still points the same way, flip it and it points the opposite way, and no amount of sliding will ever turn the first arrow into the flipped one.',
  '5|Best value':
      'The bigger pack is not automatically the better buy: compare the price for the same amount before deciding. Unit pricing on store shelves does this division for you, but only when the units match. Store numbers show the trap: 500 grams for 5 dollars beats 250 grams for 3 dollars, because matching the amount means the smaller pack would cost 6 dollars for the same 500 grams.',
  '5|Budgets':
      'A budget is a plan written in numbers, and its most important line is what is left over. Saving works best when the saving is treated as a cost that gets paid first, not as whatever survives the spending. Paying the saving first looks like this: from 100 dollars, move 20 dollars into savings before any spending, and the remaining 80 dollars becomes the true spending limit for the rest of the plan.',
  '5|Cost with tax':
      'You can find a total with tax in one step by multiplying by 1.13, because the price plus 13 percent of itself is 113 percent of the price. The two step method and the one step method always agree. Check the shortcut on a 50 dollar price: multiplying 50 by 1.13 gives 56.50, and the two step route gives 50 plus 6.50 in tax, which is the same 56.50 total.',
  '5|Unit rates':
      'A unit rate always has a one in it: one litre, one hour, one item. Rates with a one are easy to scale, because getting the price for 7 items is just the unit rate times 7. Scaling shows the power of the one: a rate of 3 dollars for one item means 7 items cost 7 times 3, which is 21 dollars, with no new division needed.',
  // Grade 6
  '6|Adding integers':
      'Integers can be modelled with counters: a positive counter and a negative counter cancel as a zero pair. Adding then becomes removing zero pairs and reading what is left, which explains why adding a negative shrinks a positive total. Counters show it clearly: start with 5 positive counters, add 3 negative counters, form 3 zero pairs, and 2 positive counters are left, matching 5 plus negative 3 equals 2.',
  '6|Subtracting integers':
      'Every subtraction can be rewritten as an addition: a minus b is a plus the opposite of b. That single rewrite means you only ever need one set of rules, the addition rules, for all integer work. For instance, 4 subtract negative 6 becomes 4 plus 6, which is 10, while negative 2 subtract 5 becomes negative 2 plus negative 5, which is negative 7. One rewrite handles both cases.',
  '6|Dividing by a fraction':
      'Dividing by a fraction asks how many of those pieces fit, so the answer is usually bigger than the number you started with. Flipping and multiplying works because the reciprocal undoes the fraction, turning the question into groups of one. Try 4 ÷ 2/3: flip to 3/2 and multiply to get 12/2, which is 6, and the picture agrees, because six groups of two thirds make exactly 4 wholes.',
  '6|Multiplying decimals':
      'Estimating first protects the decimal point: 3.2 times 5 must be near 15, so 1.6 or 160 would both be obvious errors. The digits come from whole number multiplying, and the estimate decides where the point belongs. Try 1.5 × 0.2: the digits give 30, the estimate says the answer should be well under 1, and the two decimal places in total move the point to give 0.30.',
  '6|Fractions with unlike denominators':
      'The least common bottom is a convenience, not a requirement: any common bottom gives the right answer, and simplifying at the end fixes the rest. Choosing the smallest one just keeps the numbers friendly. For instance, 1/2 plus 1/4 using 8 as the common bottom gives 4/8 plus 2/8, which is 6/8, and simplifying returns the cleaner 3/4 that the bottom 4 gives directly.',
  '6|Whole numbers to 1,000,000':
      'Big numbers are read in periods of three digits: ones, thousands, then millions. Commas mark the periods, so 495,354 reads as 495 thousands and 354, a much friendlier way to say it. Reading 1,000,000 the same way shows why it earns its own period name: it is 1 million exactly, while 999,999 is just one less and still reads as 999 thousands and 999.',
  '6|Comparing integers, decimals, and fractions':
      'Converting everything to decimals is the universal comparison tool, because decimals line up by place value. On a number line the comparison becomes visual: further right always means bigger, for positives and negatives alike. Try negative 0.5 against negative 0.25: negative 0.25 sits further to the right on the line, so it is the bigger number, because with negatives the value closer to zero wins.',
  '6|Rounding decimals':
      'Rounded numbers are honest estimates as long as you remember they are estimates: a time rounded to 48.4 seconds could really be anywhere from 48.35 to just under 48.45. The place you round to tells everyone how precise the number claims to be. A race time of 48.36 seconds rounds to 48.4, while 48.34 rounds to 48.3, and that single tenth of a second can decide a placing.',
  '6|Divisibility rules':
      'The rules work because of how place value interacts with each divisor: the digit sum test for 3 works since 10 leaves a remainder of 1 when divided by 3. A number divisible by both 2 and 3 is always divisible by 6, because 6 is their product with no overlap.',
  '6|Prime factorization':
      'Every whole number bigger than 1 has exactly one prime factorization, no matter which splits you choose along the way. That uniqueness is called the fundamental theorem of arithmetic, and it is why factor trees always end with the same leaves. For 12, one factor tree splits 3 × 4 and another splits 2 × 6, yet both trees end with exactly the same leaves, 2 × 2 × 3.',
  '6|Mental math percents':
      'Benchmark percents chain together: from 10 percent you can build 5, 20, 30, and 90 percent, and from 25 percent you can build 50 and 75 percent. With those two anchors, almost any round percent is a short mental walk. For 75 percent of 40, take 25 percent, which is 10, and triple it to get 30, all without ever touching a calculator.',
  '6|Dividing decimals':
      'Moving the decimal point in both numbers by the same amount multiplies top and bottom by the same power of ten, which never changes a quotient. That is the same trick as equivalent fractions, wearing decimal clothes. Watch it work on 7.2 ÷ 0.4: shifting both points gives 72 ÷ 4, which is 18, and the check confirms it, because 18 × 0.4 = 7.2.',
  '6|Multiplying fractions by a whole number':
      'Multiplying a fraction by a whole number is repeated addition in disguise: 4 times 3/4 is four groups of three quarters. Writing the answer as a mixed number at the end makes its size easy to picture. Four groups of 3/4 add up to 12/4, which is exactly 3, the same as four three quarter pizzas combining to make three whole pizzas.',
  '6|Fraction of a whole number':
      'Dividing first keeps the numbers small: for 5/8 of 48, dividing 48 by 8 gives 6, and 5 groups of 6 is 30. Multiplying first would give 240/8, the same answer by a much heavier road. The same order rescues bigger cases too: for 3/4 of 28, divide first to get 7, then take 3 groups of 7 to reach 21.',
  '6|Multiplying by tenths':
      'Multiplying by 0.1, 0.2, and 0.3 are cousins: find one tenth, then take two or three of them. A tenth is the most useful decimal multiplier because it is just a place value shift. So 0.3 × 50 means three tenths of 50: one tenth is 5, and three of them make 15, a complete answer built from one easy place value shift.',
  '6|Dividing by decimal tenths':
      'Dividing by a tenth asks how many tenths fit, so answers grow: there are ten tenths in every whole. Scaling both numbers by 10 turns the question into an ordinary whole number division with the same answer. In 2 ÷ 0.2, scaling both numbers by 10 gives 20 ÷ 2, which is 10, and the picture agrees, because ten pieces of 0.2 fill exactly 2 wholes.',
  '6|Ratios':
      'A ratio compares by division in disguise: 3 to 2 means the first amount is one and a half times the second. Ratios stay equivalent under any common scaling, which is why recipes double cleanly and maps shrink the world faithfully. A map scale of 1:50,000 uses that same scaling: 2 centimetres on the map stand for 100,000 centimetres on the ground, which is exactly 1 kilometre.',
  '6|Unit rates':
      'Unit rates are the bridge between ratios and real decisions: speed, price per litre, and pages per minute are all ratios tamed to a one. Once a rate is per one, any amount is a single multiplication away. If a car travels 150 kilometres in 2 hours, the unit rate is 75 kilometres per hour, and that single number predicts 225 kilometres in 3 hours.',
  '6|Growing patterns':
      'A table with term numbers lets you jump straight to far terms: for a rule of add 5 starting at 6, term 20 is 6 plus nineteen jumps of 5. Counting jumps instead of terms is the trick most people miss. Check it with numbers: nineteen jumps of 5 add up to 95, and 6 plus 95 is 101, so term 20 of that pattern is 101.',
  '6|Two step equations':
      'Solve in the reverse order of how the equation was built: the last operation applied is the first one undone. Checking by substitution takes seconds and catches nearly every slip. Work 2x plus 6 = 14 backwards: undo the plus 6 to get 2x = 8, then undo the times 2 to get x = 4, and substituting back gives 2 × 4 plus 6 = 14, which checks perfectly.',
  '6|Evaluating expressions':
      'An expression is a recipe and the letter is an ingredient slot: swap in the value and follow the steps in order. Two different letters in one expression are independent slots, and each gets its own value. With x equal to 3, the expression 4x plus 2 becomes 4 × 3 plus 2, which is 14, and swapping in 10 instead gives 42, showing how one recipe can serve many different inputs.',
  '6|Combining like terms':
      'Like terms are like identical containers: 3x plus 5x is eight containers of x, while 3x plus 5y stays as two separate piles. The letter part is a label, and labels must match before the counts can merge. So 7a plus 3b plus 2a collects to 9a plus 3b: the a containers merge into 9, while the 3 b containers stay in their own pile because their label is different.',
  '6|Inequalities':
      'Solving an inequality works like solving an equation, but the answer is a whole family of values rather than a single number. Testing one value inside the family and one outside it is a quick way to confirm the boundary is in the right place. For x plus 2 less than 6, the boundary value is 4: 3 works because 3 plus 2 is 5, while 4 fails because 4 plus 2 equals 6 instead of falling below it.',
  '6|Pattern rules with equations':
      'An equation rule compresses a whole table into one line: 3n plus 1 replaces listing every term. Building the rule means spotting the jump for the multiplier and the starting adjustment for the constant. For the rule 3n plus 1, term 100 is 301 in a single calculation, while listing every term would take a hundred steps, which is exactly the saving an equation rule buys you.',
  '6|Mean average':
      'The mean is pulled toward extreme values, so one very large score can raise a class average noticeably. Adding the same amount to every value raises the mean by exactly that amount. Scores of 10, 20, and 30 have a mean of 20, but adding one score of 100 pulls the mean of the four scores up to 40, showing that pull clearly.',
  '6|Reading a broken line graph':
      'The steepness of a segment is information: a steep climb means fast change and a flat segment means no change at all. Broken line graphs suit data that changes over time, while bar graphs suit separate categories. A temperature line that climbs steeply between noon and 2 in the afternoon, then sits flat until 5, tells that whole story at a glance, with no numbers at all needed for the flat stretch.',
  '6|Median and mode':
      'With an even count of values the median is the mean of the middle pair, which keeps it exactly halfway. A data set can have two modes or no mode at all, but it always has exactly one median. In 4, 4, 6, 9, 11 the median is 6 and the mode is 4, so the two measures can point at completely different values inside the very same small set of numbers.',
  '6|Probability as a fraction, decimal, or percent':
      'The three forms are one number in three outfits: divide to get the decimal, multiply by 100 to get the percent. Percents are the friendliest for comparing chances, because every chance lands on the same scale of 0 to 100. A chance of 1/4 becomes 0.25 as a decimal and 25 percent as a percent, and 25 is far easier to compare against a rival chance of 40 percent than the fraction 1/4 is.',
  '6|Independent events':
      'Independence means the first event leaves the second event untouched: the coin has no memory of the last flip. Multiplying the separate probabilities works precisely because neither event changes the other. Rolling two dice shows the idea at work: the chance of two sixes is 1/6 × 1/6 = 1/36, because the first die cannot nudge the second die in any way at all.',
  '6|Area of a parallelogram':
      'Cutting a triangle from one end of a parallelogram and sliding it to the other end builds a rectangle with the same base and height. That one picture is the whole reason base times height works for slanted shapes. A base of 7 and a height of 4 give 28 square units either way, whether you count the slanted shape directly or count the rectangle it becomes after the move.',
  '6|Surface area of a rectangular prism':
      'Unfolding a prism into a net turns surface area into ordinary rectangle areas laid flat. Opposite faces of a rectangular prism are always equal, so you only ever compute three different rectangles. For a prism 5 by 2 by 3, the three different rectangles are 10, 15, and 6, and doubling their total gives a surface area of 62 square units, no unfolding needed once you trust the pairs.',
  '6|Complementary and supplementary angles':
      'The names carry a memory hook: complementary angles complete a corner, and supplementary angles supplement a straight line. Mixing them up is the classic error, so anchor each one to its picture, corner or line. So the complement of a 40 degree angle is 50 degrees, completing the corner, and its supplement is 140 degrees, completing the straight line, giving one angle two useful partners.',
  '6|Quadrilaterals':
      'Quadrilaterals form a family tree: every square is a rectangle and a rhombus, but not every rectangle is a square. Sorting by properties, parallel sides, equal sides, and right angles, places each shape on the tree. A rhombus that also has right angles is a square, which is why family tree questions reward checking every single property instead of stopping at the first name that seems to fit.',
  '6|Coordinate grid in four quadrants':
      'The four quadrants are numbered by the signs of their coordinates, and the axes themselves belong to no quadrant. A point and its mirror across an axis share one coordinate and flip the sign of the other. The point (3, negative 2) and its mirror across the horizontal axis, the point (3, 2), share the across value 3 and differ only in the sign of the second coordinate.',
  '6|Transformations':
      'Naming a transformation precisely means naming its details too: a translation needs a direction and distance, a reflection needs its mirror line, and a rotation needs a centre and an angle. The shape after the move is called the image. Saying slide the triangle 4 steps right and 1 step down, or turn it 90 degrees around the origin, leaves nothing to guess, while just saying move the triangle leaves everything wide open.',
  '6|Area of a trapezoid':
      'Two copies of a trapezoid fit together into a parallelogram whose base is the sum of the two parallel sides, which is why the formula averages those sides before multiplying by the height. The average is really the width of the equivalent rectangle. With parallel sides of 5 and 9 and a height of 4, the average side is 7 and the area is 28 square units, exactly the area of a plain 7 by 4 rectangle.',
  '6|Volume of a rectangular prism':
      'Volume counts unit cubes, and the multiplication works because the cubes stack in identical layers: base layer area times the number of layers. That layer idea grows up into the volume formulas for cylinders and other solids. A base layer of 12 unit cubes stacked 3 layers high holds 36 cubes in total, and that count is the volume, whether you count cube by cube or multiply just once.',
  '6|Simple interest':
      'Simple interest grows by the same amount every year, because it is always calculated on the original principal. That steady growth is a pattern with a constant jump, just like the growing patterns in algebra. On 200 dollars at 5 percent, the interest is 10 dollars after one year, 20 dollars after two years, and 30 dollars after three years, a staircase with perfectly even steps.',
  '6|Saving goals':
      'A saving goal is a division problem wearing a calendar: goal divided by time gives the regular amount, and goal divided by the regular amount gives the time. Reaching the goal early is just choosing a bigger regular amount. Saving 15 dollars a week toward a goal of 180 dollars takes 12 weeks, and doubling the weekly amount to 30 dollars halves the wait to just 6 weeks.',
  '6|Multiplying 3 digit numbers':
      'Partial products line up by place value, and most errors come from a part landing in the wrong column. Estimating first, 316 times 5 is near 1,500, gives you a fence that the exact answer must land inside. For 214 × 6 the estimate sits near 1,200, the partial products are 1200, 60, and 24, and those parts add to 1284, safely inside the fence the estimate built.',
  '6|Long division':
      'Long division is chunking with a fixed routine: always take the biggest single digit chunk at each step. Multiplying the quotient by the divisor and adding any remainder should rebuild the dividend, which makes a complete check. In 845 ÷ 5 the routine gives 169, and the check rebuilds the starting number exactly, because 169 × 5 = 845 with nothing left over at all.',
};
