// Deep dive texts for grades 1 to 3, keyed by grade number and
// topic, matching the lesson topics exactly. Each one gives a
// second method or a deeper insight in plain words. All user
// facing text avoids dashes.

const Map<String, String> earlyDeepDives = {
  // Grade 1
  '1|Counting to 50':
      'You can also count by touching each thing and moving it to a done pile, so nothing gets counted twice. Counting in groups helps too: make piles of 10, then count the piles and the leftovers. The last number you say is always the total.',
  '1|Counting backwards':
      'Counting backwards is the mirror of counting forwards: every step back takes away exactly 1. A number line makes it easy to see, because you hop left instead of right. Knowing the backwards order also helps you find the number that comes just before any number.',
  '1|Skip counting':
      'Skip counting works because each jump is the same size, so the pattern of endings repeats. Counting by 2s always lands on even numbers, and counting by 5s always ends in 5 or 0. You can check a skip count by counting the same things slowly by 1s.',
  '1|Adding within 20':
      'Another way to add is to make a ten first. For 8 plus 5, take 2 from the 5 to make 10, then add the 3 that is left to get 13. Doubles are worth memorizing too, because a near double like 7 plus 8 is just the double plus 1.',
  '1|Subtracting within 20':
      'You can subtract by counting up instead of back. To solve 13 take away 9, ask how far it is from 9 up to 13, which is 4. Adding and subtracting undo each other, so a fact family like 5 plus 4 equals 9 also tells you 9 take away 4 equals 5.',
  '1|Composing numbers':
      'Numbers can be broken apart in many ways, and every break is useful. The number 12 can be 10 and 2, or 6 and 6, or 9 and 3. Knowing all the ways to make 10 is a superpower, because tens are easy to add and take away.',
  '1|Equal sharing':
      'Sharing equally is fair division: every person ends with the same count. If something is left over after dealing, the sharing was not finished or the groups cannot be equal with whole things. You can check a share by putting all the equal groups back together.',
  '1|Repeating patterns':
      'The repeating part is called the core of the pattern. Once you know the core, you can extend the pattern as far as you like in both directions. You can also translate a pattern: red, blue, red, blue can become clap, stomp, clap, stomp with the same core shape.',
  '1|Number patterns':
      'A pattern rule can be checked by testing it on every pair of neighbours, not just the first two. Some patterns grow by adding, and some shrink by taking away. If you say the rule out loud in words, the next number is much easier to find.',
  '1|Sorting and counting':
      'Sorting works best when every thing belongs to exactly one group and the rule is clear, like colour or size. Counting each group after sorting lets you compare groups with numbers instead of guesses. A group can be sorted again by a new rule to learn even more.',
  '1|Reading a pictograph':
      'Always read the key first, because one picture might stand for more than one thing. The longest row has the biggest amount, so pictographs let you compare at a glance. Adding the rows gives the total number of things the graph is about.',
  '1|Reading a tally chart':
      'Tally marks are grouped in bundles of five to make them fast to count: four straight marks and one across. You can count a row by counting the bundles by 5s and then the single marks by 1s. Tally charts are often the first step in making a graph.',
  '1|Naming 2D shapes':
      'A shape keeps its name even when it is turned or made bigger. A triangle pointing down is still a triangle because it still has 3 sides. Corners are called vertices, and most flat shapes have the same number of sides as vertices.',
  '1|Naming 3D shapes':
      'Solids can be sorted by what they do: spheres roll every way, cylinders roll one way and stack, and cubes and boxes only slide and stack. The flat surfaces of a solid are called faces. A cone can roll in a circle because of its curved surface and point.',
  '1|Counting sides':
      'Marking each side with a small dot as you count keeps you from counting one side twice or missing one. A vertex is where two sides meet, so counting vertices gives the same answer as counting sides on most shapes. Circles and ovals have no straight sides and no vertices.',
  '1|Comparing lengths':
      'Two things can only be compared fairly when their ends start at the same line. Measuring with a ruler is more exact than looking, because eyes can be fooled by how thick or colourful a thing is. The difference between two lengths tells how much longer one thing is, not just which one wins.',
  '1|Time to the hour':
      'The short hand moves slowly and takes a full day to go around twice, while the long hand goes around once every hour. Right after an hour starts, the short hand has only just passed the number. Times like 3 o\'clock are also written as 3:00.',
  '1|Coin values':
      'The size of a coin does not match its value: a dime is smaller than a nickel but worth twice as much. Coins can be traded fairly, because 5 pennies make a nickel and 2 nickels make a dime. Learning the picture on each coin is a fast way to name it.',
  '1|Adding coins':
      'Start with the coin worth the most and count on from there, because counting on from a big number is faster. Sorting coins from biggest value to smallest before adding makes mistakes less likely. You can check a total by adding the coins in a different order.',
  // Grade 2
  '2|Place value to 200':
      'A digit is worth different amounts in different places: in 171, the first 1 is worth 100 and the last 1 is worth 1. Writing a number in expanded form, like 100 plus 70 plus 1, shows every part at once. Zero holds a place open, so 105 and 15 are very different numbers.',
  '2|Adding within 100':
      'Another way to add is to round and adjust. For 46 plus 37, add 40 to get 86, then take back the 3 you added extra to get 83. Adding the tens and ones in columns works too, as long as you trade 10 ones for 1 ten when a column overflows.',
  '2|Subtracting within 100':
      'Counting up is a strong second method: for 72 take away 35, count from 35 up to 72 in friendly jumps, 5 to reach 40 and then 32 more, for a total of 37. You can always check a subtraction by adding the answer back to the number you took away.',
  '2|Skip counting':
      'Skip counting by 25s is the fastest way to count quarters, because 4 jumps of 25 land exactly on 100. Counting by 3s and 4s builds the patterns you will meet in the times tables. Starting from a number that is not zero, like counting by 5s from 2, gives a trickier and useful pattern.',
  '2|Equal groups':
      'Equal groups can be drawn as an array of rows and columns, and turning the array sideways swaps the group size and the group count without changing the total. Four groups of 5 and 5 groups of 4 both make 20. This is the same idea multiplication uses.',
  '2|Fractions of a whole':
      'The parts of a fraction must be equal, or the fraction does not describe the whole fairly. Bigger bottom numbers mean smaller parts: one quarter of a pizza is less than one half of the same pizza. Two quarters cover the same amount as one half.',
  '2|Comparing numbers':
      'Number lines make comparing visible: the number farther right is always bigger. When two numbers share the same hundreds and tens, the ones place decides. The symbols for greater than and less than always point their small end at the smaller number.',
  '2|Growing patterns':
      'Writing a growing pattern in a table helps you see the jump between each pair of numbers. Some patterns grow by adding the same amount, and later you will meet patterns that grow by multiplying. Predicting far ahead works best when you trust the rule and add it step by step.',
  '2|Missing numbers':
      'A missing number sentence is a balance: both sides must end up equal. If the missing part is added, subtract to find it. If the missing number is the start of a subtraction, add the two known numbers. Always test your answer by putting it back into the sentence.',
  '2|Coding sequences':
      'Real codes tell computers and robots exactly what to do, one step at a time, in order. A repeating pattern inside a code is called a loop, and loops save the coder from writing the same steps again and again. Changing even one step can change where the robot ends up.',
  '2|Reading a bar graph':
      'The scale on a bar graph matters: some graphs count by 1s and others count by 2s or 5s, so read the numbers on the side before reading the bars. Longer bars always mean bigger amounts. A bar graph and a pictograph can show the same data in two different ways.',
  '2|Reading a pictograph':
      'When a key says each picture stands for 2 or more, a half picture can appear and stands for half the key value. Counting pictures and forgetting the key is the most common pictograph mistake. You can rebuild the same pictograph as a bar graph to check your reading.',
  '2|Probability language':
      'Probability words sit on a line from impossible, to unlikely, to equally likely, to likely, to certain. The more of one colour a bag holds, the more likely that colour becomes. An event that is unlikely can still happen, which is what makes games surprising.',
  '2|Measuring in centimetres':
      'Start measuring at the 0 mark, not at the end of the ruler, or every answer will be off. If an object starts at 2 and ends at 9, its length is 7 centimetres, found by subtracting. Centimetres are a good size for small things, while metres suit big things.',
  '2|Centimetres and metres':
      'One metre is exactly 100 centimetres, so changing units is counting groups of 100. A metre stick and a tape measure both show the same lengths in different units. Choosing the better unit matters: a door is about 2 metres tall, not 200 centimetres in everyday talk, even though both are true.',
  '2|Telling time':
      'The long hand tells the minutes and moves from number to number in 5 minute jumps. Half past an hour is 30 minutes in, and the short hand sits halfway between two numbers at that moment. Morning times are called am and afternoon and evening times are called pm.',
  '2|Adding money in cents':
      'Adding the biggest coins first keeps the running total simple. A quarter plus a quarter is 50 cents, which is half a dollar, and four quarters make a whole dollar. Checking by counting the coins in a different order catches mistakes.',
  '2|Change from a dollar':
      'Counting up from the cost to 100 is a friendly way to find change: from 65, add 5 to reach 70 and then 30 to reach 100, so the change is 35 cents. Shopkeepers often count change back this way out loud. Change plus cost should always equal the dollar you paid with.',
  // Grade 3
  '3|Place value to 1000':
      'Each place is worth ten times the place to its right, so moving a digit one place left makes it worth ten times more. The number 638 can be written as 600 plus 30 plus 8 in expanded form. Rounding uses place value too: 638 is closer to 600 than to 700.',
  '3|Adding within 1000':
      'Rounding both numbers first gives a quick estimate, so you can tell if an exact answer is sensible. Another method adds the columns from the ones up, trading 10 of one place for 1 of the next. The order of the two numbers never changes the sum.',
  '3|Subtracting within 1000':
      'Counting up in jumps works well for big subtractions: from 367, jump 33 to 400 and then 425 more to 825, giving 458 in all. Subtracting a round number and adjusting is another path: take away 400, then give back the extra 33. Checking by adding the answer to the smaller number should return the big number.',
  '3|Multiplication to 7 by 7':
      'A hard fact can be built from an easy one: 6 times 7 is 5 times 7 plus one more 7, which is 35 plus 7. Turning a multiplication around never changes the answer, so 7 groups of 4 and 4 groups of 7 both make 28. Arrays show this clearly because turning the array sideways swaps the two numbers.',
  '3|Division facts':
      'Division and multiplication are partners: if 6 times 4 is 24, then 24 divided by 4 is 6 and 24 divided by 6 is 4. Sharing into equal groups and making equal groups are the two faces of division. A fact family of four sentences can be written from any one multiplication.',
  '3|Fractions of a set':
      'The whole set decides the bottom number, so the same 3 red marbles are 3 out of 6 in a small pouch and 3 out of 12 in a big pouch. Fractions of a set can be simplified when the top and bottom share a divisor. A fraction equal to one half means the part is exactly half the set.',
  '3|Fractions of a whole':
      'Fractions can name amounts bigger than one whole too: 5 quarters of a pizza is more than a whole pizza. Equal parts are the rule, so slices must match in size before counting them. On a number line, fractions live between whole numbers, with one half exactly in the middle of 0 and 1.',
  '3|Number patterns':
      'Some patterns grow by multiplying instead of adding, like 3, 6, 12, 24, where each number doubles. Testing a guessed rule on every step keeps you from being fooled by the first two numbers. Patterns can also combine rules, such as add 2 then add 3, taking turns.',
  '3|Simple equations':
      'An equation is a balance scale: whatever you do to one side, you must do to the other side to keep it level. Undoing the operation that was done to x is the key move. Putting your answer back into the equation and checking that both sides match proves it is right.',
  '3|Reading a bar graph':
      'Always check the scale before reading values, because some bar graphs count by 2s, 5s, or 10s. A bar that ends between two scale marks has a value between those numbers. Totals and differences turn a simple graph into real information about the data.',
  '3|Reading a pictograph':
      'With a key of 5 or 10, one extra picture changes a total by a lot, so counting rows carefully matters. Half pictures stand for half the key value and show up often with bigger keys. Pictographs and bar graphs can be swapped for the same data, and each makes different facts easy to see.',
  '3|Probability experiments':
      'Writing probability as a fraction lets you compare chances exactly: 2 out of 6 and 1 out of 3 are the same chance. An experiment can disagree with the fraction in a short run, but over many tries the results settle near it. Impossible events have probability 0 and certain events have probability 1.',
  '3|Area with tiles':
      'Area is measured in square units, and the squares must cover the shape with no gaps and no overlaps. Multiplying the side counts works because every row holds the same number of tiles. A shape can keep the same area while changing its outline, as long as the tile count stays the same.',
  '3|Perimeter':
      'Perimeter is a length, so it is measured in centimetres or metres, never in squares. For a rectangle, adding the length and width and doubling gives the same answer as adding all four sides. Two shapes can have the same perimeter with very different areas.',
  '3|Mass in grams and kilograms':
      'A kilogram is exactly 1000 grams, so a mass of 2500 grams is 2 kilograms and 500 grams more. Kitchen scales often let you switch between grams and kilograms for the same object. Heavy things for their size, like a rock, can outweigh bigger but lighter things, like a pillow.',
  '3|Capacity in litres and millilitres':
      'A litre is exactly 1000 millilitres, and a standard water bottle holds about 500 millilitres, or half a litre. Tall thin containers can hold less than short wide ones, so looks can fool you and measuring matters. Four cups of 250 millilitres fill exactly one litre.',
  '3|Adding money':
      'Adding dollars and cents in columns works if the decimal points line up, because dollars add to dollars and cents add to cents. When the cents pass 100, trade them for another dollar: 110 cents is the same as 1 dollar and 10 cents. Estimating with rounded prices first helps you spot a wrong total.',
  '3|Budgets':
      'A budget works when the spending plan is less than or equal to the money coming in. Saving a fixed amount every week grows in a straight pattern, so you can predict when a goal is reached. Tracking small spending matters, because many tiny costs can quietly eat a whole budget.',
  '3|Making change':
      'Counting up from the cost to the amount paid is how many cashiers make change: from 3 dollars and 75 cents, add 25 cents to reach 4 dollars, then 1 more dollar to reach 5 dollars. The change is the total of the count up jumps. Change plus cost must always equal the amount you paid.',
};
