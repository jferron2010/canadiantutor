// Real life scenario sets for grades 7 to 9, one set for every
// lesson topic. Each set tells a short everyday story and asks
// five questions that use the topic skill inside that story.
// Answers are computed in code through the builders, never typed
// twice. All user facing text avoids dashes; the maths minus is
// the Unicode minus through $minus and fmtNum.

import '../models.dart';
import 'builders.dart';

/// Short number formatting with a proper minus sign, for use
/// inside sentences.
String _n(num v) => fmtNum(v.toDouble());

/// Builder bound to one topic, so every question in a set carries
/// the exact grade, strand, and topic of its lesson.
class _B {
  final GradeLevel grade;
  final Strand strand;
  final String topic;
  final String Function() _nid;

  _B(this.grade, this.strand, this.topic, this._nid);

  MathExercise wp(String q, double a, List<String> steps, String hint,
          {String? at}) =>
      wordProblem(
        id: _nid(),
        grade: grade,
        strand: strand,
        topic: topic,
        question: q,
        answerValue: a,
        answerText: at,
        steps: steps,
        hint: hint,
      );

  MathExercise mc(String q, double a, String at, List<String> options,
          List<String> steps, String hint) =>
      drill(
        id: _nid(),
        grade: grade,
        strand: strand,
        topic: topic,
        question: q,
        answerValue: a,
        answerText: at,
        options: options,
        steps: steps,
        hint: hint,
      );

  ScenarioSet set(String title, String story, List<MathExercise> questions) =>
      ScenarioSet(
        grade: grade,
        strand: strand,
        topic: topic,
        title: title,
        story: story,
        questions: questions,
      );
}

List<ScenarioSet> _junior7a() {
  var c = 0;
  String nid() => 'scn_junior_g7_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.seven, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.number, 'Adding and subtracting integers');
    sets.add(x.set(
      'Cold Snap at the Cabin',
      'A family spends a winter weekend at a cabin near Algonquin Park. The thermometer on the porch swings up and down all weekend, and the kids keep a log of every change. Integers tell the story of the cold snap, because temperatures below zero are negative numbers.',
      [
        x.wp(
          'On Friday evening the thermometer reads 3 degrees. Overnight the temperature drops 8 degrees. What is the temperature in the morning?',
          -5,
          [
            'Start at 3 and drop 8: 3 $minus 8.',
            'Dropping past zero lands below zero: 3 $minus 8 = ${_n(-5)}.',
            'The morning temperature is ${_n(-5)} degrees.',
          ],
          'A drop means subtract, and the answer can go below zero.',
        ),
        x.wp(
          'Saturday starts at ${_n(-7)} degrees. By lunch the sun warms things up by 11 degrees. What is the temperature at lunch?',
          4,
          [
            'Start at ${_n(-7)} and add 11.',
            '${_n(-7)} + 11 = 4.',
            'The temperature at lunch is 4 degrees.',
          ],
          'Adding a positive number moves right on the number line.',
        ),
        x.wp(
          'The wind chill makes it feel 14 degrees colder than the real temperature of 6 degrees. What does it feel like?',
          -8,
          [
            'Take 14 away from 6: 6 $minus 14.',
            '6 $minus 14 = ${_n(-8)}.',
            'It feels like ${_n(-8)} degrees.',
          ],
          'Feeling colder means subtracting.',
        ),
        x.wp(
          'At bedtime the temperature is ${_n(-4)} degrees. It falls another 6 degrees before dawn. What is the temperature at dawn?',
          -10,
          [
            'Start at ${_n(-4)} and fall 6 more: ${_n(-4)} $minus 6.',
            '${_n(-4)} $minus 6 = ${_n(-10)}.',
            'The temperature at dawn is ${_n(-10)} degrees.',
          ],
          'Falling from a negative start goes further negative.',
        ),
        x.wp(
          'The warmest reading all weekend is 2 degrees and the coldest is ${_n(-9)} degrees. How many degrees apart are they?',
          11,
          [
            'Subtract the coldest from the warmest: 2 $minus (${_n(-9)}).',
            'Subtracting a negative is adding: 2 + 9 = 11.',
            'The readings are 11 degrees apart.',
          ],
          'Subtracting a negative number is the same as adding.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Fractions with unlike denominators');
    sets.add(x.set(
      'Smoothie Bar at the Rec Centre',
      'After skating at the rec centre, friends run a smoothie bar for the team party. Every recipe is written in fractions of a litre, and the jugs have different fraction markings. Adding the amounts means matching the bottom numbers first.',
      [
        x.mc(
          'One smoothie uses 1/2 litre of mango juice and 1/4 litre of orange juice. How many litres of juice is that in all?',
          3 / 4,
          '3/4',
          strOptions('3/4', ['1/4', '2/6', '1'], 'sm1'),
          [
            'Match the bottoms: 1/2 = 2/4.',
            'Add the tops: 2/4 + 1/4 = 3/4.',
            'The smoothie uses 3/4 litre of juice in all.',
          ],
          'Change 1/2 into quarters first.',
        ),
        x.mc(
          'A jug holds 2/3 litre of berry mix. The team drinks 1/6 litre. How much berry mix is left?',
          1 / 2,
          '1/2',
          strOptions('1/2', ['1/3', '1/4', '5/6'], 'sm2'),
          [
            'Match the bottoms: 2/3 = 4/6.',
            'Subtract the tops: 4/6 $minus 1/6 = 3/6.',
            'Simplify: 3/6 = 1/2, so 1/2 litre is left.',
          ],
          'Sixths work for both fractions here.',
        ),
        x.mc(
          'A big batch needs 3/4 litre of milk and 1/8 litre of honey. How many litres is that altogether?',
          7 / 8,
          '7/8',
          strOptions('7/8', ['4/12', '1/2', '5/8'], 'sm3'),
          [
            'Match the bottoms: 3/4 = 6/8.',
            'Add the tops: 6/8 + 1/8 = 7/8.',
            'Altogether it is 7/8 litre.',
          ],
          'Eighths work for both fractions here.',
        ),
        x.mc(
          'A pitcher had 5/6 litre of lemonade. After pouring some glasses, 1/3 litre was poured out. How much lemonade remains?',
          1 / 2,
          '1/2',
          strOptions('1/2', ['4/3', '2/3', '1/6'], 'sm4'),
          [
            'Match the bottoms: 1/3 = 2/6.',
            'Subtract the tops: 5/6 $minus 2/6 = 3/6.',
            'Simplify: 3/6 = 1/2, so 1/2 litre remains.',
          ],
          'Change 1/3 into sixths first.',
        ),
        x.mc(
          'One recipe mixes 1/3 litre of apple juice with 1/4 litre of sparkling water. How many litres does the recipe make?',
          7 / 12,
          '7/12',
          strOptions('7/12', ['2/7', '1/6', '5/12'], 'sm5'),
          [
            'The common bottom is 12: 1/3 = 4/12 and 1/4 = 3/12.',
            'Add the tops: 4/12 + 3/12 = 7/12.',
            'The recipe makes 7/12 litre.',
          ],
          'Twelfths work for both thirds and quarters.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Factors and multiples');
    sets.add(x.set(
      'Tournament Weekend',
      'A community centre runs a ball hockey tournament. Teams practise on different schedules, snacks come in packs, and the organizer keeps asking when schedules line up and how to split things evenly. Factors and multiples answer both kinds of question.',
      [
        x.wp(
          'One team practises every 4 days and another every 6 days. Both practised today. In how many days will they practise on the same day again?',
          12,
          [
            'List multiples of 4: 4, 8, 12, 16.',
            'List multiples of 6: 6, 12, 18.',
            'The smallest shared multiple is 12, so they meet again in 12 days.',
          ],
          'Look for the least common multiple.',
        ),
        x.wp(
          'The organizer has 24 juice boxes and 36 granola bars. Every snack table must get the same share of each, with nothing left over. What is the greatest number of tables she can set up?',
          12,
          [
            'Find factors of 24: 1, 2, 3, 4, 6, 8, 12, 24.',
            'Find factors of 36: 1, 2, 3, 4, 6, 9, 12, 18, 36.',
            'The greatest shared factor is 12, so she can set up 12 tables.',
          ],
          'Look for the greatest common factor.',
        ),
        x.wp(
          'The ice is cleaned every 5 hours and the scoreboard is tested every 8 hours. Both were done at opening. In how many hours will both happen together again?',
          40,
          [
            'List multiples of 5: 5, 10, 15, 20, 25, 30, 35, 40.',
            'List multiples of 8: 8, 16, 24, 32, 40.',
            'The smallest shared multiple is 40, so both happen together in 40 hours.',
          ],
          'Look for the least common multiple.',
        ),
        x.wp(
          'There are 18 pylons and 27 pucks to split evenly among practice stations, with nothing left over. What is the greatest number of stations possible?',
          9,
          [
            'Find factors of 18: 1, 2, 3, 6, 9, 18.',
            'Find factors of 27: 1, 3, 9, 27.',
            'The greatest shared factor is 9, so 9 stations are possible.',
          ],
          'Look for the greatest common factor.',
        ),
        x.wp(
          'Referees rotate every 9 minutes and water breaks come every 12 minutes. Both happened at the start of the game. In how many minutes will they happen together again?',
          36,
          [
            'List multiples of 9: 9, 18, 27, 36.',
            'List multiples of 12: 12, 24, 36.',
            'The smallest shared multiple is 36, so they happen together in 36 minutes.',
          ],
          'Look for the least common multiple.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Exponents and square roots');
    sets.add(x.set(
      'Pixel Art and Power Ups',
      'A group of friends builds pixel art in a sandbox game. Every picture is a square grid, and power ups multiply scores by the same number again and again. Exponents count the repeated multiplying, and square roots undo it.',
      [
        x.wp(
          'A pixel picture is 4 squares wide and 4 squares tall. How many squares are in the picture?',
          16,
          [
            'Multiply the side by itself: 4 × 4.',
            '4 squared = 16.',
            'The picture has 16 squares.',
          ],
          'A square grid means side times side.',
        ),
        x.wp(
          'A square garden plot in the game has 81 squares. How many squares long is one side?',
          9,
          [
            'Find the number that multiplies by itself to give 81.',
            '9 × 9 = 81.',
            'One side is 9 squares long.',
          ],
          'A square root undoes squaring.',
        ),
        x.wp(
          'A bonus round doubles the score five times in a row, written as 2 to the power of 5. What is 2 to the power of 5?',
          32,
          [
            'Multiply five twos: 2 × 2 × 2 × 2 × 2.',
            '2 × 2 = 4, 4 × 2 = 8, 8 × 2 = 16, 16 × 2 = 32.',
            '2 to the power of 5 is 32.',
          ],
          'The exponent counts how many twos to multiply.',
        ),
        x.wp(
          'A boss level arena is a square with 144 floor tiles. How many tiles run along one edge?',
          12,
          [
            'Find the number that multiplies by itself to give 144.',
            '12 × 12 = 144.',
            'One edge has 12 tiles.',
          ],
          'A square root undoes squaring.',
        ),
        x.wp(
          'A combo meter scores 3 to the power of 3 points. How many points is that?',
          27,
          [
            'Multiply three threes: 3 × 3 × 3.',
            '3 × 3 = 9, and 9 × 3 = 27.',
            'The combo meter scores 27 points.',
          ],
          'The exponent tells how many times to use the number.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Fractions, decimals, and percents');
    sets.add(x.set(
      'The New Phone Plan',
      'Sam is comparing phone plans at a store in Ottawa. The plans talk about data in fractions of the month, decimals of a gigabyte, and percents of a bill. Switching between the three forms makes the plans easy to compare.',
      [
        x.mc(
          'Sam used 1/2 of the monthly data by the middle of the month. What decimal of the data is that?',
          0.5,
          '0.5',
          strOptions('0.5', ['0.05', '0.25', '5.0'], 'ph1'),
          [
            'Divide the top by the bottom: 1 ÷ 2 = 0.5.',
            '1/2 as a decimal is 0.5.',
          ],
          'Divide the top number by the bottom number.',
        ),
        x.mc(
          'A plan gives a discount of 40 percent. What decimal matches 40 percent?',
          0.4,
          '0.4',
          strOptions('0.4', ['0.04', '4.0', '0.14'], 'ph2'),
          [
            'Percent means out of 100: 40 percent = 40/100.',
            '40/100 as a decimal is 0.4.',
          ],
          'Move the decimal point two places left.',
        ),
        x.mc(
          'Sam streamed music for 3/5 of an hour on the bus. What percent of an hour is that?',
          60,
          '60 percent',
          strOptions('60 percent', ['35 percent', '53 percent', '6 percent'], 'ph3'),
          [
            'Change the fraction to a decimal: 3 ÷ 5 = 0.6.',
            'Multiply by 100: 0.6 × 100 = 60.',
            '3/5 of an hour is 60 percent of an hour.',
          ],
          'Turn the fraction into a decimal first.',
        ),
        x.mc(
          'The battery sits at 0.35 of a full charge. What fraction in lowest terms is that?',
          0.35,
          '7/20',
          strOptions('7/20', ['35/10', '3/5', '7/2'], 'ph4'),
          [
            'Write 0.35 as a fraction: 35/100.',
            'Divide top and bottom by 5: 35/100 = 7/20.',
            '0.35 in lowest terms is 7/20.',
          ],
          'Write it over 100, then simplify.',
        ),
        x.mc(
          'A data warning pops up at 7/10 of the monthly limit. What decimal is 7/10?',
          0.7,
          '0.7',
          strOptions('0.7', ['0.07', '7.0', '0.17'], 'ph5'),
          [
            'Tenths go in the first decimal place.',
            '7/10 as a decimal is 0.7.',
          ],
          'The bottom number 10 means tenths.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Whole numbers to 1 billion');
    sets.add(x.set(
      'Streaming Counts and Stadium Crowds',
      'A Canadian singer posts a new song and the view counter climbs into the millions. A summer stadium tour sells tickets across the country. Reading and combining numbers this big takes careful place value.',
      [
        x.wp(
          'The song gets 38,400,000 views in its first week and 1,600,000 more in the second week. How many views is that in all?',
          40000000,
          [
            'Add the two counts: 38,400,000 + 1,600,000.',
            '38,400,000 + 1,600,000 = 40,000,000.',
            'The song has 40,000,000 views in all.',
          ],
          'Line the numbers up by place value.',
          at: '40,000,000',
        ),
        x.wp(
          'A tour sells 5,250,000 tickets in total, and 750,000 of them were for the Montreal shows. How many tickets were for the other cities?',
          4500000,
          [
            'Subtract the Montreal tickets: 5,250,000 $minus 750,000.',
            '5,250,000 $minus 750,000 = 4,500,000.',
            '4,500,000 tickets were for the other cities.',
          ],
          'Subtract, keeping the place values lined up.',
          at: '4,500,000',
        ),
        x.wp(
          'In the number 7,263,000,000, what is the value of the digit 2?',
          200000000,
          [
            'The digit 2 sits in the hundred millions place.',
            'Its value is 2 × 100,000,000 = 200,000,000.',
            'The digit 2 is worth 200,000,000.',
          ],
          'Find the place of the digit first.',
          at: '200,000,000',
        ),
        x.wp(
          'A video network counts 2,000,000 subscribers for each of 300 channels. How many subscribers is that in all?',
          600000000,
          [
            'Multiply: 2,000,000 × 300.',
            '2 × 3 = 6, and the zeros give 600,000,000.',
            'The network count is 600,000,000 subscribers.',
          ],
          'Multiply the nonzero digits, then place the zeros.',
          at: '600,000,000',
        ),
        x.wp(
          'A charity stream raised 450,000,000 points last year. This year the points doubled. How many points is that?',
          900000000,
          [
            'Double means multiply by 2: 450,000,000 × 2.',
            '450,000,000 × 2 = 900,000,000.',
            'This year the stream raised 900,000,000 points.',
          ],
          'Doubling is multiplying by 2.',
          at: '900,000,000',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Comparing and ordering rational numbers');
    sets.add(x.set(
      'Winter Road Trip Temperatures',
      'A family drives from Ottawa to Quebec City in February and logs the temperature at every stop. The readings mix negative decimals and fractions. Comparing them means writing them in the same form.',
      [
        x.wp(
          'One stop reads ${_n(-3.5)} degrees and another reads ${_n(-7.25)} degrees. Give the colder reading.',
          -7.25,
          [
            'On a number line, the colder temperature is further left.',
            '${_n(-7.25)} is left of ${_n(-3.5)}.',
            'The colder reading is ${_n(-7.25)} degrees.',
          ],
          'For negatives, the bigger digits mean a smaller number.',
        ),
        x.wp(
          'A rest stop thermometer shows 0.75 degrees and the car display shows 3/5 of a degree, which is 0.6 degrees. Give the greater reading as a decimal.',
          0.75,
          [
            'Write both as decimals: 0.75 and 0.6.',
            '0.75 is greater than 0.6.',
            'The greater reading is 0.75 degrees.',
          ],
          'Change the fraction to a decimal to compare.',
        ),
        x.wp(
          'Three stops read ${_n(-2)} degrees, 0.5 degrees, and ${_n(-1)} degree. Give the middle reading when they are put in order.',
          -1,
          [
            'Order them: ${_n(-2)}, ${_n(-1)}, 0.5.',
            'The middle value in the order is ${_n(-1)}.',
            'The middle reading is ${_n(-1)} degree.',
          ],
          'Put all three on a number line.',
        ),
        x.wp(
          'The temperature climbs from ${_n(-12.5)} degrees at dawn to ${_n(-4.5)} degrees at noon. How many degrees did it climb?',
          8,
          [
            'Subtract: ${_n(-4.5)} $minus (${_n(-12.5)}).',
            '${_n(-4.5)} + 12.5 = 8.',
            'It climbed 8 degrees.',
          ],
          'Climbing means ending value minus starting value.',
        ),
        x.wp(
          'A ski hill reports snow readings of 0.8 metres, 4/5 of a metre which is 0.8 metres, and 0.85 metres. Give the greatest of the three readings as a decimal.',
          0.85,
          [
            'Write all three as decimals: 0.8, 0.8, and 0.85.',
            '0.85 is the greatest.',
            'The greatest reading is 0.85 metres.',
          ],
          'Compare hundredths when tenths are tied.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Numbers between two amounts');
    sets.add(x.set(
      'At the Bakery Scale',
      'A bakery in Carleton Place weighs loaves and cakes on a digital scale. Customers ask for weights that fall between two marked amounts. Between any two numbers there is always room for another number with more decimal places.',
      [
        x.mc(
          'A loaf should weigh between 0.4 kilograms and 0.5 kilograms. Which weight fits?',
          0.45,
          '0.45 kg',
          strOptions('0.45 kg', ['0.35 kg', '0.55 kg', '0.4 kg'], 'bk1'),
          [
            '0.45 sits after 0.4 and before 0.5 on the number line.',
            'The weight that fits is 0.45 kg.',
          ],
          'Look for a number with hundredths between the two.',
        ),
        x.mc(
          'A cake order asks for between 3 kilograms and 4 kilograms. Which weight fits?',
          3.7,
          '3.7 kg',
          strOptions('3.7 kg', ['2.7 kg', '4.7 kg', '4 kg'], 'bk2'),
          [
            '3.7 is greater than 3 and less than 4.',
            'The weight that fits is 3.7 kg.',
          ],
          'Any value strictly between the two works.',
        ),
        x.mc(
          'A freezer thermometer should read between ${_n(-5)} degrees and ${_n(-4)} degrees. Which reading fits?',
          -4.5,
          '${_n(-4.5)} degrees',
          strOptions('${_n(-4.5)} degrees',
              ['${_n(-5.5)} degrees', '${_n(-3.5)} degrees', '${_n(-5)} degrees'], 'bk3'),
          [
            '${_n(-4.5)} is greater than ${_n(-5)} and less than ${_n(-4)}.',
            'The reading that fits is ${_n(-4.5)} degrees.',
          ],
          'Between two negatives, pick the one in the middle.',
        ),
        x.mc(
          'A ribbon for a cake box should measure between 1.2 metres and 1.3 metres. Which length fits?',
          1.25,
          '1.25 m',
          strOptions('1.25 m', ['1.15 m', '1.35 m', '1.3 m'], 'bk4'),
          [
            '1.25 sits between 1.2 and 1.3 because 1.2 = 1.20 and 1.3 = 1.30.',
            'The length that fits is 1.25 m.',
          ],
          'Add a hundredths digit to slip between them.',
        ),
        x.mc(
          'A bag of flour should weigh between 99 grams and 100 grams on the check scale. Which weight fits?',
          99.5,
          '99.5 g',
          strOptions('99.5 g', ['98.5 g', '100.5 g', '99 g'], 'bk5'),
          [
            '99.5 is greater than 99 and less than 100.',
            'The weight that fits is 99.5 g.',
          ],
          'Halfway between the two amounts always fits.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Rounding decimals');
    sets.add(x.set(
      'Race Day Timing',
      'At a school track meet in Kingston, every race is timed to the hundredth of a second, but the scoreboard only shows tenths. Rounding decides what the crowd sees. The digit after the rounding place makes the call.',
      [
        x.wp(
          'A sprinter runs 12.47 seconds. Round the time to the nearest tenth of a second.',
          12.5,
          [
            'The digit after the tenths place is 7, which is 5 or more, so round up.',
            '12.47 rounds to 12.5.',
            'The scoreboard shows 12.5 seconds.',
          ],
          'Look at the hundredths digit.',
        ),
        x.wp(
          'A long jumper records 8.234 metres on the digital tape. Round it to the nearest hundredth of a metre.',
          8.23,
          [
            'The digit after the hundredths place is 4, which is less than 5, so round down.',
            '8.234 rounds to 8.23.',
            'The recorded jump is 8.23 metres.',
          ],
          'Look at the thousandths digit.',
        ),
        x.wp(
          'A relay team finishes in 45.5 seconds, and the results sheet needs whole seconds. Round 45.5 to the nearest whole second.',
          46,
          [
            'The digit after the ones place is 5, so round up.',
            '45.5 rounds to 46.',
            'The results sheet shows 46 seconds.',
          ],
          'A 5 in the next place rounds up.',
        ),
        x.wp(
          'A swimmer clocks 3.14159 minutes in a training log that shows hundredths. Round the time to the nearest hundredth of a minute.',
          3.14,
          [
            'The digit after the hundredths place is 1, so round down.',
            '3.14159 rounds to 3.14.',
            'The log shows 3.14 minutes.',
          ],
          'Look at the digit right after the hundredths place.',
        ),
        x.wp(
          'New running shoes cost \$199.95. Round the price to the nearest dollar.',
          200,
          [
            'The cents are 95, which is more than 50, so round up.',
            '\$199.95 rounds to \$200.',
            'The rounded price is 200 dollars.',
          ],
          'Ninety five cents rounds the dollar up.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Multiplying integers');
    sets.add(x.set(
      'Arcade Score Swings',
      'A retro arcade game gives and takes points fast. Losing points is shown with negative numbers, and the same loss several rounds in a row is a multiplication. The sign rules decide whether the total grows or shrinks.',
      [
        x.wp(
          'Each mistake costs 6 points, written as ${_n(-6)}. A player makes the same mistake in 4 rounds. What is the total change in score?',
          -24,
          [
            'Multiply: ${_n(-6)} × 4.',
            '6 × 4 = 24, and the signs are different, so the answer is negative.',
            'The total change is ${_n(-24)} points.',
          ],
          'Different signs give a negative answer.',
        ),
        x.wp(
          'A bonus cancels a 3 point penalty across 5 rounds, and the game code writes the total as ${_n(-3)} × ${_n(-5)}. What is the value?',
          15,
          [
            'Multiply the numbers: 3 × 5 = 15.',
            'The signs are the same, so the answer is positive.',
            '${_n(-3)} × ${_n(-5)} = 15.',
          ],
          'Same signs give a positive answer.',
        ),
        x.wp(
          'A power up worth 7 points glitches into a loss twice, written as 7 × ${_n(-2)}. What is the value?',
          -14,
          [
            'Multiply the numbers: 7 × 2 = 14.',
            'The signs are different, so the answer is negative.',
            '7 × ${_n(-2)} = ${_n(-14)}.',
          ],
          'Different signs give a negative answer.',
        ),
        x.wp(
          'A shield blocks an 8 point loss across 3 rounds, and the code writes the blocked total as ${_n(-8)} × ${_n(-3)}. What is the value?',
          24,
          [
            'Multiply the numbers: 8 × 3 = 24.',
            'The signs are the same, so the answer is positive.',
            '${_n(-8)} × ${_n(-3)} = 24.',
          ],
          'Same signs give a positive answer.',
        ),
        x.wp(
          'A slippery track costs 5 points per lap for 6 laps, written as ${_n(-5)} × 6. What is the total change?',
          -30,
          [
            'Multiply the numbers: 5 × 6 = 30.',
            'The signs are different, so the answer is negative.',
            'The total change is ${_n(-30)} points.',
          ],
          'Different signs give a negative answer.',
        ),
      ],
    ));
  }

  return sets;
}

List<ScenarioSet> _junior7b() {
  var c = 50;
  String nid() => 'scn_junior_g7_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.seven, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.number, 'Dividing integers');
    sets.add(x.set(
      'Splitting the Cold and the Debt of Points',
      'A board game club tracks points on a shared score sheet. Negative totals get split evenly among teammates, and the division sign rules from integer work decide every share.',
      [
        x.wp(
          'A team total of ${_n(-48)} points is split evenly among 6 players. How many points is each share?',
          -8,
          [
            'Divide: ${_n(-48)} ÷ 6.',
            '48 ÷ 6 = 8, and the signs are different, so the answer is negative.',
            'Each share is ${_n(-8)} points.',
          ],
          'Different signs give a negative answer.',
        ),
        x.wp(
          'A bonus pool of 36 points is divided by a penalty divisor of ${_n(-4)} in the game tracker, written as 36 ÷ ${_n(-4)}. What is the result?',
          -9,
          [
            'Divide the numbers: 36 ÷ 4 = 9.',
            'The signs are different, so the answer is negative.',
            '36 ÷ ${_n(-4)} = ${_n(-9)}.',
          ],
          'Different signs give a negative answer.',
        ),
        x.wp(
          'A team at ${_n(-56)} points splits the total among ${_n(-8)} penalty cards, written as ${_n(-56)} ÷ ${_n(-8)}. What is the result?',
          7,
          [
            'Divide the numbers: 56 ÷ 8 = 7.',
            'The signs are the same, so the answer is positive.',
            '${_n(-56)} ÷ ${_n(-8)} = 7.',
          ],
          'Same signs give a positive answer.',
        ),
        x.wp(
          'A submarine game drops the sub to ${_n(-90)} metres, reached in 10 equal dives. How many metres is each dive?',
          -9,
          [
            'Divide: ${_n(-90)} ÷ 10.',
            '90 ÷ 10 = 9, and the result stays negative.',
            'Each dive is ${_n(-9)} metres.',
          ],
          'The total is negative, so each equal part is negative.',
        ),
        x.wp(
          'A score of 72 points is divided by ${_n(-9)} rounds in a scoring app, written as 72 ÷ ${_n(-9)}. What is the result?',
          -8,
          [
            'Divide the numbers: 72 ÷ 9 = 8.',
            'The signs are different, so the answer is negative.',
            '72 ÷ ${_n(-9)} = ${_n(-8)}.',
          ],
          'Different signs give a negative answer.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Multiplying fractions');
    sets.add(x.set(
      'Cooking for a Crowd',
      'The school cooking club is doubling and halving recipes for a family dinner night. Every ingredient is a fraction of a cup or a litre, and scaling a recipe means multiplying fractions.',
      [
        x.mc(
          'A sauce recipe calls for 1/2 cup of cream, and the club makes 3/4 of the recipe. How much cream is needed?',
          3 / 8,
          '3/8',
          strOptions('3/8', ['3/4', '2/5', '5/8'], 'ck1'),
          [
            'Multiply the tops: 1 × 3 = 3.',
            'Multiply the bottoms: 2 × 4 = 8.',
            'The club needs 3/8 cup of cream.',
          ],
          'Multiply tops together and bottoms together.',
        ),
        x.mc(
          'A salad dressing uses 2/3 cup of oil for a full batch. The club makes 3/5 of a batch. How much oil is used?',
          2 / 5,
          '2/5',
          strOptions('2/5', ['5/8', '1/3', '6/5'], 'ck2'),
          [
            'Multiply the tops: 2 × 3 = 6.',
            'Multiply the bottoms: 3 × 5 = 15.',
            'Simplify 6/15 by dividing by 3: the club uses 2/5 cup of oil.',
          ],
          'Multiply, then simplify the result.',
        ),
        x.mc(
          'Four batches of muffins each need 3/8 cup of sugar. How much sugar is needed in all?',
          3 / 2,
          '1 1/2',
          strOptions('1 1/2', ['1 1/4', '7/8', '12/32'], 'ck3'),
          [
            'Multiply: 4 × 3/8 = 12/8.',
            'Simplify: 12/8 = 3/2.',
            'As a mixed number, the club needs 1 1/2 cups of sugar in all.',
          ],
          'Write 4 as 4/1 and multiply.',
        ),
        x.mc(
          'A soup pot holds 5/6 litre of stock, and half the pot is served at lunch. How many litres are served?',
          5 / 12,
          '5/12',
          strOptions('5/12', ['5/6', '1/3', '10/12'], 'ck4'),
          [
            'Multiply: 5/6 × 1/2.',
            'Tops: 5 × 1 = 5. Bottoms: 6 × 2 = 12.',
            'The club serves 5/12 litre.',
          ],
          'Half of an amount is that amount times 1/2.',
        ),
        x.mc(
          'A pancake recipe for a crowd uses 3/4 cup of flour per batch, and the club makes 2/3 of a batch for a test run. How much flour is used?',
          1 / 2,
          '1/2',
          strOptions('1/2', ['7/12', '5/7', '9/8'], 'ck5'),
          [
            'Multiply the tops: 3 × 2 = 6.',
            'Multiply the bottoms: 4 × 3 = 12.',
            'Simplify 6/12: the test run uses 1/2 cup of flour.',
          ],
          'Multiply, then simplify the result.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Dividing fractions');
    sets.add(x.set(
      'Ribbon, String, and Wrapping',
      'A craft table at the community fair cuts ribbon and string into equal pieces for gift wrapping. Every cut asks the same question: how many small pieces fit into a bigger length, which is fraction division.',
      [
        x.mc(
          'A ribbon is 3/4 metre long and is cut into pieces of 1/8 metre. How many pieces are there?',
          6,
          '6',
          strOptions('6', ['3', '8', '12'], 'rb1'),
          [
            'Divide: 3/4 ÷ 1/8. Flip the second fraction and multiply: 3/4 × 8/1.',
            '3 × 8 = 24 and 4 × 1 = 4, so 24/4 = 6.',
            'There are 6 pieces.',
          ],
          'Flip the second fraction and multiply.',
        ),
        x.mc(
          'A ball of string is 2/3 metre long. Pieces of 1/6 metre are cut for bookmarks. How many pieces can be cut?',
          4,
          '4',
          strOptions('4', ['2', '3', '9'], 'rb2'),
          [
            'Divide: 2/3 ÷ 1/6. Flip and multiply: 2/3 × 6/1.',
            '2 × 6 = 12 and 3 × 1 = 3, so 12/3 = 4.',
            'The table can cut 4 pieces.',
          ],
          'Flip the second fraction and multiply.',
        ),
        x.mc(
          'A roll has 5/8 metre of tape. Strips of 1/4 metre are needed for posters. How many strips can be cut?',
          5 / 2,
          '2 1/2',
          strOptions('2 1/2', ['4', '1 1/4', '3 1/2'], 'rb3'),
          [
            'Divide: 5/8 ÷ 1/4. Flip and multiply: 5/8 × 4/1.',
            '5 × 4 = 20 and 8 × 1 = 8, so 20/8 = 5/2.',
            'As a mixed number, the roll gives 2 1/2 strips.',
          ],
          'Flip the second fraction and multiply.',
        ),
        x.mc(
          'Half a metre of cord is shared into pieces of 1/8 metre for bracelets. How many pieces are there?',
          4,
          '4',
          strOptions('4', ['2', '6', '16'], 'rb4'),
          [
            'Divide: 1/2 ÷ 1/8. Flip and multiply: 1/2 × 8/1.',
            '1 × 8 = 8 and 2 × 1 = 2, so 8/2 = 4.',
            'There are 4 pieces.',
          ],
          'Flip the second fraction and multiply.',
        ),
        x.mc(
          'A gift wrap tube holds 7/10 metre of ribbon, cut into 7/20 metre bows. How many bows can be made?',
          2,
          '2',
          strOptions('2', ['1', '3', '7'], 'rb5'),
          [
            'Divide: 7/10 ÷ 7/20. Flip and multiply: 7/10 × 20/7.',
            'Cancel the sevens: 20/10 = 2.',
            'The tube makes 2 bows.',
          ],
          'Flip the second fraction and multiply.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Multiplying and dividing decimals');
    sets.add(x.set(
      'Garage Sale Saturday',
      'Neighbours on one street hold a garage sale on a sunny Saturday in Smiths Falls. Prices are in dollars and cents, buyers bundle items, and sellers split the money they take in. Decimal multiplication and division run the whole sale.',
      [
        x.wp(
          'A buyer picks up 4 toy cars at \$2.35 each. How much do the cars cost in all?',
          9.4,
          [
            'Multiply: 4 × 2.35.',
            '4 × 235 = 940, and two decimal places give 9.40.',
            'The cars cost 9.4 dollars in all.',
          ],
          'Multiply like whole numbers, then place the decimal.',
        ),
        x.wp(
          'A seller made \$3.60 selling lemonade in cups of 0.9 dollars each in the sale log, written as 3.6 ÷ 0.9. How many cups were sold?',
          4,
          [
            'Move the decimal in both numbers: 3.6 ÷ 0.9 = 36 ÷ 9.',
            '36 ÷ 9 = 4.',
            'The seller sold 4 cups.',
          ],
          'Make the divisor a whole number first.',
        ),
        x.wp(
          'Ribbon sells for \$1.60 per metre. A buyer takes 2.5 metres. How much does the ribbon cost?',
          4,
          [
            'Multiply: 2.5 × 1.6.',
            '25 × 16 = 400, and two decimal places give 4.00.',
            'The ribbon costs 4 dollars.',
          ],
          'Count the total decimal places for the answer.',
        ),
        x.wp(
          'Two siblings split \$7.50 earned from selling books, but the split is into 2.5 equal shares for a shared fund plan, written as 7.5 ÷ 2.5. What is each share?',
          3,
          [
            'Move the decimal in both numbers: 7.5 ÷ 2.5 = 75 ÷ 25.',
            '75 ÷ 25 = 3.',
            'Each share is 3 dollars.',
          ],
          'Make the divisor a whole number first.',
        ),
        x.wp(
          'Stickers cost \$0.80 each. A collector buys 12.5 dollars worth in the log as 0.8 × 12.5 for a bulk deal total. What is the bulk total?',
          10,
          [
            'Multiply: 0.8 × 12.5.',
            '8 × 125 = 1000, and two decimal places give 10.00.',
            'The bulk total is 10 dollars.',
          ],
          'Multiply like whole numbers, then place the decimal.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Percent increase and decrease');
    sets.add(x.set(
      'Sale Signs and Subscriber Counts',
      'A sports store in Perth puts sale signs in the window while a local gaming channel watches its subscriber count climb. Both stories are percent change: work out the percent of the starting amount, then add it or take it away.',
      [
        x.wp(
          'A jacket priced at \$50 goes up by 20 percent when the new season starts. What is the new price?',
          60,
          [
            'Find 20 percent of 50: 0.20 × 50 = 10.',
            'Add it on: 50 + 10 = 60.',
            'The new price is 60 dollars.',
          ],
          'Work out the percent, then add it to the start.',
        ),
        x.wp(
          'Skates priced at \$120 are marked down by 25 percent. What is the sale price?',
          90,
          [
            'Find 25 percent of 120: 0.25 × 120 = 30.',
            'Take it away: 120 $minus 30 = 90.',
            'The sale price is 90 dollars.',
          ],
          'Work out the percent, then subtract it.',
        ),
        x.wp(
          'A gaming channel had 400 subscribers. Over one month the count grows by 15 percent. How many subscribers are there now?',
          460,
          [
            'Find 15 percent of 400: 0.15 × 400 = 60.',
            'Add it on: 400 + 60 = 460.',
            'The channel now has 460 subscribers.',
          ],
          'Work out the percent, then add it to the start.',
        ),
        x.wp(
          'A bike helmet drops from \$60 by 10 percent in a clearance sale. What is the clearance price?',
          54,
          [
            'Find 10 percent of 60: 0.10 × 60 = 6.',
            'Take it away: 60 $minus 6 = 54.',
            'The clearance price is 54 dollars.',
          ],
          'Work out the percent, then subtract it.',
        ),
        x.wp(
          'A school collects 200 cans in week one. In week two the collection grows by 5 percent. How many cans is that in week two?',
          210,
          [
            'Find 5 percent of 200: 0.05 × 200 = 10.',
            'Add it on: 200 + 10 = 210.',
            'Week two has 210 cans.',
          ],
          'Work out the percent, then add it to the start.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Common equivalents');
    sets.add(x.set(
      'Flash Cards at the Kitchen Table',
      'Two siblings quiz each other with flash cards while dinner cooks. The cards show the equivalents everyone should know by heart: halves, quarters, fifths, and tenths as fractions, decimals, and percents.',
      [
        x.wp(
          'A card shows 1/4. What percent is 1/4?',
          25,
          [
            '1/4 = 0.25 as a decimal.',
            'Multiply by 100: 0.25 × 100 = 25.',
            '1/4 is 25 percent.',
          ],
          'Quarters are worth knowing by heart.',
        ),
        x.wp(
          'A card shows 1/5. What decimal is 1/5?',
          0.2,
          [
            'Divide: 1 ÷ 5 = 0.2.',
            '1/5 as a decimal is 0.2.',
          ],
          'Divide the top by the bottom.',
        ),
        x.wp(
          'A card shows 0.6. What percent is 0.6?',
          60,
          [
            'Multiply by 100: 0.6 × 100 = 60.',
            '0.6 is 60 percent.',
          ],
          'Multiply the decimal by 100.',
        ),
        x.wp(
          'A card asks for 50 percent of 36. What is the answer?',
          18,
          [
            '50 percent is one half.',
            'Half of 36 is 36 ÷ 2 = 18.',
            '50 percent of 36 is 18.',
          ],
          '50 percent means one half.',
        ),
        x.wp(
          'A card asks for 25 percent of 84. What is the answer?',
          21,
          [
            '25 percent is one quarter.',
            'One quarter of 84 is 84 ÷ 4 = 21.',
            '25 percent of 84 is 21.',
          ],
          '25 percent means one quarter.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Order of operations');
    sets.add(x.set(
      'Scoring Rules in a Card Game',
      'A family card game has scoring rules that mix adding, multiplying, dividing, and brackets. The rules only work if everyone scores in the same order. BEDMAS settles every argument at the table.',
      [
        x.wp(
          'A hand scores 3 + 4 × 2 points. What is the score?',
          11,
          [
            'Multiply first: 4 × 2 = 8.',
            'Then add: 3 + 8 = 11.',
            'The score is 11 points.',
          ],
          'Multiply before you add.',
        ),
        x.wp(
          'A bonus hand scores (5 + 3) × 2 points. What is the score?',
          16,
          [
            'Brackets first: 5 + 3 = 8.',
            'Then multiply: 8 × 2 = 16.',
            'The score is 16 points.',
          ],
          'Brackets always come first.',
        ),
        x.wp(
          'A penalty round scores 20 $minus 12 ÷ 4 points. What is the score?',
          17,
          [
            'Divide first: 12 ÷ 4 = 3.',
            'Then subtract: 20 $minus 3 = 17.',
            'The score is 17 points.',
          ],
          'Divide before you subtract.',
        ),
        x.wp(
          'A jackpot hand scores 2 to the power of 3, plus 5 points, written as 2³ + 5. What is the score?',
          13,
          [
            'Exponents first: 2³ = 8.',
            'Then add: 8 + 5 = 13.',
            'The score is 13 points.',
          ],
          'Exponents come after brackets and before adding.',
        ),
        x.wp(
          'A final round scores 18 ÷ (3 + 3) + 4 points. What is the score?',
          7,
          [
            'Brackets first: 3 + 3 = 6.',
            'Divide next: 18 ÷ 6 = 3. Then add: 3 + 4 = 7.',
            'The score is 7 points.',
          ],
          'Brackets first, then divide, then add.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Equations with x on both sides');
    sets.add(x.set(
      'Two Phone Plans, One Answer',
      'Two friends compare phone plans at the food court. Each plan has a starting fee plus a charge per gigabyte, and the cheaper plan depends on how much data they use. Setting the two plan costs equal gives an equation with x on both sides.',
      [
        x.wp(
          'Plan A costs 3x + 4 dollars and Plan B costs x + 20 dollars for x gigabytes. For how many gigabytes do the plans cost the same?',
          8,
          [
            'Set them equal: 3x + 4 = x + 20.',
            'Subtract x from both sides: 2x + 4 = 20. Subtract 4: 2x = 16.',
            'Divide by 2: x = 8 gigabytes.',
          ],
          'Collect the x terms on one side first.',
        ),
        x.wp(
          'A streaming bundle follows 5x $minus 6 = 2x + 9, where x is the number of movies rented. What is x?',
          5,
          [
            'Subtract 2x from both sides: 3x $minus 6 = 9.',
            'Add 6 to both sides: 3x = 15.',
            'Divide by 3: x = 5.',
          ],
          'Collect the x terms on one side first.',
        ),
        x.wp(
          'A bike rental compares 4x + 10 dollars with 6x $minus 4 dollars for x hours. For how many hours are the costs equal?',
          7,
          [
            'Set them equal: 4x + 10 = 6x $minus 4.',
            'Subtract 4x from both sides: 10 = 2x $minus 4. Add 4: 14 = 2x.',
            'Divide by 2: x = 7 hours.',
          ],
          'Collect the x terms on one side first.',
        ),
        x.wp(
          'A games card balance follows 9x $minus 5 = 5x + 11, where x is the number of plays. What is x?',
          4,
          [
            'Subtract 5x from both sides: 4x $minus 5 = 11.',
            'Add 5 to both sides: 4x = 16.',
            'Divide by 4: x = 4.',
          ],
          'Collect the x terms on one side first.',
        ),
        x.wp(
          'Two savings jars follow 2x + 21 = 6x + 1, where x is the number of weeks. After how many weeks do the jars hold the same amount?',
          5,
          [
            'Subtract 2x from both sides: 21 = 4x + 1.',
            'Subtract 1 from both sides: 20 = 4x.',
            'Divide by 4: x = 5 weeks.',
          ],
          'Collect the x terms on one side first.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Proportional relationships');
    sets.add(x.set(
      'Lemonade at the School Fair',
      'A class runs a lemonade stand at the school fair. The recipe, the ticket prices, and the gym banner all scale up and down in the same ratio. Proportional thinking keeps every batch tasting right.',
      [
        x.wp(
          'The recipe uses 2 cups of mix for every 5 cups of water. A big jug uses 10 cups of mix. How many cups of water does it need?',
          25,
          [
            'The mix grew from 2 to 10, a factor of 5.',
            'Multiply the water by the same factor: 5 × 5 = 25.',
            'The jug needs 25 cups of water.',
          ],
          'Grow both amounts by the same factor.',
        ),
        x.wp(
          'Ride tickets follow the equation y = 3x, where x is the number of riders and y is the cost in dollars. What do 7 riders pay?',
          21,
          [
            'Substitute x = 7 into y = 3x.',
            'y = 3 × 7 = 21.',
            'Seven riders pay 21 dollars.',
          ],
          'Substitute the value into the equation.',
        ),
        x.wp(
          'Four fair tickets cost \$18. At the same rate, how much do 10 tickets cost?',
          45,
          [
            'Find the unit price: 18 ÷ 4 = 4.5 dollars per ticket.',
            'Multiply by 10: 4.5 × 10 = 45.',
            'Ten tickets cost 45 dollars.',
          ],
          'Find the cost of one first.',
        ),
        x.wp(
          'A muffin recipe uses 3 eggs for 12 muffins. How many eggs are needed for 24 muffins?',
          6,
          [
            'The muffins doubled from 12 to 24, a factor of 2.',
            'Double the eggs: 3 × 2 = 6.',
            'The recipe needs 6 eggs.',
          ],
          'Grow both amounts by the same factor.',
        ),
        x.wp(
          'On the fair map, 1 centimetre stands for 4 kilometres. Two towns are 6.5 centimetres apart on the map. How far apart are they really?',
          26,
          [
            'Multiply the map distance by the scale: 6.5 × 4.',
            '6.5 × 4 = 26.',
            'The towns are 26 kilometres apart.',
          ],
          'Multiply by the scale value.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Evaluating expressions');
    sets.add(x.set(
      'Skate Park Points',
      'A skate park app scores every trick with a formula. The formula stays the same, but the number of tricks, the height bonus, and the difficulty change every run. Evaluating the expression means putting the run numbers in and following the order of operations.',
      [
        x.wp(
          'A run scores 3x + 5 points, where x is the number of clean tricks. A skater lands 4 clean tricks. What is the score?',
          17,
          [
            'Substitute x = 4: 3 × 4 + 5.',
            'Multiply first: 12 + 5 = 17.',
            'The score is 17 points.',
          ],
          'Substitute, then follow the order of operations.',
        ),
        x.wp(
          'A height bonus scores 2x² points, where x is the ramp level. The ramp is level 3. What is the bonus?',
          18,
          [
            'Substitute x = 3: 2 × 3².',
            'Square first: 3² = 9. Then multiply: 2 × 9 = 18.',
            'The bonus is 18 points.',
          ],
          'Exponents come before multiplying.',
        ),
        x.wp(
          'A style score is 5x $minus 7, where x is the number of judges who clap. Six judges clap. What is the style score?',
          23,
          [
            'Substitute x = 6: 5 × 6 $minus 7.',
            'Multiply first: 30 $minus 7 = 23.',
            'The style score is 23 points.',
          ],
          'Substitute, then multiply before subtracting.',
        ),
        x.wp(
          'A distance score is x ÷ 4 + 9, where x is the slide distance in centimetres. A skater slides 16 centimetres in the app measure. What is the score?',
          13,
          [
            'Substitute x = 16: 16 ÷ 4 + 9.',
            'Divide first: 4 + 9 = 13.',
            'The score is 13 points.',
          ],
          'Divide before you add.',
        ),
        x.wp(
          'A combo score is 4(x + 2), where x is the number of linked tricks. A skater links 5 tricks. What is the combo score?',
          28,
          [
            'Substitute x = 5: 4 × (5 + 2).',
            'Brackets first: 5 + 2 = 7. Then multiply: 4 × 7 = 28.',
            'The combo score is 28 points.',
          ],
          'Brackets come first.',
        ),
      ],
    ));
  }

  return sets;
}

List<ScenarioSet> _junior7c() {
  var c = 100;
  String nid() => 'scn_junior_g7_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.seven, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.algebra, 'Combining like terms');
    sets.add(x.set(
      'Sorting the Gear Tokens',
      'A games club sorts its token collection into piles by type before a tournament. Tokens with the same letter belong together, and the count on each pile is written as an expression. Combining like terms is just tidying the piles.',
      [
        x.mc(
          'One pile shows 3x tokens and another shows 5x tokens. What is the combined expression?',
          8,
          '8x',
          strOptions('8x', ['35x', '8', '15x'], 'gt1'),
          [
            'The terms are alike, so add the numbers in front: 3 + 5 = 8.',
            'Keep the letter: the combined expression is 8x.',
          ],
          'Add the numbers in front and keep the letter.',
        ),
        x.mc(
          'A tray shows 9a tokens and 4a are taken away. What expression remains?',
          5,
          '5a',
          strOptions('5a', ['13a', '5', '9a'], 'gt2'),
          [
            'The terms are alike, so subtract the numbers in front: 9 $minus 4 = 5.',
            'Keep the letter: the expression that remains is 5a.',
          ],
          'Subtract the numbers in front and keep the letter.',
        ),
        x.mc(
          'A shelf holds 2x tokens, 3y tokens, and 1 more x token. What is the tidied expression?',
          0,
          '3x + 3y',
          strOptions('3x + 3y', ['6xy', '5x + 3y', '6x + 3y'], 'gt3'),
          [
            'Combine the x terms: 2x + x = 3x.',
            'The y term cannot combine with x terms, so the tidied expression is 3x + 3y.',
          ],
          'Only terms with the same letter combine.',
        ),
        x.mc(
          'A box shows 6m tokens, loses 1m token, and has 2 plain tokens. What is the tidied expression?',
          0,
          '5m + 2',
          strOptions('5m + 2', ['7m', '5m', '8m + 2'], 'gt4'),
          [
            'Combine the m terms: 6m $minus m = 5m.',
            'The plain 2 stays separate, so the tidied expression is 5m + 2.',
          ],
          'Plain numbers only combine with plain numbers.',
        ),
        x.mc(
          'A display shows 4x + 7 tokens and gains 3x more but loses 2 plain tokens, written as 4x + 7 + 3x $minus 2. What is the tidied expression?',
          0,
          '7x + 5',
          strOptions('7x + 5', ['7x + 9', '12x + 5', '7x'], 'gt5'),
          [
            'Combine the x terms: 4x + 3x = 7x.',
            'Combine the plain numbers: 7 $minus 2 = 5.',
            'The tidied expression is 7x + 5.',
          ],
          'Group the letter terms and the plain numbers separately.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Inequalities');
    sets.add(x.set(
      'Limits at the Fair and the Pool',
      'Everyday limits are inequalities: a ride needs at least a certain height, a bag can hold at most a certain weight, a budget caps the number of tickets. Solving them means finding the boundary, then taking the whole numbers on the right side of it.',
      [
        x.wp(
          'Ride tickets cost \$6 each. Priya has \$40 to spend on tickets. What is the greatest number of whole tickets she can buy?',
          6,
          [
            'Write the inequality: 6t ≤ 40, so t ≤ 40 ÷ 6 = 6.67.',
            'Whole tickets only, and 7 tickets would cost \$42, which is too much.',
            'The greatest number is 6 tickets.',
          ],
          'Divide, then take the whole number that still fits.',
        ),
        x.wp(
          'A gift card has x dollars after a \$9 fee, and the balance must stay above \$15, written as x + 9 > 15 for the starting amount x. What is the smallest whole number of dollars Priya could have started with?',
          7,
          [
            'Solve: x + 9 > 15, so x > 6.',
            'The smallest whole number greater than 6 is 7.',
            'She started with 7 dollars at least.',
          ],
          'Solve like an equation, then take the next whole number.',
        ),
        x.wp(
          'Four friends share a luggage limit for the train: each of their 4 bags weighs x kilograms, and together they must weigh less than 30 kilograms, written as 4x < 30. What is the greatest whole number for x?',
          7,
          [
            'Solve: 4x < 30, so x < 7.5.',
            'The greatest whole number below 7.5 is 7.',
            'The greatest whole number for x is 7.',
          ],
          'Divide, then take the whole number below the boundary.',
        ),
        x.wp(
          'A training log requires x + 3 ≥ 8, where x is the weight of a hiking pack in kilograms before 3 kilograms of water are added. What is the smallest whole number for x?',
          5,
          [
            'Solve: x + 3 ≥ 8, so x ≥ 5.',
            'The boundary itself counts for this sign.',
            'The smallest whole number for x is 5.',
          ],
          'The boundary counts when the sign includes equal to.',
        ),
        x.wp(
          'A bus pass top up follows 2x + 5 ≤ 25, where x is the number of rides bought. What is the greatest whole number of rides?',
          10,
          [
            'Subtract 5 from both sides: 2x ≤ 20.',
            'Divide by 2: x ≤ 10.',
            'The greatest whole number of rides is 10.',
          ],
          'Undo the adding first, then the multiplying.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Patterns with integers');
    sets.add(x.set(
      'The Elevator and the Cold Streak',
      'An office tower elevator in downtown Toronto starts in the parking levels below ground, and a January cold streak drops the temperature by the same amount each night. Both are integer patterns: find the change, then follow it.',
      [
        x.wp(
          'An elevator pattern of floors visited goes 5, 2, ${_n(-1)}, and continues by the same change. What is the next floor?',
          -4,
          [
            'The change each step is 2 $minus 5 = ${_n(-3)}.',
            'Apply it again: ${_n(-1)} $minus 3 = ${_n(-4)}.',
            'The next floor is ${_n(-4)}.',
          ],
          'Find the change from one term to the next.',
        ),
        x.wp(
          'Night temperatures follow ${_n(-10)}, ${_n(-6)}, ${_n(-2)}, and continue by the same change. What is the next temperature?',
          2,
          [
            'The change each step is ${_n(-6)} $minus (${_n(-10)}) = 4.',
            'Apply it again: ${_n(-2)} + 4 = 2.',
            'The next temperature is 2 degrees.',
          ],
          'Find the change from one term to the next.',
        ),
        x.wp(
          'A pattern starts at 20 and subtracts 7 each term: 20, 13, 6, and so on. What is the 4th term?',
          -1,
          [
            'Keep subtracting 7: 20, 13, 6.',
            'The 4th term is 6 $minus 7 = ${_n(-1)}.',
            'The 4th term is ${_n(-1)}.',
          ],
          'Follow the rule term by term.',
        ),
        x.wp(
          'A score pattern doubles into the negatives: ${_n(-2)}, ${_n(-4)}, ${_n(-8)}, and continues by multiplying by 2. What is the next term?',
          -16,
          [
            'Each term is the one before times 2.',
            '${_n(-8)} × 2 = ${_n(-16)}.',
            'The next term is ${_n(-16)}.',
          ],
          'Check whether the pattern adds or multiplies.',
        ),
        x.wp(
          'A pattern starts at ${_n(-5)} and adds 3 each term. What is the 10th term?',
          22,
          [
            'From the 1st term to the 10th term is 9 steps.',
            'Nine steps of 3 add 27: ${_n(-5)} + 27 = 22.',
            'The 10th term is 22.',
          ],
          'Count the steps from the first term, not the term number.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Reading a circle graph');
    sets.add(x.set(
      'The School Fair Survey',
      'Students at a school fair surveyed 300 classmates about their favourite fair activity. The results went into a circle graph with percent slices. Finding a count means taking that percent of the total.',
      [
        x.wp(
          'The games slice is 40 percent of the 300 students. How many students chose games?',
          120,
          [
            'Take 40 percent of 300: 0.40 × 300.',
            '0.40 × 300 = 120.',
            '120 students chose games.',
          ],
          'Multiply the percent, as a decimal, by the total.',
        ),
        x.wp(
          'The music slice is 25 percent of the 300 students. How many students chose music?',
          75,
          [
            'Take 25 percent of 300: 0.25 × 300.',
            '0.25 × 300 = 75.',
            '75 students chose music.',
          ],
          '25 percent is one quarter of the total.',
        ),
        x.wp(
          'The art slice is 20 percent of the 300 students. How many students chose art?',
          60,
          [
            'Take 20 percent of 300: 0.20 × 300.',
            '0.20 × 300 = 60.',
            '60 students chose art.',
          ],
          'Multiply the percent, as a decimal, by the total.',
        ),
        x.wp(
          'The food slice is 10 percent of the 300 students. How many students chose food?',
          30,
          [
            'Take 10 percent of 300: 0.10 × 300.',
            '0.10 × 300 = 30.',
            '30 students chose food.',
          ],
          '10 percent is one tenth of the total.',
        ),
        x.wp(
          'The rides slice is 5 percent of the 300 students. How many students chose rides?',
          15,
          [
            'Take 5 percent of 300: 0.05 × 300.',
            '0.05 × 300 = 15.',
            '15 students chose rides.',
          ],
          '5 percent is half of 10 percent.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Independent events');
    sets.add(x.set(
      'Games Night Spinners and Coins',
      'At a family games night in Barrie, coins are flipped and spinners are spun one after another. Each flip or spin starts fresh, so the events are independent and their chances multiply.',
      [
        x.mc(
          'A coin is flipped twice. What is the probability of heads both times, as a fraction?',
          1 / 4,
          '1/4',
          strOptions('1/4', ['1/2', '1/8', '1/16'], 'gn1'),
          [
            'Each flip has a 1/2 chance of heads.',
            'Multiply: 1/2 × 1/2 = 1/4.',
            'The probability of heads both times is 1/4.',
          ],
          'Multiply the two chances together.',
        ),
        x.mc(
          'A die is rolled and a coin is flipped. What is the probability of rolling a 6 and flipping heads, as a fraction?',
          1 / 12,
          '1/12',
          strOptions('1/12', ['1/6', '1/2', '7/12'], 'gn2'),
          [
            'Rolling a 6 has chance 1/6 and heads has chance 1/2.',
            'Multiply: 1/6 × 1/2 = 1/12.',
            'The probability is 1/12.',
          ],
          'Multiply the two chances together.',
        ),
        x.mc(
          'A spinner has 3 equal sections and another has 2 equal sections. What is the probability of landing on the marked section of both spinners, as a fraction?',
          1 / 6,
          '1/6',
          strOptions('1/6', ['1/5', '5/6', '1/3'], 'gn3'),
          [
            'The chances are 1/3 and 1/2.',
            'Multiply: 1/3 × 1/2 = 1/6.',
            'The probability is 1/6.',
          ],
          'Multiply the two chances together.',
        ),
        x.mc(
          'A marble is drawn from a bag where 2/5 of the marbles are red, then put back, then drawn again. What is the probability of red both times, as a fraction?',
          4 / 25,
          '4/25',
          strOptions('4/25', ['2/5', '4/5', '2/25'], 'gn4'),
          [
            'Putting the marble back keeps the chance at 2/5 each time.',
            'Multiply: 2/5 × 2/5 = 4/25.',
            'The probability of red both times is 4/25.',
          ],
          'With replacement, the chance stays the same.',
        ),
        x.mc(
          'Two dice are rolled. What is the probability that both show an even number, as a fraction?',
          1 / 4,
          '1/4',
          strOptions('1/4', ['1/2', '1/36', '3/4'], 'gn5'),
          [
            'Each die has a 1/2 chance of landing even.',
            'Multiply: 1/2 × 1/2 = 1/4.',
            'The probability that both show an even number is 1/4.',
          ],
          'Multiply the two chances together.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Mean, median, and mode changes');
    sets.add(x.set(
      'When a New Score Joins the Set',
      'A bowling league posts its scores on a whiteboard. When one more score joins the set, the mean, median, and mode can each move in their own way. Watching what changes, and what stays put, is the whole skill.',
      [
        x.wp(
          'Five bowlers score 4, 6, 8, 10, and 12 in the puzzle scoring system. What is the mean score?',
          8,
          [
            'Add the scores: 4 + 6 + 8 + 10 + 12 = 40.',
            'Divide by how many there are: 40 ÷ 5 = 8.',
            'The mean score is 8.',
          ],
          'Add them all, then divide by the count.',
        ),
        x.wp(
          'A sixth bowler scores 20 and joins the set 4, 6, 8, 10, 12. What is the new mean?',
          10,
          [
            'The old total was 40. Add the new score: 40 + 20 = 60.',
            'Divide by the new count: 60 ÷ 6 = 10.',
            'The new mean is 10.',
          ],
          'Rebuild the total, then divide by the new count.',
        ),
        x.wp(
          'The set becomes 2, 4, 6, 8, 10, 20 after the new bowler joins a different game. What is the median?',
          7,
          [
            'The set is already in order, and there are 6 values.',
            'The median is the average of the two middle values, 6 and 8: (6 + 8) ÷ 2 = 7.',
            'The median is 7.',
          ],
          'With an even count, average the two middle values.',
        ),
        x.wp(
          'A set of shoe sizes reads 5, 5, 7, 9, 9, 9. What is the mode?',
          9,
          [
            'Count how often each value appears: 5 appears twice, 7 once, 9 three times.',
            'The value that appears most often is 9.',
            'The mode is 9.',
          ],
          'The mode is the most frequent value.',
        ),
        x.wp(
          'Three games score 10, 20, and 30. A fourth game scores 0 and joins the set. What is the new mean?',
          15,
          [
            'Add the scores: 10 + 20 + 30 + 0 = 60.',
            'Divide by the new count: 60 ÷ 4 = 15.',
            'The new mean is 15.',
          ],
          'A low new value pulls the mean down.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Dependent events');
    sets.add(x.set(
      'Drawing Marbles Without Putting Them Back',
      'A prize bag at the fair holds coloured marbles, and drawn marbles stay out of the bag. Every draw changes what is left, so the second chance depends on the first draw.',
      [
        x.mc(
          'A bag holds 4 red and 6 blue marbles. What is the probability of drawing red, then red again, without putting the first one back?',
          2 / 15,
          '2/15',
          strOptions('2/15', ['4/25', '1/5', '8/15'], 'mb1'),
          [
            'First draw: 4/10. After taking a red out, 3 red remain out of 9.',
            'Multiply: 4/10 × 3/9 = 12/90.',
            'Simplify: the probability is 2/15.',
          ],
          'The second fraction uses the new totals.',
        ),
        x.mc(
          'The same bag holds 4 red and 6 blue marbles. What is the probability of drawing red, then blue, without replacement?',
          4 / 15,
          '4/15',
          strOptions('4/15', ['6/25', '1/3', '2/5'], 'mb2'),
          [
            'First draw: 4/10 red. Then 6 blue remain out of 9.',
            'Multiply: 4/10 × 6/9 = 24/90.',
            'Simplify: the probability is 4/15.',
          ],
          'The second fraction uses the new totals.',
        ),
        x.mc(
          'The same bag holds 4 red and 6 blue marbles. What is the probability of drawing blue, then blue, without replacement?',
          1 / 3,
          '1/3',
          strOptions('1/3', ['9/25', '3/10', '1/2'], 'mb3'),
          [
            'First draw: 6/10. After taking a blue out, 5 blue remain out of 9.',
            'Multiply: 6/10 × 5/9 = 30/90.',
            'Simplify: the probability is 1/3.',
          ],
          'The second fraction uses the new totals.',
        ),
        x.mc(
          'A sock drawer holds 3 green and 3 yellow socks. What is the probability of pulling green, then green, without putting the first back?',
          1 / 5,
          '1/5',
          strOptions('1/5', ['1/4', '3/6', '2/5'], 'mb4'),
          [
            'First draw: 3/6. After taking a green out, 2 green remain out of 5.',
            'Multiply: 3/6 × 2/5 = 6/30.',
            'Simplify: the probability is 1/5.',
          ],
          'The second fraction uses the new totals.',
        ),
        x.mc(
          'A cookie jar holds 5 chocolate and 5 oatmeal cookies. What is the probability of taking chocolate, then oatmeal, without replacement?',
          5 / 18,
          '5/18',
          strOptions('5/18', ['1/4', '5/9', '1/2'], 'mb5'),
          [
            'First draw: 5/10. The oatmeal count stays 5, but the total drops to 9.',
            'Multiply: 5/10 × 5/9 = 25/90.',
            'Simplify: the probability is 5/18.',
          ],
          'The total changes even when the second count does not.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Area of a circle');
    sets.add(x.set(
      'Round Gardens and Pizza Night',
      'A round garden bed, a round rug, and pizza night all ask the same question: how much flat space does a circle cover? The area formula uses pi, about 3.14, times the radius squared.',
      [
        x.wp(
          'A round garden bed has a radius of 5 metres. What is its area?',
          78.5,
          [
            'Square the radius: 5² = 25.',
            'Multiply by pi: 3.14 × 25 = 78.5.',
            'The area is 78.5 square metres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'A pizza has a radius of 10 centimetres. What is the area of the pizza?',
          314,
          [
            'Square the radius: 10² = 100.',
            'Multiply by pi: 3.14 × 100 = 314.',
            'The area is 314 square centimetres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'A round rug has a diameter of 14 decimetres, so its radius is 7 decimetres. What is its area?',
          153.86,
          [
            'Square the radius: 7² = 49.',
            'Multiply by pi: 3.14 × 49 = 153.86.',
            'The area is 153.86 square decimetres.',
          ],
          'Halve the diameter to get the radius first.',
        ),
        x.wp(
          'A circular pond has a radius of 3 metres. What is the area of its surface?',
          28.26,
          [
            'Square the radius: 3² = 9.',
            'Multiply by pi: 3.14 × 9 = 28.26.',
            'The surface area is 28.26 square metres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'A round trampoline mat has a radius of 6 decimetres. What is its area?',
          113.04,
          [
            'Square the radius: 6² = 36.',
            'Multiply by pi: 3.14 × 36 = 113.04.',
            'The area is 113.04 square decimetres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Volume of a cylinder');
    sets.add(x.set(
      'Cans, Bottles, and the Rain Barrel',
      'The recycling depot is full of cylinders: soup cans, water bottles, and a big rain barrel. Their volume is the area of the round base times the height.',
      [
        x.wp(
          'A soup can has a radius of 3 centimetres and a height of 10 centimetres. What is its volume?',
          282.6,
          [
            'Base area: 3.14 × 3² = 3.14 × 9 = 28.26.',
            'Multiply by the height: 28.26 × 10 = 282.6.',
            'The volume is 282.6 cubic centimetres.',
          ],
          'Find the base area, then multiply by the height.',
        ),
        x.wp(
          'A rain barrel has a radius of 5 decimetres and a height of 4 decimetres. What is its volume?',
          314,
          [
            'Base area: 3.14 × 5² = 3.14 × 25 = 78.5.',
            'Multiply by the height: 78.5 × 4 = 314.',
            'The volume is 314 cubic decimetres.',
          ],
          'Find the base area, then multiply by the height.',
        ),
        x.wp(
          'A water bottle has a radius of 2 centimetres and a height of 7 centimetres. What is its volume?',
          87.92,
          [
            'Base area: 3.14 × 2² = 3.14 × 4 = 12.56.',
            'Multiply by the height: 12.56 × 7 = 87.92.',
            'The volume is 87.92 cubic centimetres.',
          ],
          'Find the base area, then multiply by the height.',
        ),
        x.wp(
          'A cookie tin has a radius of 10 centimetres and a height of 2 centimetres. What is its volume?',
          628,
          [
            'Base area: 3.14 × 10² = 3.14 × 100 = 314.',
            'Multiply by the height: 314 × 2 = 628.',
            'The volume is 628 cubic centimetres.',
          ],
          'Find the base area, then multiply by the height.',
        ),
        x.wp(
          'A paint can has a radius of 4 centimetres and a height of 5 centimetres. What is its volume?',
          251.2,
          [
            'Base area: 3.14 × 4² = 3.14 × 16 = 50.24.',
            'Multiply by the height: 50.24 × 5 = 251.2.',
            'The volume is 251.2 cubic centimetres.',
          ],
          'Find the base area, then multiply by the height.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Scale and dilations');
    sets.add(x.set(
      'Model Trains and Big Posters',
      'A hobby shop sells model trains built to scale, and a photo lab enlarges pictures by a scale factor. Every length grows or shrinks by the same multiplier.',
      [
        x.wp(
          'A model railway uses a scale where 1 centimetre stands for 2 metres. A model bridge is 7 centimetres long. How long is the real bridge?',
          14,
          [
            'Multiply the model length by the scale: 7 × 2.',
            '7 × 2 = 14.',
            'The real bridge is 14 metres long.',
          ],
          'Multiply by what each centimetre stands for.',
        ),
        x.wp(
          'A photo is enlarged by a scale factor of 3. The original photo is 5 centimetres wide. How wide is the enlargement?',
          15,
          [
            'Multiply every length by the scale factor: 5 × 3.',
            '5 × 3 = 15.',
            'The enlargement is 15 centimetres wide.',
          ],
          'A dilation multiplies every length by the factor.',
        ),
        x.wp(
          'On a trail map, 4 centimetres stands for 20 kilometres, so 1 centimetre stands for 5 kilometres. A trail measures 9 centimetres on the map. How long is the trail?',
          45,
          [
            'Find the unit scale: 20 ÷ 4 = 5 kilometres per centimetre.',
            'Multiply: 9 × 5 = 45.',
            'The trail is 45 kilometres long.',
          ],
          'Find what 1 centimetre stands for first.',
        ),
        x.wp(
          'A poster is printed at a scale factor of 2.5 from a drawing that is 8 centimetres tall. How tall is the poster?',
          20,
          [
            'Multiply by the scale factor: 8 × 2.5.',
            '8 × 2.5 = 20.',
            'The poster is 20 centimetres tall.',
          ],
          'A dilation multiplies every length by the factor.',
        ),
        x.wp(
          'A model car is built at a scale where 1 centimetre stands for 30 centimetres. The model is 12 centimetres long. How long is the real car?',
          360,
          [
            'Multiply the model length by the scale: 12 × 30.',
            '12 × 30 = 360.',
            'The real car is 360 centimetres long.',
          ],
          'Multiply by what each centimetre stands for.',
        ),
      ],
    ));
  }

  return sets;
}

List<ScenarioSet> _junior7d() {
  var c = 150;
  String nid() => 'scn_junior_g7_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.seven, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.spatial, 'Circumference of a circle');
    sets.add(x.set(
      'Bike Wheels and Garden Hose',
      'A bike shop in Almonte measures wheels, and a gardener coils a hose into a circle. The distance around any circle is its circumference: pi times the diameter.',
      [
        x.wp(
          'A bike wheel has a diameter of 20 decimetres in the puzzle measure. What is its circumference?',
          62.8,
          [
            'Multiply pi by the diameter: 3.14 × 20.',
            '3.14 × 20 = 62.8.',
            'The circumference is 62.8 decimetres.',
          ],
          'Circumference is pi times the diameter.',
        ),
        x.wp(
          'A garden hose coil has a radius of 7 decimetres. What is the distance around the coil?',
          43.96,
          [
            'The diameter is 2 × 7 = 14.',
            'Multiply pi by the diameter: 3.14 × 14 = 43.96.',
            'The distance around is 43.96 decimetres.',
          ],
          'Double the radius to get the diameter first.',
        ),
        x.wp(
          'A unicycle wheel has a diameter of 10 decimetres. What is its circumference?',
          31.4,
          [
            'Multiply pi by the diameter: 3.14 × 10.',
            '3.14 × 10 = 31.4.',
            'The circumference is 31.4 decimetres.',
          ],
          'Circumference is pi times the diameter.',
        ),
        x.wp(
          'A round patio table has a radius of 15 decimetres. What is the distance around its edge?',
          94.2,
          [
            'The diameter is 2 × 15 = 30.',
            'Multiply pi by the diameter: 3.14 × 30 = 94.2.',
            'The distance around is 94.2 decimetres.',
          ],
          'Double the radius to get the diameter first.',
        ),
        x.wp(
          'A truck tire has a diameter of 50 centimetres. What is its circumference?',
          157,
          [
            'Multiply pi by the diameter: 3.14 × 50.',
            '3.14 × 50 = 157.',
            'The circumference is 157 centimetres.',
          ],
          'Circumference is pi times the diameter.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Surface area of a cylinder');
    sets.add(x.set(
      'Wrapping the Tin Can',
      'A class wraps tin cans in coloured paper for a winter food drive display. Covering a can means covering two circle ends plus the curved side, which unrolls into a rectangle as wide as the circumference.',
      [
        x.wp(
          'A can has a radius of 3 centimetres and a height of 5 centimetres. What is its total surface area?',
          150.72,
          [
            'Two circle ends: 2 × 3.14 × 3² = 56.52.',
            'Curved side: circumference 3.14 × 6 = 18.84, times height 5 gives 94.2.',
            'Add them: 56.52 + 94.2 = 150.72 square centimetres.',
          ],
          'Add two circle areas to the unrolled side rectangle.',
        ),
        x.wp(
          'A tall can has a radius of 5 centimetres and a height of 10 centimetres. What is its total surface area?',
          471,
          [
            'Two circle ends: 2 × 3.14 × 5² = 157.',
            'Curved side: circumference 3.14 × 10 = 31.4, times height 10 gives 314.',
            'Add them: 157 + 314 = 471 square centimetres.',
          ],
          'Add two circle areas to the unrolled side rectangle.',
        ),
        x.wp(
          'A small can has a radius of 2 centimetres and a height of 6 centimetres. What is its total surface area?',
          100.48,
          [
            'Two circle ends: 2 × 3.14 × 2² = 25.12.',
            'Curved side: circumference 3.14 × 4 = 12.56, times height 6 gives 75.36.',
            'Add them: 25.12 + 75.36 = 100.48 square centimetres.',
          ],
          'Add two circle areas to the unrolled side rectangle.',
        ),
        x.wp(
          'A can has a radius of 4 centimetres and a height of 4 centimetres. What is its total surface area?',
          200.96,
          [
            'Two circle ends: 2 × 3.14 × 4² = 100.48.',
            'Curved side: circumference 3.14 × 8 = 25.12, times height 4 gives 100.48.',
            'Add them: 100.48 + 100.48 = 200.96 square centimetres.',
          ],
          'Add two circle areas to the unrolled side rectangle.',
        ),
        x.wp(
          'A wide tin has a radius of 10 centimetres and a height of 3 centimetres. What is its total surface area?',
          816.4,
          [
            'Two circle ends: 2 × 3.14 × 10² = 628.',
            'Curved side: circumference 3.14 × 20 = 62.8, times height 3 gives 188.4.',
            'Add them: 628 + 188.4 = 816.4 square centimetres.',
          ],
          'Add two circle areas to the unrolled side rectangle.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Volume and capacity');
    sets.add(x.set(
      'The Aquarium and the Juice Boxes',
      'A pet store volunteer measures fish tanks while a school packs juice boxes for a field trip. Volume counts the space inside, and capacity says how much liquid fits: one cubic centimetre holds one millilitre.',
      [
        x.wp(
          'A juice box measures 20 centimetres by 10 centimetres by 5 centimetres. How many millilitres does it hold?',
          1000,
          [
            'Volume: 20 × 10 × 5 = 1000 cubic centimetres.',
            'One cubic centimetre holds one millilitre.',
            'The box holds 1000 millilitres.',
          ],
          'Multiply the three lengths, then switch units.',
        ),
        x.wp(
          'A water jug holds 2.5 litres. How many millilitres is that?',
          2500,
          [
            'One litre is 1000 millilitres.',
            'Multiply: 2.5 × 1000 = 2500.',
            'The jug holds 2500 millilitres.',
          ],
          'Multiply litres by 1000 to get millilitres.',
        ),
        x.wp(
          'A small tank is a box 8 centimetres by 4 centimetres by 3 centimetres. What is its volume?',
          96,
          [
            'Multiply the three lengths: 8 × 4 = 32.',
            '32 × 3 = 96.',
            'The volume is 96 cubic centimetres.',
          ],
          'Volume of a box is length times width times height.',
        ),
        x.wp(
          'A tank holds 45 litres of water. The volunteer adds 12 litres more, poured from millilitre jugs. How many litres are in the tank now?',
          57,
          [
            'Add the amounts in the same unit: 45 + 12.',
            '45 + 12 = 57.',
            'The tank now holds 57 litres.',
          ],
          'Add the two amounts once they share a unit.',
        ),
        x.wp(
          'A cube shaped fish bowl display has sides of 5 centimetres. What is its volume?',
          125,
          [
            'Cube the side: 5 × 5 × 5.',
            '5 × 5 = 25, and 25 × 5 = 125.',
            'The volume is 125 cubic centimetres.',
          ],
          'A cube multiplies its side three times.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Transformations on a coordinate grid');
    sets.add(x.set(
      'Video Game Map Moves',
      'A puzzle game moves a character token on a coordinate grid map. Slides add or subtract from the coordinates, and flips across an axis change one sign. Every move can be worked out from the starting point.',
      [
        x.mc(
          'A token starts at (2, 3) and slides 4 units right and 1 unit up. Where does it land?',
          0,
          '(6, 4)',
          strOptions('(6, 4)', ['(6, 2)', '(2, 7)', '(3, 7)'], 'vm1'),
          [
            'Right adds to the first coordinate: 2 + 4 = 6.',
            'Up adds to the second coordinate: 3 + 1 = 4.',
            'The token lands at (6, 4).',
          ],
          'Right and up both add.',
        ),
        x.mc(
          'A token at (5, ${_n(-2)}) is reflected in the x axis. Where does it land?',
          0,
          '(5, 2)',
          strOptions('(5, 2)', ['(${_n(-5)}, 2)', '(2, 5)', '(5, ${_n(-2)})'], 'vm2'),
          [
            'Reflecting in the x axis keeps the first coordinate and flips the sign of the second.',
            '${_n(-2)} becomes 2.',
            'The token lands at (5, 2).',
          ],
          'The x axis flip changes the sign of the second coordinate.',
        ),
        x.mc(
          'A token at (3, 1) is rotated 180 degrees about the origin. Where does it land?',
          0,
          '(${_n(-3)}, ${_n(-1)})',
          strOptions('(${_n(-3)}, ${_n(-1)})',
              ['(3, ${_n(-1)})', '(${_n(-3)}, 1)', '(1, 3)'], 'vm3'),
          [
            'A half turn about the origin flips the sign of both coordinates.',
            '3 becomes ${_n(-3)} and 1 becomes ${_n(-1)}.',
            'The token lands at (${_n(-3)}, ${_n(-1)}).',
          ],
          'A half turn flips both signs.',
        ),
        x.mc(
          'A token at (${_n(-1)}, 4) slides 3 units left and 5 units down. Where does it land?',
          0,
          '(${_n(-4)}, ${_n(-1)})',
          strOptions('(${_n(-4)}, ${_n(-1)})',
              ['(2, ${_n(-1)})', '(${_n(-4)}, 9)', '(4, 1)'], 'vm4'),
          [
            'Left subtracts from the first coordinate: ${_n(-1)} $minus 3 = ${_n(-4)}.',
            'Down subtracts from the second coordinate: 4 $minus 5 = ${_n(-1)}.',
            'The token lands at (${_n(-4)}, ${_n(-1)}).',
          ],
          'Left and down both subtract.',
        ),
        x.mc(
          'A token at (7, 6) is reflected in the y axis. Where does it land?',
          0,
          '(${_n(-7)}, 6)',
          strOptions('(${_n(-7)}, 6)', ['(7, ${_n(-6)})', '(6, 7)', '(${_n(-7)}, ${_n(-6)})'], 'vm5'),
          [
            'Reflecting in the y axis flips the sign of the first coordinate and keeps the second.',
            '7 becomes ${_n(-7)} and 6 stays 6.',
            'The token lands at (${_n(-7)}, 6).',
          ],
          'The y axis flip changes the sign of the first coordinate.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Exchange rates');
    sets.add(x.set(
      'Ordering Games from a US Store',
      'A gaming store across the border lists prices in US dollars, and the exchange rate changes what Canadians actually pay. Multiplying by the rate changes Canadian dollars into US dollars, and dividing goes back the other way.',
      [
        x.wp(
          'The rate is 1 Canadian dollar = 0.72 US dollars. A game costs 50 Canadian dollars worth of credit. How many US dollars is that?',
          36,
          [
            'Multiply by the rate: 50 × 0.72.',
            '50 × 0.72 = 36.',
            'That is 36 US dollars.',
          ],
          'Multiply by the exchange rate.',
        ),
        x.wp(
          'Using the same rate of 0.72, how many US dollars is 200 Canadian dollars?',
          144,
          [
            'Multiply by the rate: 200 × 0.72.',
            '200 × 0.72 = 144.',
            'That is 144 US dollars.',
          ],
          'Multiply by the exchange rate.',
        ),
        x.wp(
          'A headset is priced at 75 US dollars, and the rate today is 1 Canadian dollar = 0.75 US dollars. How many Canadian dollars does it cost?',
          100,
          [
            'Divide by the rate to go back: 75 ÷ 0.75.',
            '75 ÷ 0.75 = 100.',
            'The headset costs 100 Canadian dollars.',
          ],
          'Divide by the rate to change back.',
        ),
        x.wp(
          'Using the rate of 0.75, how many US dollars is 120 Canadian dollars?',
          90,
          [
            'Multiply by the rate: 120 × 0.75.',
            '120 × 0.75 = 90.',
            'That is 90 US dollars.',
          ],
          'Multiply by the exchange rate.',
        ),
        x.wp(
          'A gift card holds 45 US dollars. At the rate of 0.75 US dollars per Canadian dollar, how many Canadian dollars is it worth?',
          60,
          [
            'Divide by the rate to go back: 45 ÷ 0.75.',
            '45 ÷ 0.75 = 60.',
            'The card is worth 60 Canadian dollars.',
          ],
          'Divide by the rate to change back.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Interest on savings and loans');
    sets.add(x.set(
      'The Youth Savings Account',
      'Two siblings keep their savings in a youth account that pays simple interest, and their older cousin explains what a loan really costs. Simple interest is principal times rate times time.',
      [
        x.wp(
          'A sibling saves \$500 at 4 percent simple interest per year for 2 years. How much interest is earned?',
          40,
          [
            'Use I = P × r × t: 500 × 0.04 × 2.',
            '500 × 0.04 = 20 per year, and 20 × 2 = 40.',
            'The interest earned is 40 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'Another sibling saves \$1,000 at 3 percent simple interest for 1 year. How much interest is earned?',
          30,
          [
            'Use I = P × r × t: 1000 × 0.03 × 1.',
            '1000 × 0.03 = 30.',
            'The interest earned is 30 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A loan of \$800 charges 5 percent simple interest per year for 3 years. How much interest does the loan cost?',
          120,
          [
            'Use I = P × r × t: 800 × 0.05 × 3.',
            '800 × 0.05 = 40 per year, and 40 × 3 = 120.',
            'The loan costs 120 dollars in interest.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A saver puts \$250 away at 6 percent simple interest for 4 years. How much interest is earned?',
          60,
          [
            'Use I = P × r × t: 250 × 0.06 × 4.',
            '250 × 0.06 = 15 per year, and 15 × 4 = 60.',
            'The interest earned is 60 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A saver deposits \$2,000 at 2.5 percent simple interest for 2 years. What is the total amount in the account at the end?',
          2100,
          [
            'Interest: 2000 × 0.025 × 2 = 100.',
            'Add the interest to the principal: 2000 + 100 = 2100.',
            'The account holds 2100 dollars at the end.',
          ],
          'Find the interest, then add it to the starting amount.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Exchange rates, Canadian to US');
    sets.add(x.set(
      'Day Trip Across the Border',
      'A family drives to Ogdensburg for a day of shopping, where 1 Canadian dollar is worth 0.75 US dollars all day. Every price tag needs the same conversion.',
      [
        x.wp(
          'The family changes 80 Canadian dollars at the rate of 0.75. How many US dollars do they get?',
          60,
          [
            'Multiply by the rate: 80 × 0.75.',
            '80 × 0.75 = 60.',
            'They get 60 US dollars.',
          ],
          'Multiply Canadian dollars by the rate.',
        ),
        x.wp(
          'A jacket is bought with 240 Canadian dollars worth of spending money. At the rate of 0.75, how many US dollars is that?',
          180,
          [
            'Multiply by the rate: 240 × 0.75.',
            '240 × 0.75 = 180.',
            'That is 180 US dollars.',
          ],
          'Multiply Canadian dollars by the rate.',
        ),
        x.wp(
          'Snacks cost the family 36 Canadian dollars in travel money. At the rate of 0.75, how many US dollars is that?',
          27,
          [
            'Multiply by the rate: 36 × 0.75.',
            '36 × 0.75 = 27.',
            'That is 27 US dollars.',
          ],
          'Multiply Canadian dollars by the rate.',
        ),
        x.wp(
          'The family budget for the trip is 500 Canadian dollars. At the rate of 0.75, how many US dollars is the budget?',
          375,
          [
            'Multiply by the rate: 500 × 0.75.',
            '500 × 0.75 = 375.',
            'The budget is 375 US dollars.',
          ],
          'Multiply Canadian dollars by the rate.',
        ),
        x.wp(
          'A board game is priced so that 64 Canadian dollars covers it. At the rate of 0.75, what is its price in US dollars?',
          48,
          [
            'Multiply by the rate: 64 × 0.75.',
            '64 × 0.75 = 48.',
            'The price is 48 US dollars.',
          ],
          'Multiply Canadian dollars by the rate.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Budgets for savings goals');
    sets.add(x.set(
      'Saving for a Bike',
      'Maya is saving for a bike she found at a shop in Carleton Place. A budget turns the big goal into a small weekly amount: divide the goal by the number of weeks.',
      [
        x.wp(
          'The bike costs \$480 and Maya has 12 weeks to save. How much must she set aside each week?',
          40,
          [
            'Divide the goal by the weeks: 480 ÷ 12.',
            '480 ÷ 12 = 40.',
            'She must set aside 40 dollars each week.',
          ],
          'Divide the goal by the number of weeks.',
        ),
        x.wp(
          'A helmet and lock cost \$350 in total. Maya saves \$25 each week. How many weeks will she need?',
          14,
          [
            'Divide the goal by the weekly saving: 350 ÷ 25.',
            '350 ÷ 25 = 14.',
            'She will need 14 weeks.',
          ],
          'Divide the goal by the weekly amount.',
        ),
        x.wp(
          'A bigger goal of \$900 is spread over 6 months. How much is that per month?',
          150,
          [
            'Divide the goal by the months: 900 ÷ 6.',
            '900 ÷ 6 = 150.',
            'That is 150 dollars per month.',
          ],
          'Divide the goal by the number of months.',
        ),
        x.wp(
          'Maya already has \$135 toward the \$600 bike package, with 15 weeks left. How much more must she save each week?',
          31,
          [
            'Amount still needed: 600 $minus 135 = 465.',
            'Divide by the weeks left: 465 ÷ 15 = 31.',
            'She must save 31 dollars each week.',
          ],
          'Subtract what she has, then divide.',
        ),
        x.wp(
          'A goal is \$240 for a bike tune up kit and gear. Maya saves \$30 a week for 5 weeks. How much of the goal is left after 5 weeks?',
          90,
          [
            'Saved so far: 30 × 5 = 150.',
            'Subtract from the goal: 240 $minus 150 = 90.',
            '90 dollars of the goal is left.',
          ],
          'Multiply the weekly saving first, then subtract.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Comparing loan rates');
    sets.add(x.set(
      'Two Loan Offers for a Used Bike',
      'A family compares two loan offers to buy a used bike and a small trailer. The offers charge different rates for different lengths of time, so the only fair comparison is the total interest each one costs.',
      [
        x.wp(
          'Offer A lends \$1,000 at 5 percent simple interest per year for 2 years. How much interest does Offer A cost?',
          100,
          [
            'Use I = P × r × t: 1000 × 0.05 × 2.',
            '1000 × 0.05 = 50 per year, and 50 × 2 = 100.',
            'Offer A costs 100 dollars in interest.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'Offer B lends \$1,000 at 4 percent simple interest per year for 3 years. How much interest does Offer B cost?',
          120,
          [
            'Use I = P × r × t: 1000 × 0.04 × 3.',
            '1000 × 0.04 = 40 per year, and 40 × 3 = 120.',
            'Offer B costs 120 dollars in interest.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'Offer A costs \$100 in interest and Offer B costs \$120 in interest. How much more does Offer B cost?',
          20,
          [
            'Subtract the two interest amounts: 120 $minus 100.',
            '120 $minus 100 = 20.',
            'Offer B costs 20 dollars more.',
          ],
          'Compare the total interest, not just the rate.',
        ),
        x.wp(
          'With Offer A, the family borrows \$1,000 and pays \$100 in interest. How much do they repay in total?',
          1100,
          [
            'Add the interest to the amount borrowed: 1000 + 100.',
            '1000 + 100 = 1100.',
            'They repay 1100 dollars in total.',
          ],
          'Total repaid is principal plus interest.',
        ),
        x.wp(
          'A third offer lends \$600 at 4 percent simple interest for 1 year. How much interest does it cost?',
          24,
          [
            'Use I = P × r × t: 600 × 0.04 × 1.',
            '600 × 0.04 = 24.',
            'The third offer costs 24 dollars in interest.',
          ],
          'Principal times rate times time.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Multiplying 4 digit numbers');
    sets.add(x.set(
      'Steps, Minutes, and Streaming Totals',
      'A fitness challenge app multiplies big daily counts across days and weeks. Four digit numbers times a one digit number break into parts by place value, and the parts add back together.',
      [
        x.wp(
          'A walker takes 1,234 steps on each of 3 laps of the track. How many steps is that in all?',
          3702,
          [
            'Multiply by parts: 1000 × 3 = 3000, 200 × 3 = 600, 30 × 3 = 90, 4 × 3 = 12.',
            'Add the parts: 3000 + 600 + 90 + 12 = 3702.',
            'The walker takes 3702 steps in all.',
          ],
          'Multiply each place value part, then add.',
        ),
        x.wp(
          'A streaming log shows 2,505 minutes watched in each of 4 weeks. How many minutes is that in all?',
          10020,
          [
            'Multiply by parts: 2000 × 4 = 8000, 500 × 4 = 2000, 5 × 4 = 20.',
            'Add the parts: 8000 + 2000 + 20 = 10020.',
            'The log shows 10020 minutes in all.',
          ],
          'Multiply each place value part, then add.',
        ),
        x.wp(
          'A game awards 1,111 points per level across 6 levels. How many points is that in all?',
          6666,
          [
            'Multiply by parts: 1000 × 6 = 6000, 100 × 6 = 600, 10 × 6 = 60, 1 × 6 = 6.',
            'Add the parts: 6000 + 600 + 60 + 6 = 6666.',
            'The game awards 6666 points in all.',
          ],
          'Multiply each place value part, then add.',
        ),
        x.wp(
          'A cyclist rides 3,042 metres on each of 5 training days. How many metres is that in all?',
          15210,
          [
            'Multiply by parts: 3000 × 5 = 15000, 40 × 5 = 200, 2 × 5 = 10.',
            'Add the parts: 15000 + 200 + 10 = 15210.',
            'The cyclist rides 15210 metres in all.',
          ],
          'Multiply each place value part, then add.',
        ),
        x.wp(
          'A reading challenge logs 2,213 pages per team across 3 teams. How many pages is that in all?',
          6639,
          [
            'Multiply by parts: 2000 × 3 = 6000, 200 × 3 = 600, 10 × 3 = 30, 3 × 3 = 9.',
            'Add the parts: 6000 + 600 + 30 + 9 = 6639.',
            'The teams log 6639 pages in all.',
          ],
          'Multiply each place value part, then add.',
        ),
      ],
    ));
  }

  return sets;
}

final List<ScenarioSet> juniorScenarios = [
  ..._junior7a(),
  ..._junior7b(),
  ..._junior7c(),
  ..._junior7d(),
  ..._junior8(),
  ..._junior8b(),
  ..._junior9(),
  ..._junior9b(),
];

List<ScenarioSet> _junior8() {
  var c = 0;
  String nid() => 'scn_junior_g8_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.eight, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.number, 'Multiplying and dividing integers');
    sets.add(x.set(
      'Submarine Game Depths',
      'A submarine game tracks depth and score with integers. Diving below the surface is negative, penalties multiply across rounds, and totals split evenly among crew stations. The sign rules run every calculation.',
      [
        x.wp(
          'Each round the sub loses 7 depth points, written as ${_n(-7)}, and it plays 5 rounds. What is the total change?',
          -35,
          [
            'Multiply: ${_n(-7)} × 5.',
            '7 × 5 = 35, and the signs are different, so the answer is negative.',
            'The total change is ${_n(-35)} points.',
          ],
          'Different signs give a negative answer.',
        ),
        x.wp(
          'A score of 48 points is divided by a ${_n(-6)} round factor in the game log, written as 48 ÷ ${_n(-6)}. What is the result?',
          -8,
          [
            'Divide the numbers: 48 ÷ 6 = 8.',
            'The signs are different, so the answer is negative.',
            '48 ÷ ${_n(-6)} = ${_n(-8)}.',
          ],
          'Different signs give a negative answer.',
        ),
        x.wp(
          'Two shields each cancel a 9 point penalty across 4 rounds, written as ${_n(-9)} × ${_n(-4)} for the blocked total in the log. What is the value?',
          36,
          [
            'Multiply the numbers: 9 × 4 = 36.',
            'The signs are the same, so the answer is positive.',
            '${_n(-9)} × ${_n(-4)} = 36.',
          ],
          'Same signs give a positive answer.',
        ),
        x.wp(
          'The game log sizes each dive stage by dividing the depth ${_n(-72)} metres by a factor of ${_n(-8)}, written as ${_n(-72)} ÷ ${_n(-8)}. What is the result?',
          9,
          [
            'Divide the numbers: 72 ÷ 8 = 9.',
            'The signs are the same, so the answer is positive.',
            '${_n(-72)} ÷ ${_n(-8)} = 9.',
          ],
          'Same signs give a positive answer.',
        ),
        x.wp(
          'A penalty of 12 points per storm hits for 3 storms, written as ${_n(-12)} × 3. What is the total change?',
          -36,
          [
            'Multiply the numbers: 12 × 3 = 36.',
            'The signs are different, so the answer is negative.',
            'The total change is ${_n(-36)} points.',
          ],
          'Different signs give a negative answer.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Fraction operations review');
    sets.add(x.set(
      'Trail Mix for the Camping Trip',
      'Friends mix trail mix for a camping trip in Gatineau Park. Every ingredient is measured in fractions of a cup, and the recipe needs adding, subtracting, multiplying, and dividing fractions in one afternoon.',
      [
        x.mc(
          'The recipe adds 1/3 cup of raisins and 1/4 cup of cranberries. How many cups of dried fruit is that?',
          7 / 12,
          '7/12',
          strOptions('7/12', ['2/7', '1/6', '5/12'], 'tm1'),
          [
            'Match the bottoms: 1/3 = 4/12 and 1/4 = 3/12.',
            'Add the tops: 4/12 + 3/12 = 7/12.',
            'The recipe has 7/12 cup of dried fruit.',
          ],
          'Twelfths work for both fractions.',
        ),
        x.mc(
          'A bag holds 5/6 cup of nuts and 1/2 cup is poured into a bowl. How much is left in the bag?',
          1 / 3,
          '1/3',
          strOptions('1/3', ['2/3', '1/6', '4/6'], 'tm2'),
          [
            'Match the bottoms: 1/2 = 3/6.',
            'Subtract: 5/6 $minus 3/6 = 2/6.',
            'Simplify: 2/6 = 1/3 cup left in the bag.',
          ],
          'Sixths work for both fractions.',
        ),
        x.mc(
          'One full batch of the recipe uses 2/5 cup of oats. The group makes a part batch that is 3/4 of the full size. How many cups of oats are used?',
          3 / 10,
          '3/10',
          strOptions('3/10', ['5/20', '5/9', '1/2'], 'tm3'),
          [
            'Multiply: 2/5 × 3/4. Tops: 2 × 3 = 6.',
            'Bottoms: 5 × 4 = 20, giving 6/20.',
            'Simplify 6/20 by dividing by 2: the group uses 3/10 cup of oats.',
          ],
          'Multiply, then simplify.',
        ),
        x.mc(
          'A jar holds 3/4 cup of honey. Each campfire serving uses 1/8 cup. How many servings are in the jar?',
          6,
          '6',
          strOptions('6', ['3', '4', '8'], 'tm4'),
          [
            'Divide: 3/4 ÷ 1/8. Flip and multiply: 3/4 × 8/1.',
            '3 × 8 = 24 and 4 × 1 = 4, so 24/4 = 6.',
            'The jar holds 6 servings.',
          ],
          'Flip the second fraction and multiply.',
        ),
        x.mc(
          'The full recipe needs 1 1/2 cups of flour plus 2/3 cup of cocoa. How many cups is that in all?',
          13 / 6,
          '2 1/6',
          strOptions('2 1/6', ['2 1/3', '1 5/6', '3 1/6'], 'tm5'),
          [
            'Write 1 1/2 as 3/2 and match bottoms: 3/2 = 9/6 and 2/3 = 4/6.',
            'Add: 9/6 + 4/6 = 13/6.',
            'As a mixed number, that is 2 1/6 cups in all.',
          ],
          'Match the bottoms at sixths.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Percent and percent change');
    sets.add(x.set(
      'Shoe Sale and Team Growth',
      'A shoe store in Kanata runs a sale while a community soccer league counts its players. Percents describe both the markdowns and the growth, and percent change always compares the change to the starting amount.',
      [
        x.wp(
          'A team grew from 80 players to 100 players. What is the percent increase?',
          25,
          [
            'The change is 100 $minus 80 = 20.',
            'Divide the change by the start: 20 ÷ 80 = 0.25.',
            'Multiply by 100: the percent increase is 25 percent.',
          ],
          'Divide the change by the starting amount.',
        ),
        x.wp(
          'A jacket drops from \$50 to \$40. What is the percent decrease?',
          20,
          [
            'The change is 50 $minus 40 = 10.',
            'Divide the change by the start: 10 ÷ 50 = 0.20.',
            'Multiply by 100: the percent decrease is 20 percent.',
          ],
          'Divide the change by the starting amount.',
        ),
        x.wp(
          'Shoes cost \$240 and the sale takes 25 percent off the price in savings. How many dollars are saved?',
          60,
          [
            'Take 25 percent of 240: 0.25 × 240.',
            '0.25 × 240 = 60.',
            'The sale saves 60 dollars.',
          ],
          'Multiply the price by the percent as a decimal.',
        ),
        x.wp(
          'A bike lock priced at \$160 goes up by 10 percent. What is the new price?',
          176,
          [
            'Find 10 percent of 160: 0.10 × 160 = 16.',
            'Add it on: 160 + 16 = 176.',
            'The new price is 176 dollars.',
          ],
          'Work out the percent, then add it on.',
        ),
        x.wp(
          'A runner improves from 30 laps a week to 45 laps a week. What is the percent increase?',
          50,
          [
            'The change is 45 $minus 30 = 15.',
            'Divide the change by the start: 15 ÷ 30 = 0.5.',
            'Multiply by 100: the percent increase is 50 percent.',
          ],
          'Divide the change by the starting amount.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Rates ratios and proportions');
    sets.add(x.set(
      'The Cycling Trip',
      'A family cycles the rail trail from Carleton Place toward Ottawa. Speeds are rates, snack mixes are ratios, and the map scale is a proportion waiting to be solved.',
      [
        x.wp(
          'The family rides 120 kilometres in 4 hours at a steady pace. What is the unit rate in kilometres per hour?',
          30,
          [
            'Divide the distance by the time: 120 ÷ 4.',
            '120 ÷ 4 = 30.',
            'The unit rate is 30 kilometres per hour.',
          ],
          'A unit rate divides down to one hour.',
        ),
        x.wp(
          'A snack mix uses juice concentrate and water in the proportion x/5 = 12/3, where x is the cups of concentrate for 5 cups of water scaled from the recipe. What is x?',
          20,
          [
            'Simplify the known ratio: 12/3 = 4.',
            'So x/5 = 4, and x = 4 × 5 = 20.',
            'x is 20 cups.',
          ],
          'Cross multiply or simplify the known ratio first.',
        ),
        x.wp(
          'A rider completes 3 laps in 45 minutes at a steady pace. How many minutes does one lap take?',
          15,
          [
            'Divide the time by the laps: 45 ÷ 3.',
            '45 ÷ 3 = 15.',
            'One lap takes 15 minutes.',
          ],
          'A unit rate divides down to one lap.',
        ),
        x.wp(
          'On the trail map, 4 centimetres stands for 100 kilometres. A section measures 7 centimetres. How many kilometres is the section?',
          175,
          [
            'Find the unit scale: 100 ÷ 4 = 25 kilometres per centimetre.',
            'Multiply: 7 × 25 = 175.',
            'The section is 175 kilometres.',
          ],
          'Find what one centimetre stands for first.',
        ),
        x.wp(
          'Five energy bars cost \$7.50 at the trailhead store. What is the cost of one bar?',
          1.5,
          [
            'Divide the total cost by the count: 7.50 ÷ 5.',
            '7.50 ÷ 5 = 1.5.',
            'One bar costs 1.5 dollars.',
          ],
          'Divide the total by the number of bars.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Exponents and square roots');
    sets.add(x.set(
      'Pixel Grids and Power Scores',
      'A coding club builds pixel art on square grids and writes power scores for a game jam. Exponents and square roots describe every grid and every score.',
      [
        x.wp(
          'A game score is 5 to the power of 3. What is the score?',
          125,
          [
            'Multiply three fives: 5 × 5 × 5.',
            '5 × 5 = 25, and 25 × 5 = 125.',
            'The score is 125.',
          ],
          'The exponent counts the fives.',
        ),
        x.wp(
          'A square pixel grid has 169 pixels. How many pixels run along one side?',
          13,
          [
            'Find the number that multiplies by itself to give 169.',
            '13 × 13 = 169.',
            'One side has 13 pixels.',
          ],
          'A square root undoes squaring.',
        ),
        x.wp(
          'A combo counter shows 2 to the power of 6. What is the value?',
          64,
          [
            'Multiply six twos: 2 × 2 × 2 × 2 × 2 × 2.',
            'Doubling six times from 1 gives 64.',
            '2 to the power of 6 is 64.',
          ],
          'The exponent counts the twos.',
        ),
        x.wp(
          'A scoreboard shows 10 to the power of 4 points for a jackpot. What is the value?',
          10000,
          [
            'Multiply four tens: 10 × 10 × 10 × 10.',
            'Each ten adds a zero: 10,000.',
            '10 to the power of 4 is 10000.',
          ],
          'Powers of ten add zeros.',
        ),
        x.wp(
          'A square game board has 256 squares. How many squares run along one edge?',
          16,
          [
            'Find the number that multiplies by itself to give 256.',
            '16 × 16 = 256.',
            'One edge has 16 squares.',
          ],
          'A square root undoes squaring.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Scientific notation');
    sets.add(x.set(
      'Distances in the Solar System Show',
      'A science centre show in Sudbury flashes huge distances and tiny measurements on the dome screen. Scientific notation writes them in a short form: a coefficient between 1 and 10 times a power of ten.',
      [
        x.wp(
          'A distance is written as 4.5 × 10³ kilometres. What is it in standard form?',
          4500,
          [
            'The power of 3 moves the decimal point 3 places right.',
            '4.5 becomes 4500.',
            'The distance is 4500 kilometres.',
          ],
          'The exponent counts the decimal moves.',
        ),
        x.wp(
          'A crowd count is written as 3.2 × 10⁵ people. What is it in standard form?',
          320000,
          [
            'The power of 5 moves the decimal point 5 places right.',
            '3.2 becomes 320,000.',
            'The count is 320000 people.',
          ],
          'The exponent counts the decimal moves.',
        ),
        x.wp(
          'A tiny measurement is written as 6 × 10⁻² metres, using the minus sign in the exponent. What is it as a decimal?',
          0.06,
          [
            'A negative power moves the decimal point left.',
            '6 moves 2 places left to become 0.06.',
            'The measurement is 0.06 metres.',
          ],
          'A negative exponent moves the decimal left.',
        ),
        x.wp(
          'The number 7,800 is written in scientific notation as a coefficient times 10³. What is the coefficient?',
          7.8,
          [
            'Move the decimal point 3 places left to land between 1 and 10.',
            '7,800 becomes 7.8.',
            'The coefficient is 7.8.',
          ],
          'The coefficient sits between 1 and 10.',
        ),
        x.wp(
          'A star distance is written as 2.05 × 10⁴ kilometres. What is it in standard form?',
          20500,
          [
            'The power of 4 moves the decimal point 4 places right.',
            '2.05 becomes 20,500.',
            'The distance is 20500 kilometres.',
          ],
          'The exponent counts the decimal moves.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Solving multi step equations');
    sets.add(x.set(
      'Transit Pass Puzzles',
      'A group of friends loads transit passes in Ottawa and the balances follow equations. Each balance takes more than one step to undo: clear the adding or subtracting first, then the multiplying or dividing.',
      [
        x.wp(
          'A pass balance follows 3x + 7 = 25, where x is the value of one ride credit in the puzzle. What is x?',
          6,
          [
            'Subtract 7 from both sides: 3x = 18.',
            'Divide by 3: x = 6.',
            'x is 6.',
          ],
          'Undo the adding first, then the multiplying.',
        ),
        x.wp(
          'A gift card follows 5x $minus 9 = 31, where x is the number of dollars per game token. What is x?',
          8,
          [
            'Add 9 to both sides: 5x = 40.',
            'Divide by 5: x = 8.',
            'x is 8.',
          ],
          'Undo the subtracting first, then the multiplying.',
        ),
        x.wp(
          'A snack tab follows x ÷ 4 + 3 = 8, where x is the starting tab in dollars. What is x?',
          20,
          [
            'Subtract 3 from both sides: x ÷ 4 = 5.',
            'Multiply by 4: x = 20.',
            'x is 20 dollars.',
          ],
          'Undo the adding first, then the dividing.',
        ),
        x.wp(
          'Two plan prices follow 4x + 3 = 2x + 17, where x is the number of months. What is x?',
          7,
          [
            'Subtract 2x from both sides: 2x + 3 = 17.',
            'Subtract 3: 2x = 14. Divide by 2: x = 7.',
            'x is 7 months.',
          ],
          'Collect the x terms before undoing.',
        ),
        x.wp(
          'A locker rental follows 2(x $minus 3) = 14, where x is the daily rate code. What is x?',
          10,
          [
            'Divide both sides by 2: x $minus 3 = 7.',
            'Add 3 to both sides: x = 10.',
            'x is 10.',
          ],
          'Undo the multiplying before the subtracting.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Solving simple inequalities');
    sets.add(x.set(
      'Ride Limits and Height Signs',
      'Fairground rides post limit signs: minimum heights, maximum weights, and age boundaries. Each sign is an inequality, and the riders who qualify are the whole numbers on the correct side of the boundary.',
      [
        x.wp(
          'A ride requires 3x > 24 centimetres of height points, where x is the number of height blocks a rider has. What is the smallest whole number of blocks that qualifies?',
          9,
          [
            'Solve: 3x > 24, so x > 8.',
            'The boundary itself does not count for a strict sign.',
            'The smallest whole number is 9 blocks.',
          ],
          'Solve like an equation, then step past the boundary.',
        ),
        x.wp(
          'A raft allows x + 5 ≤ 12 kilograms of gear per rider in the puzzle scale. What is the greatest whole number for x?',
          7,
          [
            'Solve: x + 5 ≤ 12, so x ≤ 7.',
            'The boundary counts for this sign.',
            'The greatest whole number for x is 7.',
          ],
          'Solve like an equation.',
        ),
        x.wp(
          'A game booth requires 2x $minus 3 < 11 points to win, where x is the number of rings landed. What is the greatest whole number of rings that still wins under the sign as written?',
          6,
          [
            'Solve: 2x $minus 3 < 11, so 2x < 14 and x < 7.',
            'The greatest whole number below 7 is 6.',
            'The greatest whole number is 6 rings.',
          ],
          'Solve like an equation, then step below the boundary.',
        ),
        x.wp(
          'A climbing wall requires x $minus 7 ≥ 4 training sessions before the big wall, where x is total sessions. What is the smallest whole number for x?',
          11,
          [
            'Solve: x $minus 7 ≥ 4, so x ≥ 11.',
            'The boundary counts for this sign.',
            'The smallest whole number for x is 11.',
          ],
          'Solve like an equation.',
        ),
        x.wp(
          'A ski rental deal needs 4x ≥ 30 points for a discount, where x is the number of visits. What is the smallest whole number of visits that earns the discount?',
          8,
          [
            'Solve: 4x ≥ 30, so x ≥ 7.5.',
            'Visits are whole, so round up to the next whole number.',
            'The smallest whole number is 8 visits.',
          ],
          'A fractional boundary means rounding up to qualify.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Slope from two points');
    sets.add(x.set(
      'Hills on the Bike Route',
      'A cycling app records two points on every hill: where the climb starts and where it tops out. The slope between them, change in height over change in distance, says how steep the ride feels.',
      [
        x.wp(
          'A hill goes from the point (0, 2) to (4, 10), where the second number is height. What is the slope?',
          2,
          [
            'Change in y: 10 $minus 2 = 8.',
            'Change in x: 4 $minus 0 = 4. Slope = 8 ÷ 4 = 2.',
            'The slope is 2.',
          ],
          'Slope is change in y over change in x.',
        ),
        x.wp(
          'A steeper hill goes from (1, 3) to (5, 15). What is the slope?',
          3,
          [
            'Change in y: 15 $minus 3 = 12.',
            'Change in x: 5 $minus 1 = 4. Slope = 12 ÷ 4 = 3.',
            'The slope is 3.',
          ],
          'Slope is change in y over change in x.',
        ),
        x.wp(
          'A downhill stretch goes from (2, 8) to (6, 4). What is the slope?',
          -1,
          [
            'Change in y: 4 $minus 8 = ${_n(-4)}.',
            'Change in x: 6 $minus 2 = 4. Slope = ${_n(-4)} ÷ 4 = ${_n(-1)}.',
            'The slope is ${_n(-1)}.',
          ],
          'A falling line has a negative slope.',
        ),
        x.wp(
          'A ramp climbs from (0, 0) to (3, 12). What is the slope?',
          4,
          [
            'Change in y: 12 $minus 0 = 12.',
            'Change in x: 3 $minus 0 = 3. Slope = 12 ÷ 3 = 4.',
            'The slope is 4.',
          ],
          'Slope is change in y over change in x.',
        ),
        x.wp(
          'A flat boardwalk goes from (5, 20) to (10, 20). What is the slope?',
          0,
          [
            'Change in y: 20 $minus 20 = 0.',
            'Slope = 0 ÷ 5 = 0.',
            'The slope is 0.',
          ],
          'No height change means a slope of zero.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Equation from a table');
    sets.add(x.set(
      'The Ride Pass Table',
      'A fair ride pass table shows the total cost for different numbers of rides. The cost grows by the same amount each ride, so the table hides an equation: a starting value plus a per ride charge.',
      [
        x.wp(
          'A pass follows y = 3x + 2, where x is rides and y is total cost in dollars. What is the cost of 6 rides?',
          20,
          [
            'Substitute x = 6: y = 3 × 6 + 2.',
            '3 × 6 = 18, and 18 + 2 = 20.',
            'Six rides cost 20 dollars.',
          ],
          'Substitute the value into the equation.',
        ),
        x.wp(
          'A table shows costs growing by 4 dollars every ride: 9, 13, 17, 21. What number multiplies x in the equation?',
          4,
          [
            'The growth from one row to the next is 13 $minus 9 = 4.',
            'That steady growth is the multiplier of x.',
            'The multiplier is 4.',
          ],
          'The multiplier is the steady growth per step.',
        ),
        x.wp(
          'A table starts at x = 1 with y = 9, and y grows by 3 each step. What is the starting value, the value of y when x is 0?',
          6,
          [
            'Step back one row from x = 1: subtract the growth of 3.',
            '9 $minus 3 = 6.',
            'The starting value is 6.',
          ],
          'Step back one growth from the first row.',
        ),
        x.wp(
          'A snack pass follows y = 5x $minus 1. What is the value of y when x is 4?',
          19,
          [
            'Substitute x = 4: y = 5 × 4 $minus 1.',
            '5 × 4 = 20, and 20 $minus 1 = 19.',
            'y is 19.',
          ],
          'Substitute the value into the equation.',
        ),
        x.wp(
          'A transit table follows y = 2x + 9. What is the starting value, the value of y when x is 0?',
          9,
          [
            'When x is 0, the term 2x is 0.',
            'Only the constant remains: y = 9.',
            'The starting value is 9.',
          ],
          'Set x to 0 and see what remains.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Coding and patterns');
    sets.add(x.set(
      'Loops in the Game Code',
      'A student codes a small game where loops repeat instructions: add points every loop, grow a garden row by row, shrink a countdown. The total after any number of loops is a pattern, and patterns can be jumped to directly.',
      [
        x.wp(
          'A loop adds 7 points each time and runs 6 times, starting from a score of 5. What is the final score?',
          47,
          [
            'Total added: 7 × 6 = 42.',
            'Add the starting score: 5 + 42 = 47.',
            'The final score is 47.',
          ],
          'Multiply the loop gain by the number of loops.',
        ),
        x.wp(
          'A pattern in the game doubles each level: 3, 6, 12, 24, and so on. What is the 6th term?',
          96,
          [
            'Keep doubling: 3, 6, 12, 24, 48.',
            'The 6th term is 48 × 2 = 96.',
            'The 6th term is 96.',
          ],
          'Follow the multiplying rule term by term.',
        ),
        x.wp(
          'A planting loop adds 15 seeds each run and runs 8 times from an empty garden. How many seeds are planted?',
          120,
          [
            'Multiply the loop gain by the runs: 15 × 8.',
            '15 × 8 = 120.',
            'The loop plants 120 seeds.',
          ],
          'Multiply the loop gain by the number of loops.',
        ),
        x.wp(
          'A countdown pattern in the code goes 100, 92, 84, and continues by the same change. What is the next term?',
          76,
          [
            'The change each step is 92 $minus 100 = ${_n(-8)}.',
            'Apply it again: 84 $minus 8 = 76.',
            'The next term is 76.',
          ],
          'Find the change from one term to the next.',
        ),
        x.wp(
          'A scoring loop earns 4 points per loop and runs 13 times from zero. What is the score?',
          52,
          [
            'Multiply the loop gain by the runs: 4 × 13.',
            '4 × 13 = 52.',
            'The score is 52 points.',
          ],
          'Multiply the loop gain by the number of loops.',
        ),
      ],
    ));
  }

  return sets;
}

List<ScenarioSet> _junior8b() {
  var c = 55;
  String nid() => 'scn_junior_g8_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.eight, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.data, 'Mean median and mode');
    sets.add(x.set(
      'Basketball Practice Stats',
      'A basketball team in Orleans tracks practice scores on a clipboard. The coach talks about the mean, the median, the mode, and the range to describe a whole week of shooting in four numbers.',
      [
        x.wp(
          'Five players score 12, 15, 18, 20, and 25 points in a drill. What is the mean score?',
          18,
          [
            'Add the scores: 12 + 15 + 18 + 20 + 25 = 90.',
            'Divide by the count: 90 ÷ 5 = 18.',
            'The mean score is 18.',
          ],
          'Add them all, then divide by how many there are.',
        ),
        x.wp(
          'A set of lap times in the puzzle log reads 7, 3, 9, 5, 11 seconds in order of size after sorting. What is the median?',
          7,
          [
            'Sort the values: 3, 5, 7, 9, 11.',
            'The middle value of five is the third one.',
            'The median is 7.',
          ],
          'Sort first, then take the middle value.',
        ),
        x.wp(
          'Jersey numbers drawn in a drill read 4, 6, 4, 8, 4, 9. What is the mode?',
          4,
          [
            'Count each value: 4 appears three times, more than any other.',
            'The most frequent value is the mode.',
            'The mode is 4.',
          ],
          'The mode is the value that appears most often.',
        ),
        x.wp(
          'The highest practice score is 23 and the lowest is 6. What is the range?',
          17,
          [
            'Subtract the least from the greatest: 23 $minus 6.',
            '23 $minus 6 = 17.',
            'The range is 17.',
          ],
          'Range is greatest minus least.',
        ),
        x.wp(
          'Four quiz scores for a team study session are 80, 90, 70, and 100. What is the mean?',
          85,
          [
            'Add the scores: 80 + 90 + 70 + 100 = 340.',
            'Divide by the count: 340 ÷ 4 = 85.',
            'The mean is 85.',
          ],
          'Add them all, then divide by how many there are.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Probability of independent and dependent events');
    sets.add(x.set(
      'Card Draws at Games Night',
      'A games night table has a bag of 10 marbles, 3 of them red. Sometimes a drawn marble goes back, and sometimes it stays out. That one choice decides whether the events are independent or dependent.',
      [
        x.mc(
          'A marble is drawn and put back, then drawn again. What is the probability of red both times?',
          9 / 100,
          '9/100',
          strOptions('9/100', ['3/10', '6/100', '9/10'], 'cd1'),
          [
            'With the marble put back, each draw has a 3/10 chance of red.',
            'Multiply: 3/10 × 3/10 = 9/100.',
            'The probability of red both times is 9/100.',
          ],
          'Putting it back keeps the chances the same.',
        ),
        x.mc(
          'A marble is drawn and kept out, then a second is drawn. What is the probability of red both times?',
          1 / 15,
          '1/15',
          strOptions('1/15', ['9/100', '1/10', '2/9'], 'cd2'),
          [
            'First draw: 3/10. With one red gone, 2 red remain out of 9.',
            'Multiply: 3/10 × 2/9 = 6/90.',
            'Simplify: the probability is 1/15.',
          ],
          'Keeping it out changes the second chance.',
        ),
        x.mc(
          'A coin is flipped twice at the table. What is the probability of tails both times?',
          1 / 4,
          '1/4',
          strOptions('1/4', ['1/2', '1/8', '3/4'], 'cd3'),
          [
            'Each flip has a 1/2 chance of tails, and flips never affect each other.',
            'Multiply: 1/2 × 1/2 = 1/4.',
            'The probability of tails both times is 1/4.',
          ],
          'Flips are always independent.',
        ),
        x.mc(
          'A mini deck of 12 cards holds 2 jokers. Two cards are drawn without putting the first back. What is the probability of jokers both times?',
          1 / 66,
          '1/66',
          strOptions('1/66', ['1/36', '2/12', '1/33'], 'cd4'),
          [
            'First draw: 2/12. With one joker gone, 1 joker remains out of 11.',
            'Multiply: 2/12 × 1/11 = 2/132.',
            'Simplify: the probability is 1/66.',
          ],
          'Keeping it out changes the second chance.',
        ),
        x.mc(
          'A spinner with 4 equal sections is spun, and a second spinner with 3 equal sections is spun. What is the probability of landing on the star section of both?',
          1 / 12,
          '1/12',
          strOptions('1/12', ['1/7', '2/7', '1/4'], 'cd5'),
          [
            'The chances are 1/4 and 1/3, and spinners never affect each other.',
            'Multiply: 1/4 × 1/3 = 1/12.',
            'The probability is 1/12.',
          ],
          'Spins are always independent.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Reading scatter plots');
    sets.add(x.set(
      'Practice Hours and Quiz Scores',
      'A class plots practice hours against quiz scores on a scatter plot. The five points are (1, 2), (2, 3), (3, 5), (4, 5), and (5, 8), where the first number is hours and the second is the score. Reading the plot means matching pairs and counting points.',
      [
        x.wp(
          'On the class scatter plot, how many points have a score of 5?',
          2,
          [
            'Look for points with second number 5: (3, 5) and (4, 5).',
            'Count them: 2 points.',
            '2 points have a score of 5.',
          ],
          'The score is the second number of each pair.',
        ),
        x.wp(
          'On the same plot, what score matches 3 hours of practice?',
          5,
          [
            'Find the point with first number 3: (3, 5).',
            'Its second number is the score.',
            'The score for 3 hours is 5.',
          ],
          'Match the first number, then read the second.',
        ),
        x.wp(
          'On the same plot, what is the highest score shown?',
          8,
          [
            'The second numbers are 2, 3, 5, 5, and 8.',
            'The greatest of them is 8.',
            'The highest score is 8.',
          ],
          'Compare all the second numbers.',
        ),
        x.wp(
          'On the same plot, how many points show more than 3 hours of practice?',
          2,
          [
            'Look for points with first number greater than 3: (4, 5) and (5, 8).',
            'Count them: 2 points.',
            '2 points show more than 3 hours.',
          ],
          'The hours are the first number of each pair.',
        ),
        x.wp(
          'On the same plot, what score matches 1 hour of practice?',
          2,
          [
            'Find the point with first number 1: (1, 2).',
            'Its second number is the score.',
            'The score for 1 hour is 2.',
          ],
          'Match the first number, then read the second.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Circle graphs');
    sets.add(x.set(
      'Lunch Choices in the Cafeteria',
      'A cafeteria survey of 300 students becomes a circle graph. Each slice percent can become a count of students, or an angle in degrees out of the full 360.',
      [
        x.wp(
          'The pizza slice is 40 percent of the graph. How many of the 300 students chose pizza?',
          120,
          [
            'Take 40 percent of 300: 0.40 × 300.',
            '0.40 × 300 = 120.',
            '120 students chose pizza.',
          ],
          'Multiply the percent, as a decimal, by the total.',
        ),
        x.wp(
          'The salad slice is 25 percent of the circle. What angle does the slice make at the centre?',
          90,
          [
            'Take 25 percent of the full 360 degrees: 0.25 × 360.',
            '0.25 × 360 = 90.',
            'The slice angle is 90 degrees.',
          ],
          'A circle graph slice is that percent of 360 degrees.',
        ),
        x.wp(
          'The soup slice is 15 percent of the graph. How many of the 300 students chose soup?',
          45,
          [
            'Take 15 percent of 300: 0.15 × 300.',
            '0.15 × 300 = 45.',
            '45 students chose soup.',
          ],
          'Multiply the percent, as a decimal, by the total.',
        ),
        x.wp(
          'The pasta slice represents 60 of the 300 students. What percent of the graph is the pasta slice?',
          20,
          [
            'Divide the part by the total: 60 ÷ 300 = 0.20.',
            'Multiply by 100 to make a percent.',
            'The pasta slice is 20 percent of the graph.',
          ],
          'Part divided by total, then times 100.',
        ),
        x.wp(
          'The sandwich slice is 10 percent of the circle. What angle does the slice make at the centre?',
          36,
          [
            'Take 10 percent of the full 360 degrees: 0.10 × 360.',
            '0.10 × 360 = 36.',
            'The slice angle is 36 degrees.',
          ],
          'A circle graph slice is that percent of 360 degrees.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Pythagorean theorem');
    sets.add(x.set(
      'Kites, Ladders, and Guy Wires',
      'A kite string, a ladder against a wall, and a tent guy wire all form right triangles. The Pythagorean theorem ties the two legs to the hypotenuse every time.',
      [
        x.wp(
          'A kite string runs from a point 6 metres along the ground and 8 metres up in the air in a right triangle. How long is the string?',
          10,
          [
            'Square the legs: 6² = 36 and 8² = 64.',
            'Add them: 36 + 64 = 100. Take the square root: 10.',
            'The string is 10 metres long.',
          ],
          'Add the squares of the legs, then take the square root.',
        ),
        x.wp(
          'A ladder reaches a window 12 metres up, with its base 9 metres from the wall. How long is the ladder?',
          15,
          [
            'Square the legs: 9² = 81 and 12² = 144.',
            'Add them: 81 + 144 = 225. Take the square root: 15.',
            'The ladder is 15 metres long.',
          ],
          'Add the squares of the legs, then take the square root.',
        ),
        x.wp(
          'A tent guy wire forms a right triangle with legs of 5 metres and 12 metres. How long is the wire?',
          13,
          [
            'Square the legs: 5² = 25 and 12² = 144.',
            'Add them: 25 + 144 = 169. Take the square root: 13.',
            'The wire is 13 metres long.',
          ],
          'Add the squares of the legs, then take the square root.',
        ),
        x.wp(
          'A slide has a hypotenuse of 25 decimetres and one leg of 7 decimetres. How long is the other leg?',
          24,
          [
            'Subtract the squares: 25² $minus 7² = 625 $minus 49 = 576.',
            'Take the square root of 576.',
            'The other leg is 24 decimetres.',
          ],
          'For a leg, subtract the squares, then take the square root.',
        ),
        x.wp(
          'A ramp has a hypotenuse of 20 metres and one leg of 16 metres. How long is the other leg?',
          12,
          [
            'Subtract the squares: 20² $minus 16² = 400 $minus 256 = 144.',
            'Take the square root of 144.',
            'The other leg is 12 metres.',
          ],
          'For a leg, subtract the squares, then take the square root.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Area of circles');
    sets.add(x.set(
      'Round Rugs and Trampolines',
      'A home store sells round rugs and a gym club measures its trampoline mat. Both need the area of a circle: pi, about 3.14, times the radius squared.',
      [
        x.wp(
          'A round rug has a radius of 4 metres. What is its area?',
          50.24,
          [
            'Square the radius: 4² = 16.',
            'Multiply by pi: 3.14 × 16 = 50.24.',
            'The area is 50.24 square metres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'A trampoline mat has a radius of 9 decimetres. What is its area?',
          254.34,
          [
            'Square the radius: 9² = 81.',
            'Multiply by pi: 3.14 × 81 = 254.34.',
            'The area is 254.34 square decimetres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'A round table has a diameter of 12 decimetres, so its radius is 6 decimetres. What is its area?',
          113.04,
          [
            'Square the radius: 6² = 36.',
            'Multiply by pi: 3.14 × 36 = 113.04.',
            'The area is 113.04 square decimetres.',
          ],
          'Halve the diameter to get the radius first.',
        ),
        x.wp(
          'A circular splash pad has a radius of 11 metres. What is its area?',
          379.94,
          [
            'Square the radius: 11² = 121.',
            'Multiply by pi: 3.14 × 121 = 379.94.',
            'The area is 379.94 square metres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'A round garden stepping stone has a radius of 20 centimetres. What is its area?',
          1256,
          [
            'Square the radius: 20² = 400.',
            'Multiply by pi: 3.14 × 400 = 1256.',
            'The area is 1256 square centimetres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Surface area and volume of cylinders and prisms');
    sets.add(x.set(
      'Storage Boxes and Drink Cans',
      'A family packs for a move to a new home in Carleton Place. Boxes are prisms and drink cans are cylinders, and every container asks for its volume, while wrapping paper asks for surface area.',
      [
        x.wp(
          'A moving box measures 10 centimetres by 6 centimetres by 4 centimetres in the scale model. What is its volume?',
          240,
          [
            'Multiply the three lengths: 10 × 6 = 60.',
            '60 × 4 = 240.',
            'The volume is 240 cubic centimetres.',
          ],
          'Volume of a prism is base area times height.',
        ),
        x.wp(
          'A drink can has a radius of 3 centimetres and a height of 7 centimetres. What is its volume?',
          197.82,
          [
            'Base area: 3.14 × 3² = 28.26.',
            'Multiply by the height: 28.26 × 7 = 197.82.',
            'The volume is 197.82 cubic centimetres.',
          ],
          'Volume of a cylinder is base area times height.',
        ),
        x.wp(
          'A cube shaped box has sides of 5 centimetres. What is its surface area?',
          150,
          [
            'One face: 5 × 5 = 25.',
            'A cube has 6 faces: 6 × 25 = 150.',
            'The surface area is 150 square centimetres.',
          ],
          'Find one face, then count all the faces.',
        ),
        x.wp(
          'A can has a radius of 2 centimetres and a height of 5 centimetres. What is its total surface area?',
          87.92,
          [
            'Two circle ends: 2 × 3.14 × 2² = 25.12.',
            'Curved side: circumference 3.14 × 4 = 12.56, times height 5 gives 62.8.',
            'Add them: 25.12 + 62.8 = 87.92 square centimetres.',
          ],
          'Add two circle areas to the unrolled side rectangle.',
        ),
        x.wp(
          'A gift box measures 8 centimetres by 5 centimetres by 3 centimetres. What is its surface area?',
          158,
          [
            'Face pairs: 8 × 5 = 40, 8 × 3 = 24, and 5 × 3 = 15.',
            'Add and double: 2 × (40 + 24 + 15) = 2 × 79 = 158.',
            'The surface area is 158 square centimetres.',
          ],
          'Boxes have three pairs of matching faces.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Transformations and congruence');
    sets.add(x.set(
      'Dance Moves on the Studio Floor',
      'A dance studio marks a grid on the floor. Dancers slide, flip, and turn across the grid, and the teacher asks which moves keep the formation exactly the same size and shape: congruent.',
      [
        x.mc(
          'Which transformation changes the size of a formation?',
          0,
          'Dilation',
          strOptions('Dilation', ['Translation', 'Reflection', 'Rotation'], 'dm1'),
          [
            'Slides, flips, and turns keep the same size.',
            'Only a dilation stretches or shrinks a shape, so the answer is Dilation.',
          ],
          'Think about which move does not keep the shape congruent.',
        ),
        x.mc(
          'A dancer at (3, 4) slides 4 units right and 3 units down. Where does the dancer land?',
          0,
          '(7, 1)',
          strOptions('(7, 1)', ['(7, 7)', '(${_n(-1)}, 8)', '(3, 1)'], 'dm2'),
          [
            'Right adds to the first coordinate: 3 + 4 = 7.',
            'Down subtracts from the second: 4 $minus 3 = 1.',
            'The dancer lands at (7, 1).',
          ],
          'Right and left change the first coordinate.',
        ),
        x.mc(
          'A dancer at (2, 6) is reflected in the x axis. Where does the dancer land?',
          0,
          '(2, ${_n(-6)})',
          strOptions('(2, ${_n(-6)})', ['(${_n(-2)}, 6)', '(6, 2)', '(2, 6)'], 'dm3'),
          [
            'Reflecting in the x axis keeps the first coordinate and flips the sign of the second.',
            '6 becomes ${_n(-6)}.',
            'The dancer lands at (2, ${_n(-6)}).',
          ],
          'The x axis flip changes the sign of the second coordinate.',
        ),
        x.mc(
          'Two formations have exactly the same side lengths and the same angles. What is true about them?',
          0,
          'They are congruent',
          strOptions('They are congruent',
              ['They are similar only', 'They are mirror images only', 'They have the same area only'], 'dm4'),
          [
            'Same side lengths and same angles means the formations match exactly.',
            'Same side lengths and same angles means the formations match exactly. They are congruent.',
          ],
          'Congruent means same size and same shape.',
        ),
        x.mc(
          'A formation is slid 5 units left with no turning or flipping. What is the image called compared with the original?',
          0,
          'Congruent to the original',
          strOptions('Congruent to the original',
              ['Larger than the original', 'Smaller than the original', 'A dilation of the original'], 'dm5'),
          [
            'A translation only slides a shape; its size and shape stay the same.',
            'Same size and shape means the image matches the original exactly: Congruent to the original.',
          ],
          'Slides never change size or shape.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Angle theorems with parallel lines');
    sets.add(x.set(
      'Skateboard Park Rails',
      'Two rails at a skateboard park run perfectly parallel, and a slanted ramp support cuts across both of them. Every angle the support makes follows the parallel line theorems.',
      [
        x.wp(
          'A support cuts two parallel rails. A corresponding angle measures 65 degrees. What is the measure of the angle in the matching corner at the other rail?',
          65,
          [
            'Corresponding angles on parallel lines are equal.',
            'The matching angle is also 65 degrees.',
          ],
          'Corresponding angles are equal.',
        ),
        x.wp(
          'An alternate interior angle measures 110 degrees. What is the measure of the alternate interior angle on the other side?',
          110,
          [
            'Alternate interior angles on parallel lines are equal.',
            'The other alternate interior angle is also 110 degrees.',
          ],
          'Alternate interior angles are equal.',
        ),
        x.wp(
          'Two angles on the same side between the rails are co interior. One measures 70 degrees. What does the other measure?',
          110,
          [
            'Co interior angles add to 180 degrees.',
            '180 $minus 70 = 110.',
            'The other angle measures 110 degrees.',
          ],
          'Co interior angles are supplementary.',
        ),
        x.wp(
          'A vertically opposite angle pair forms where the support meets a rail. One angle measures 135 degrees. What does the angle directly across measure?',
          135,
          [
            'Vertically opposite angles are always equal.',
            'The angle directly across is also 135 degrees.',
          ],
          'Vertically opposite angles are equal.',
        ),
        x.wp(
          'An angle on a straight section of rail measures 48 degrees next to an unknown angle. The two sit on a straight line. What does the unknown angle measure?',
          132,
          [
            'Angles on a straight line add to 180 degrees.',
            '180 $minus 48 = 132.',
            'The unknown angle measures 132 degrees.',
          ],
          'Angles on a straight line add to 180.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Simple interest');
    sets.add(x.set(
      'The Community Savings Account',
      'A community group in Perth keeps its fundraiser money in a savings account that pays simple interest. The interest is always worked out on the starting amount with I equals P times r times t.',
      [
        x.wp(
          'The group deposits \$1,200 at 3 percent simple interest per year for 2 years. How much interest is earned?',
          72,
          [
            'Use I = P × r × t: 1200 × 0.03 × 2.',
            '1200 × 0.03 = 36 per year, and 36 × 2 = 72.',
            'The interest earned is 72 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A member deposits \$750 at 4 percent simple interest for 3 years. How much interest is earned?',
          90,
          [
            'Use I = P × r × t: 750 × 0.04 × 3.',
            '750 × 0.04 = 30 per year, and 30 × 3 = 90.',
            'The interest earned is 90 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A deposit of \$2,000 earns 5 percent simple interest for 1 year. How much interest is earned?',
          100,
          [
            'Use I = P × r × t: 2000 × 0.05 × 1.',
            '2000 × 0.05 = 100.',
            'The interest earned is 100 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A saver puts \$450 at 6 percent simple interest for 2 years. How much interest is earned?',
          54,
          [
            'Use I = P × r × t: 450 × 0.06 × 2.',
            '450 × 0.06 = 27 per year, and 27 × 2 = 54.',
            'The interest earned is 54 dollars.',
          ],
          'Principal times rate times time.',
        ),
        x.wp(
          'A deposit of \$3,000 earns 2 percent simple interest for 4 years. How much interest is earned?',
          240,
          [
            'Use I = P × r × t: 3000 × 0.02 × 4.',
            '3000 × 0.02 = 60 per year, and 60 × 4 = 240.',
            'The interest earned is 240 dollars.',
          ],
          'Principal times rate times time.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Unit pricing and tax');
    sets.add(x.set(
      'The Grocery Flyer',
      'A family in Ottawa compares pack sizes in a grocery flyer. Unit prices make the packs comparable, and Ontario HST adds 13 percent to most prices at the till.',
      [
        x.wp(
          'Six granola bars cost \$4.20. What is the unit price of one bar?',
          0.7,
          [
            'Divide the total price by the count: 4.20 ÷ 6.',
            '4.20 ÷ 6 = 0.7.',
            'The unit price is 0.7 dollars per bar.',
          ],
          'Divide the total price by the number of units.',
        ),
        x.wp(
          'A bag of rice costs \$6 for 500 grams. What is the cost per 100 grams?',
          1.2,
          [
            'There are five 100 gram units in 500 grams.',
            'Divide: 6 ÷ 5 = 1.2.',
            'The cost is 1.2 dollars per 100 grams.',
          ],
          'Count the units, then divide the price.',
        ),
        x.wp(
          'A board game costs \$80 before tax. How much HST at 13 percent is added?',
          10.4,
          [
            'Take 13 percent of 80: 0.13 × 80.',
            '0.13 × 80 = 10.4.',
            'The HST added is 10.4 dollars.',
          ],
          'Multiply the price by 0.13.',
        ),
        x.wp(
          'A backpack costs \$50 before tax. What is the total cost with 13 percent HST?',
          56.5,
          [
            'Tax: 0.13 × 50 = 6.5.',
            'Add the tax: 50 + 6.5 = 56.5.',
            'The total cost is 56.5 dollars.',
          ],
          'Add the tax to the price.',
        ),
        x.wp(
          'Eight muffins cost \$6.40. What is the unit price of one muffin?',
          0.8,
          [
            'Divide the total price by the count: 6.40 ÷ 8.',
            '6.40 ÷ 8 = 0.8.',
            'The unit price is 0.8 dollars per muffin.',
          ],
          'Divide the total price by the number of units.',
        ),
      ],
    ));
  }

  return sets;
}

List<ScenarioSet> _junior9() {
  var c = 0;
  String nid() => 'scn_junior_g9_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.nine, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.number, 'Exponent laws');
    sets.add(x.set(
      'The Video That Keeps Doubling',
      'A short video posted by a student in Mississauga keeps doubling its views, and the comment counts follow powers of small numbers. The exponent laws turn long multiplications into short answers.',
      [
        x.wp(
          'The view counter multiplies 2³ by 2² as two doubling runs combine. What is the value?',
          32,
          [
            'Same base, so add the exponents: 2³ × 2² = 2⁵.',
            '2⁵ = 32.',
            'The value is 32.',
          ],
          'Multiplying powers with the same base adds the exponents.',
        ),
        x.wp(
          'A share count works out 5⁴ ÷ 5². What is the value?',
          25,
          [
            'Same base, so subtract the exponents: 5⁴ ÷ 5² = 5².',
            '5² = 25.',
            'The value is 25.',
          ],
          'Dividing powers with the same base subtracts the exponents.',
        ),
        x.wp(
          'A power up stacks as (3²)² in the game stats. What is the value?',
          81,
          [
            'A power of a power multiplies the exponents: (3²)² = 3⁴.',
            '3⁴ = 81.',
            'The value is 81.',
          ],
          'A power raised to a power multiplies the exponents.',
        ),
        x.wp(
          'A streak bonus is written as (2³)³ when three doubling runs stack three times. What is the value?',
          512,
          [
            'Multiply the exponents: (2³)³ = 2⁹.',
            '2⁹ = 512.',
            'The value is 512.',
          ],
          'A power raised to a power multiplies the exponents.',
        ),
        x.wp(
          'A download count works out 10⁵ ÷ 10³. What is the value?',
          100,
          [
            'Same base, so subtract the exponents: 10⁵ ÷ 10³ = 10².',
            '10² = 100.',
            'The value is 100.',
          ],
          'Dividing powers with the same base subtracts the exponents.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Rational numbers');
    sets.add(x.set(
      'Winter Temperatures and Trail Elevations',
      'A winter hiking club near Banff records temperatures and elevation changes as rational numbers: negatives, fractions, and decimals mixed together. Writing them in one form makes every calculation steady.',
      [
        x.wp(
          'The temperature rises from ${_n(-2.5)} degrees by 4.75 degrees on the hike up. What is the temperature now?',
          2.25,
          [
            'Add: ${_n(-2.5)} + 4.75.',
            '${_n(-2.5)} + 4.75 = 2.25.',
            'The temperature is now 2.25 degrees.',
          ],
          'Line up the decimal points and watch the signs.',
        ),
        x.wp(
          'A rope length of 3/4 metre is used ${_n(-8)} times in the puzzle log as a signed product, written as 3/4 × ${_n(-8)} for a temperature drop model. What is the value?',
          -6,
          [
            'Multiply: 3/4 × 8 = 6.',
            'The signs are different, so the answer is negative.',
            'The value is ${_n(-6)}.',
          ],
          'Multiply first, then decide the sign.',
        ),
        x.wp(
          'A temperature change of ${_n(-7.2)} degrees is spread evenly over 0.9 hours in the log, written as ${_n(-7.2)} ÷ 0.9. What is the hourly change?',
          -8,
          [
            'Divide: 7.2 ÷ 0.9 = 8.',
            'The signs are different, so the answer is negative.',
            'The hourly change is ${_n(-8)} degrees.',
          ],
          'Divide first, then decide the sign.',
        ),
        x.wp(
          'A trail marker shows 5/6 of the route done, and the club turns back 1/6 of the route. What fraction of the route remains ahead of them from the start point measure, written as 5/6 $minus 1/6?',
          2 / 3,
          [
            'Subtract with the same bottom: 5/6 $minus 1/6 = 4/6.',
            'Simplify by dividing by 2.',
            'The fraction is 2/3.',
          ],
          'Same bottoms subtract directly, then simplify.',
          at: '2/3',
        ),
        x.wp(
          'The evening temperature is ${_n(-12.5)} degrees and it falls another 3.5 degrees overnight. What is the morning temperature?',
          -16,
          [
            'Add the fall: ${_n(-12.5)} $minus 3.5.',
            '${_n(-12.5)} $minus 3.5 = ${_n(-16)}.',
            'The morning temperature is ${_n(-16)} degrees.',
          ],
          'Falling means going further negative.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Percent and proportional reasoning');
    sets.add(x.set(
      'Concert Tickets and the Trail Map',
      'Friends plan a concert night in Toronto and a hiking day with a map. Ticket discounts, tax, and map scales all run on percents and proportional reasoning.',
      [
        x.wp(
          'Concert tickets cost \$80 and a fan club discount takes 15 percent off in savings. How many dollars are saved?',
          12,
          [
            'Take 15 percent of 80: 0.15 × 80.',
            '0.15 × 80 = 12.',
            'The discount saves 12 dollars.',
          ],
          'Multiply the price by the percent as a decimal.',
        ),
        x.wp(
          'Of 180 students surveyed, 45 chose the concert trip. What percent chose the concert?',
          25,
          [
            'Divide the part by the whole: 45 ÷ 180 = 0.25.',
            'Multiply by 100 to make a percent.',
            '25 percent chose the concert.',
          ],
          'Part divided by whole, then times 100.',
        ),
        x.wp(
          'On the hiking map, 1 centimetre stands for 5 kilometres. A trail measures 8 centimetres on the map. How long is the trail?',
          40,
          [
            'Multiply by the scale: 8 × 5.',
            '8 × 5 = 40.',
            'The trail is 40 kilometres long.',
          ],
          'Multiply by what each centimetre stands for.',
        ),
        x.wp(
          'A hoodie priced at \$90 is marked down by 30 percent. What is the sale price?',
          63,
          [
            'Find 30 percent of 90: 0.30 × 90 = 27.',
            'Subtract: 90 $minus 27 = 63.',
            'The sale price is 63 dollars.',
          ],
          'Work out the percent, then subtract it.',
        ),
        x.wp(
          'A meal bill of \$200 gets 13 percent HST added in Ontario. How much tax is added?',
          26,
          [
            'Take 13 percent of 200: 0.13 × 200.',
            '0.13 × 200 = 26.',
            'The tax added is 26 dollars.',
          ],
          'Multiply the price by 0.13.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Solving linear equations');
    sets.add(x.set(
      'Saving Toward Headphones',
      'A student in Waterloo saves for headphones and tracks the savings with equations. Every goal, gift, and weekly amount becomes an unknown to solve for, and checking by substitution proves each answer.',
      [
        x.wp(
          'The savings follow 4x + 6 = 34, where x is the weekly saving in dollars. What is x?',
          7,
          [
            'Subtract 6 from both sides: 4x = 28.',
            'Divide by 4: x = 7.',
            'Check: 4 × 7 + 6 = 34. x is 7 dollars.',
          ],
          'Undo the constant first, then the coefficient.',
        ),
        x.wp(
          'A gift card plan follows 3(x $minus 2) = 21, where x is the starting balance in dollars. What is x?',
          9,
          [
            'Divide both sides by 3: x $minus 2 = 7.',
            'Add 2 to both sides: x = 9.',
            'Check: 3 × (9 $minus 2) = 21. x is 9 dollars.',
          ],
          'Undo the bracket multiplier first.',
        ),
        x.wp(
          'Two saving methods follow 5x $minus 8 = 2x + 16, where x is the number of weeks. What is x?',
          8,
          [
            'Subtract 2x from both sides: 3x $minus 8 = 16.',
            'Add 8: 3x = 24. Divide by 3: x = 8.',
            'Check: 5 × 8 $minus 8 = 32 and 2 × 8 + 16 = 32. x is 8 weeks.',
          ],
          'Collect the x terms on one side first.',
        ),
        x.wp(
          'A phone fund follows x ÷ 5 + 4 = 10, where x is the total fund in dollars. What is x?',
          30,
          [
            'Subtract 4 from both sides: x ÷ 5 = 6.',
            'Multiply by 5: x = 30.',
            'Check: 30 ÷ 5 + 4 = 10. x is 30 dollars.',
          ],
          'Undo the adding first, then the dividing.',
        ),
        x.wp(
          'A bike fund follows 11x + 2 = 6x + 37, where x is the weekly saving in dollars. What is x?',
          7,
          [
            'Subtract 6x from both sides: 5x + 2 = 37.',
            'Subtract 2: 5x = 35. Divide by 5: x = 7.',
            'Check: 11 × 7 + 2 = 79 and 6 × 7 + 37 = 79. x is 7 dollars.',
          ],
          'Collect the x terms on one side first.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Solving linear inequalities');
    sets.add(x.set(
      'Study Plan Limits for Exam Week',
      'Exam week is coming and a student plans study blocks with limits: at least so many problems, at most so many hours, and a games budget that must stay under a cap. Every limit is an inequality with many solutions.',
      [
        x.wp(
          'A study goal follows 2x + 3 > 15, where x is the number of practice sets. What is the smallest whole number of sets that meets the goal?',
          7,
          [
            'Solve: 2x + 3 > 15, so 2x > 12 and x > 6.',
            'The boundary itself does not count for a strict sign.',
            'The smallest whole number is 7 sets.',
          ],
          'Solve like an equation, then step past the boundary.',
        ),
        x.wp(
          'A games budget follows 5x ≤ 40, where x is the cost per game in dollars. What is the greatest whole number for x?',
          8,
          [
            'Solve: 5x ≤ 40, so x ≤ 8.',
            'The boundary counts for this sign.',
            'The greatest whole number for x is 8 dollars.',
          ],
          'Solve like an equation.',
        ),
        x.wp(
          'A reading plan follows x $minus 6 < 9, where x is the number of pages read. What is the greatest whole number of pages that stays under the limit as written?',
          14,
          [
            'Solve: x $minus 6 < 9, so x < 15.',
            'The greatest whole number below 15 is 14.',
            'The greatest whole number is 14 pages.',
          ],
          'Solve like an equation, then step below the boundary.',
        ),
        x.wp(
          'A review schedule follows 4x + 1 < 25, where x is the number of topics per day. What is the greatest whole number of topics per day?',
          5,
          [
            'Solve: 4x + 1 < 25, so 4x < 24 and x < 6.',
            'The greatest whole number below 6 is 5.',
            'The greatest whole number is 5 topics.',
          ],
          'Solve like an equation, then step below the boundary.',
        ),
        x.wp(
          'A score target follows ${_n(-2)}x > 10 in a puzzle where x is a temperature adjustment. What is the greatest whole number for x?',
          -6,
          [
            'Divide both sides by ${_n(-2)} and flip the sign: x < ${_n(-5)}.',
            'The greatest whole number below ${_n(-5)} is ${_n(-6)}.',
            'The greatest whole number for x is ${_n(-6)}.',
          ],
          'Dividing by a negative flips the sign.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Rearranging formulas');
    sets.add(x.set(
      'Trip Planning Formulas',
      'A family plans a road trip to Prince Edward County with a page of formulas: distance, perimeter, area, and circumference. Rearranging each formula first puts the unknown they need on its own.',
      [
        x.wp(
          'Distance follows d = s × t. The trip is 240 kilometres at a steady 80 kilometres per hour. Rearrange and find the time t.',
          3,
          [
            'Rearrange: t = d ÷ s.',
            'Substitute: t = 240 ÷ 80 = 3.',
            'The time is 3 hours.',
          ],
          'Get t alone before substituting.',
        ),
        x.wp(
          'A garden perimeter follows P = 2l + 2w. The perimeter is 30 metres and the length is 9 metres. Rearrange and find the width w.',
          6,
          [
            'Rearrange: w = (P $minus 2l) ÷ 2.',
            'Substitute: w = (30 $minus 18) ÷ 2 = 12 ÷ 2 = 6.',
            'The width is 6 metres.',
          ],
          'Get w alone before substituting.',
        ),
        x.wp(
          'A patio area follows A = l × w. The area is 48 square metres and the width is 6 metres. Rearrange and find the length l.',
          8,
          [
            'Rearrange: l = A ÷ w.',
            'Substitute: l = 48 ÷ 6 = 8.',
            'The length is 8 metres.',
          ],
          'Get l alone before substituting.',
        ),
        x.wp(
          'A roundabout circumference follows C = 2 × pi × r, using 3.14 for pi. The circumference is 62.8 metres. Rearrange and find the radius r.',
          10,
          [
            'Rearrange: r = C ÷ (2 × 3.14) = C ÷ 6.28.',
            'Substitute: r = 62.8 ÷ 6.28 = 10.',
            'The radius is 10 metres.',
          ],
          'Get r alone before substituting.',
        ),
        x.wp(
          'A physics puzzle at the science fair follows F = m × a. The force is 36 and the mass is 4. Rearrange and find a.',
          9,
          [
            'Rearrange: a = F ÷ m.',
            'Substitute: a = 36 ÷ 4 = 9.',
            'a is 9.',
          ],
          'Get a alone before substituting.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Linear relations slope and intercepts');
    sets.add(x.set(
      'The Data Plan Cost Line',
      'A phone data plan charges a monthly base fee plus a cost per gigabyte. The total cost is a linear relation, and its graph is a straight line with a slope and a starting value.',
      [
        x.wp(
          'The plan follows y = 5x + 20, where x is gigabytes and y is the monthly cost in dollars. What is the cost for 6 gigabytes?',
          50,
          [
            'Substitute x = 6: y = 5 × 6 + 20.',
            '5 × 6 = 30, and 30 + 20 = 50.',
            'The cost is 50 dollars.',
          ],
          'Substitute the value into the equation.',
        ),
        x.wp(
          'For the same plan, y = 5x + 20, what is the y intercept?',
          20,
          [
            'The y intercept is the value of y when x is 0.',
            'y = 5 × 0 + 20 = 20.',
            'The y intercept is 20.',
          ],
          'Set x to 0.',
        ),
        x.wp(
          'A rival plan passes through the points (0, 10) and (4, 26) on its cost graph. What is the slope?',
          4,
          [
            'Change in y: 26 $minus 10 = 16.',
            'Change in x: 4 $minus 0 = 4. Slope = 16 ÷ 4 = 4.',
            'The slope is 4.',
          ],
          'Slope is change in y over change in x.',
        ),
        x.wp(
          'A streaming add on follows y = 3x + 7, where x is the number of movies. What is the cost for 9 movies?',
          34,
          [
            'Substitute x = 9: y = 3 × 9 + 7.',
            '3 × 9 = 27, and 27 + 7 = 34.',
            'The cost is 34 dollars.',
          ],
          'Substitute the value into the equation.',
        ),
        x.wp(
          'A games pass follows y = 2x $minus 8 in a points system. For what value of x is y equal to 0?',
          4,
          [
            'Set y to 0: 0 = 2x $minus 8.',
            'Add 8: 8 = 2x. Divide by 2: x = 4.',
            'y is 0 when x is 4.',
          ],
          'Set y to 0 and solve.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Parallel and perpendicular slopes');
    sets.add(x.set(
      'Ramps and Rail Lines',
      'A skate park designer draws ramps that must run parallel to each other or meet at right angles. Parallel lines share a slope, and perpendicular slopes are negative reciprocals.',
      [
        x.wp(
          'A ramp follows y = 3x + 1. A second ramp is parallel to it. What is the slope of the second ramp?',
          3,
          [
            'Parallel lines have equal slopes.',
            'The first slope is 3.',
            'The second ramp has slope 3.',
          ],
          'Parallel lines never meet and share a slope.',
        ),
        x.wp(
          'A rail has slope 2. A support rail must be perpendicular to it. What is the slope of the support rail?',
          -0.5,
          [
            'Perpendicular slopes are negative reciprocals.',
            'The negative reciprocal of 2 is ${_n(-1)}/2 = ${_n(-0.5)}.',
            'The support rail has slope ${_n(-0.5)}.',
          ],
          'Flip the fraction and change the sign.',
        ),
        x.wp(
          'A path has slope ${_n(-4)}. A crossing path must be perpendicular to it. What is the slope of the crossing path?',
          0.25,
          [
            'Perpendicular slopes are negative reciprocals.',
            'The negative reciprocal of ${_n(-4)} is 1/4 = 0.25.',
            'The crossing path has slope 0.25.',
          ],
          'Flip the fraction and change the sign.',
        ),
        x.wp(
          'A line through (0, 0) and (5, 10) is drawn on the park plan. A parallel line is added. What is the slope of the parallel line?',
          2,
          [
            'Slope of the first line: (10 $minus 0) ÷ (5 $minus 0) = 10 ÷ 5 = 2.',
            'Parallel lines have equal slopes.',
            'The parallel line has slope 2.',
          ],
          'Find the first slope, then copy it.',
        ),
        x.wp(
          'A ramp has slope 5. A perpendicular trim line is drawn. What is the slope of the trim line?',
          -0.2,
          [
            'Perpendicular slopes are negative reciprocals.',
            'The negative reciprocal of 5 is ${_n(-1)}/5 = ${_n(-0.2)}.',
            'The trim line has slope ${_n(-0.2)}.',
          ],
          'Flip the fraction and change the sign.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Systems of two equations');
    sets.add(x.set(
      'Snack Combos at the Fair',
      'Two snack combos at the fair mix the same items at different prices. Each combo is one equation, and the price of a single item is the value that satisfies both equations at once.',
      [
        x.wp(
          'Two totals follow x + y = 10 and x $minus y = 4, where x is the cost of a corn cup in dollars. What is x?',
          7,
          [
            'Add the equations to cancel y: 2x = 14.',
            'Divide by 2: x = 7.',
            'Check: y = 3, and 7 + 3 = 10 and 7 $minus 3 = 4. x is 7 dollars.',
          ],
          'Add the equations to cancel one unknown.',
        ),
        x.wp(
          'Ticket totals follow x + y = 15 and 2x + y = 24, where x is the cost of a ride ticket in dollars. What is x?',
          9,
          [
            'Subtract the first equation from the second to cancel y: x = 24 $minus 15.',
            'x = 9.',
            'Check: y = 6, and 9 + 6 = 15 and 18 + 6 = 24. x is 9 dollars.',
          ],
          'Subtract the equations to cancel one unknown.',
        ),
        x.wp(
          'A coin puzzle follows x + y = 12 and x = 3y, where y is the number of nickels in the puzzle count. What is y?',
          3,
          [
            'Substitute x = 3y into the first equation: 3y + y = 12.',
            '4y = 12, so y = 3.',
            'Check: x = 9, and 9 + 3 = 12. y is 3.',
          ],
          'Substitute the expression for x.',
        ),
        x.wp(
          'A token puzzle follows x + y = 20 and x $minus y = 6, where x is the number of gold tokens. What is x?',
          13,
          [
            'Add the equations to cancel y: 2x = 26.',
            'Divide by 2: x = 13.',
            'Check: y = 7, and 13 + 7 = 20 and 13 $minus 7 = 6. x is 13.',
          ],
          'Add the equations to cancel one unknown.',
        ),
        x.wp(
          'Combo totals follow 3x + 2y = 32 and x + y = 12, where x is the cost of a drink in dollars. What is x?',
          8,
          [
            'Double the second equation: 2x + 2y = 24.',
            'Subtract it from the first: x = 32 $minus 24 = 8.',
            'Check: y = 4, and 24 + 8 = 32 and 8 + 4 = 12. x is 8 dollars.',
          ],
          'Scale one equation so an unknown cancels.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Expanding and factoring expressions');
    sets.add(x.set(
      'Area Models for the Garden Deck',
      'A family builds a garden deck in sections. The area of each section is written as a product, expanding multiplies it out, and factoring groups a finished area back into its section lengths.',
      [
        x.mc(
          'One deck section has area written as 3(x + 4). What is the expanded form?',
          0,
          '3x + 12',
          strOptions('3x + 12', ['3x + 4', 'x + 12', '12x'], 'gd1'),
          [
            'Multiply the outside number by every term inside: 3 × x and 3 × 4.',
            'That gives 3x + 12.',
            'The expanded form is 3x + 12.',
          ],
          'The outside factor multiplies every inside term.',
        ),
        x.mc(
          'A finished border has area 6x + 9. What is the factored form?',
          0,
          '3(2x + 3)',
          strOptions('3(2x + 3)', ['6(x + 9)', '3(2x + 9)', '9(6x + 1)'], 'gd2'),
          [
            'The greatest common factor of 6x and 9 is 3.',
            'Divide both terms by 3: 2x and 3.',
            'The factored form is 3(2x + 3).',
          ],
          'Move the greatest common factor outside.',
        ),
        x.mc(
          'A planter section has area written as 5(2x $minus 1). What is the expanded form?',
          0,
          '10x $minus 5',
          strOptions('10x $minus 5', ['10x $minus 1', '7x $minus 5', '10x + 5'], 'gd3'),
          [
            'Multiply the outside number by every term inside: 5 × 2x and 5 × 1.',
            'That gives 10x and 5, keeping the minus sign.',
            'The expanded form is 10x $minus 5.',
          ],
          'The outside factor multiplies every inside term.',
        ),
        x.mc(
          'A path has area 8x $minus 12. What is the factored form?',
          0,
          '4(2x $minus 3)',
          strOptions('4(2x $minus 3)', ['4(2x $minus 12)', '8(x $minus 3)', '2(4x $minus 3)'], 'gd4'),
          [
            'The greatest common factor of 8x and 12 is 4.',
            'Divide both terms by 4: 2x and 3.',
            'The factored form is 4(2x $minus 3).',
          ],
          'Move the greatest common factor outside.',
        ),
        x.mc(
          'A deck extension has area written as 2(x + 7). What is the expanded form?',
          0,
          '2x + 14',
          strOptions('2x + 14', ['2x + 7', 'x + 14', '14x'], 'gd5'),
          [
            'Multiply the outside number by every term inside: 2 × x and 2 × 7.',
            'That gives 2x + 14.',
            'The expanded form is 2x + 14.',
          ],
          'The outside factor multiplies every inside term.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Sampling and bias');
    sets.add(x.set(
      'Surveys for the New Skate Park',
      'A town asks students about building a new skate park, and several survey plans are proposed at a school meeting. A fair sample has to represent the whole town, not just the people easiest to ask.',
      [
        x.mc(
          'A survey about the skate park is handed out only at the existing skate park. Why is this sample a problem?',
          0,
          'It is biased toward people who already skate',
          strOptions('It is biased toward people who already skate',
              ['It has too many questions', 'It is a random sample', 'It is too expensive to print'], 'sp1'),
          [
            'People at the skate park already like skating, so they do not represent the whole town.',
            'People at the park already like skating. It is biased toward people who already skate.',
          ],
          'Ask whether the group surveyed matches the whole population.',
        ),
        x.mc(
          'Which method gives every student at a school an equal chance of being surveyed about the park?',
          0,
          'Picking names at random from the full student list',
          strOptions('Picking names at random from the full student list',
              ['Asking students in the gym at lunch', 'Asking the first class that volunteers', 'Posting the survey on a skate fan page'], 'sp2'),
          [
            'Random picking from the full list gives everyone the same chance.',
            'That method is fair because everyone has the same chance: Picking names at random from the full student list.',
          ],
          'Look for the method with no favourite group.',
        ),
        x.mc(
          'A website runs a skate park poll that anyone can choose to answer. What kind of sample is this?',
          0,
          'A voluntary response sample',
          strOptions('A voluntary response sample',
              ['A random sample', 'A stratified sample', 'A systematic sample'], 'sp3'),
          [
            'People choose for themselves whether to answer, so strong opinions are overrepresented.',
            'People choose for themselves, so strong opinions are overrepresented. A voluntary response sample is what this is called.',
          ],
          'Think about who decides to take part.',
        ),
        x.mc(
          'A survey team asks every 10th person entering the community centre about the park. What kind of sample is this?',
          0,
          'A systematic sample',
          strOptions('A systematic sample',
              ['A voluntary response sample', 'A biased sample', 'A convenience sample'], 'sp4'),
          [
            'Choosing by a fixed interval, every 10th person, follows a system.',
            'Choosing by a fixed interval, every 10th person, follows a system. A systematic sample is what this is called.',
          ],
          'A fixed interval pattern has its own name.',
        ),
        x.mc(
          'Why would surveying only grade 9 students give a weak picture of what the whole school thinks about the park?',
          0,
          'It leaves out every other grade',
          strOptions('It leaves out every other grade',
              ['Grade 9 students cannot read surveys', 'The sample is too random', 'It asks too many students'], 'sp5'),
          [
            'The school population includes all grades, but the sample covers only one.',
            'The sample covers only one grade of the whole school. It leaves out every other grade.',
          ],
          'Compare the sample with the full population.',
        ),
      ],
    ));
  }

  return sets;
}

List<ScenarioSet> _junior9b() {
  var c = 55;
  String nid() => 'scn_junior_g9_${(++c).toString().padLeft(3, '0')}';
  _B b(Strand st, String t) => _B(GradeLevel.nine, st, t, nid);
  final sets = <ScenarioSet>[];

  {
    final x = b(Strand.data, 'Single variable data measures');
    sets.add(x.set(
      'Practice Quiz Scores',
      'A study group shares its practice quiz scores before the test. The mean, median, mode, and range describe the centre and spread of the scores in a few numbers.',
      [
        x.wp(
          'Five practice scores are 70, 80, 90, 85, and 75. What is the mean?',
          80,
          [
            'Add the scores: 70 + 80 + 90 + 85 + 75 = 400.',
            'Divide by the count: 400 ÷ 5 = 80.',
            'The mean is 80.',
          ],
          'Add them all, then divide by how many there are.',
        ),
        x.wp(
          'A set of scores reads 12, 15, 15, 20, 22. What is the median?',
          15,
          [
            'The scores are already in order.',
            'The middle value of five is the third one.',
            'The median is 15.',
          ],
          'Sort first, then take the middle value.',
        ),
        x.wp(
          'The highest score in a class set is 95 and the lowest is 58. What is the range?',
          37,
          [
            'Subtract the least from the greatest: 95 $minus 58.',
            '95 $minus 58 = 37.',
            'The range is 37.',
          ],
          'Range is greatest minus least.',
        ),
        x.wp(
          'Four scores total 240, for a mean of 60. A fifth score of 90 is added. What is the new mean?',
          66,
          [
            'New total: 240 + 90 = 330.',
            'Divide by the new count: 330 ÷ 5 = 66.',
            'The new mean is 66.',
          ],
          'Rebuild the total, then divide by the new count.',
        ),
        x.wp(
          'A set of drill counts reads 7, 9, 7, 12, 7, 15. What is the mode?',
          7,
          [
            'Count each value: 7 appears three times, more than any other.',
            'The most frequent value is the mode.',
            'The mode is 7.',
          ],
          'The mode is the value that appears most often.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.data, 'Scatter plots and correlation');
    sets.add(x.set(
      'Hours Studied and Test Scores',
      'A class plots hours studied against test scores. The points climb to the right, and a line of best fit, y = 2x + 3, summarises the trend, where x is hours and y is the predicted score in the puzzle scale.',
      [
        x.wp(
          'Using the line of best fit y = 2x + 3, what score does the line predict for 6 hours of study?',
          15,
          [
            'Substitute x = 6: y = 2 × 6 + 3.',
            '2 × 6 = 12, and 12 + 3 = 15.',
            'The line predicts a score of 15.',
          ],
          'Substitute the hours into the line equation.',
        ),
        x.wp(
          'Using the same line, what score does it predict for 4 hours of study?',
          11,
          [
            'Substitute x = 4: y = 2 × 4 + 3.',
            '2 × 4 = 8, and 8 + 3 = 11.',
            'The line predicts a score of 11.',
          ],
          'Substitute the hours into the line equation.',
        ),
        x.wp(
          'The plotted pairs are (1, 3), (2, 2), (3, 5), (4, 4), and (5, 7). How many points have a score greater than the hours?',
          3,
          [
            'Compare each pair: (1, 3) yes, (2, 2) no, (3, 5) yes, (4, 4) no, (5, 7) yes.',
            'Count the yes points: 3.',
            '3 points have a score greater than the hours.',
          ],
          'Compare the two numbers inside each pair.',
        ),
        x.wp(
          'The points on the plot climb to the right as hours grow. By how many points does the predicted score rise for each extra hour, using the line y = 2x + 3?',
          2,
          [
            'The slope of the line is the number multiplying x.',
            'In y = 2x + 3, that number is 2.',
            'The predicted score rises by 2 points per hour.',
          ],
          'The slope is the rise per step of x.',
        ),
        x.wp(
          'Using the line y = 2x + 3, what score does it predict for 0 hours of study?',
          3,
          [
            'Substitute x = 0: y = 2 × 0 + 3.',
            '2 × 0 = 0, and 0 + 3 = 3.',
            'The line predicts a score of 3.',
          ],
          'Set x to 0 and see what remains.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Pythagorean theorem and 3D problems');
    sets.add(x.set(
      'The Big Cardboard Box',
      'A family packs a big cardboard box for a move across town. The longest item that fits inside runs corner to corner through the middle of the box, and finding it means using Pythagoras twice, or all three edges at once.',
      [
        x.wp(
          'A box measures 3 decimetres by 4 decimetres by 12 decimetres. What is the length of the longest line inside the box?',
          13,
          [
            'Square all three edges: 3² = 9, 4² = 16, 12² = 144.',
            'Add them: 9 + 16 + 144 = 169. Take the square root: 13.',
            'The longest line inside is 13 decimetres.',
          ],
          'Square all three edges, add, then take the square root.',
        ),
        x.wp(
          'Before the 3D step, the base of the same box is 6 decimetres by 8 decimetres. What is the diagonal of the base?',
          10,
          [
            'Square the base edges: 6² = 36 and 8² = 64.',
            'Add them: 36 + 64 = 100. Take the square root: 10.',
            'The base diagonal is 10 decimetres.',
          ],
          'The base is a flat right triangle.',
        ),
        x.wp(
          'A smaller box measures 2 decimetres by 3 decimetres by 6 decimetres. What is the length of the longest line inside it?',
          7,
          [
            'Square all three edges: 2² = 4, 3² = 9, 6² = 36.',
            'Add them: 4 + 9 + 36 = 49. Take the square root: 7.',
            'The longest line inside is 7 decimetres.',
          ],
          'Square all three edges, add, then take the square root.',
        ),
        x.wp(
          'A staircase in the new home rises 9 decimetres over a run of 12 decimetres. How long is the slanted edge?',
          15,
          [
            'Square the legs: 9² = 81 and 12² = 144.',
            'Add them: 81 + 144 = 225. Take the square root: 15.',
            'The slanted edge is 15 decimetres.',
          ],
          'Add the squares of the legs, then take the square root.',
        ),
        x.wp(
          'A cube shaped box has edges of 4, 4, and 7 decimetres in a stretched puzzle version. What is the longest line inside it?',
          9,
          [
            'Square all three edges: 4² = 16, 4² = 16, 7² = 49.',
            'Add them: 16 + 16 + 49 = 81. Take the square root: 9.',
            'The longest line inside is 9 decimetres.',
          ],
          'Square all three edges, add, then take the square root.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Volume and surface area');
    sets.add(x.set(
      'Fish Tank and Gift Boxes',
      'A pet store sets up a fish tank display while a gift shop wraps boxes and balls. Prisms, cylinders, cones, and spheres each have their own volume and surface area formulas, all using 3.14 for pi.',
      [
        x.wp(
          'A cylindrical fish tank has a radius of 5 decimetres and a height of 8 decimetres. What is its volume?',
          628,
          [
            'Base area: 3.14 × 5² = 78.5.',
            'Multiply by the height: 78.5 × 8 = 628.',
            'The volume is 628 cubic decimetres.',
          ],
          'Volume of a cylinder is base area times height.',
        ),
        x.wp(
          'A cone shaped decoration has a radius of 3 centimetres and a height of 6 centimetres. What is its volume?',
          56.52,
          [
            'A cone is one third of the matching cylinder: (1/3) × 3.14 × 3² × 6.',
            '3.14 × 9 = 28.26, times 6 is 169.56, and one third of that is 56.52.',
            'The volume is 56.52 cubic centimetres.',
          ],
          'A cone holds one third of the matching cylinder.',
        ),
        x.wp(
          'A spherical lamp has a radius of 3 decimetres. What is its surface area?',
          113.04,
          [
            'Sphere surface area is 4 × pi × r²: 4 × 3.14 × 3².',
            '3² = 9, and 4 × 3.14 × 9 = 113.04.',
            'The surface area is 113.04 square decimetres.',
          ],
          'Use four times pi times the radius squared.',
        ),
        x.wp(
          'A gift box measures 6 centimetres by 4 centimetres by 2 centimetres. What is its surface area?',
          88,
          [
            'Face pairs: 6 × 4 = 24, 6 × 2 = 12, and 4 × 2 = 8.',
            'Add and double: 2 × (24 + 12 + 8) = 2 × 44 = 88.',
            'The surface area is 88 square centimetres.',
          ],
          'Boxes have three pairs of matching faces.',
        ),
        x.wp(
          'A beach ball has a radius of 6 decimetres. What is its volume?',
          904.32,
          [
            'Sphere volume is (4/3) × pi × r³: (4/3) × 3.14 × 6³.',
            '6³ = 216, and (4/3) × 3.14 × 216 = 904.32.',
            'The volume is 904.32 cubic decimetres.',
          ],
          'Use four thirds times pi times the radius cubed.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Angle properties');
    sets.add(x.set(
      'Skate Ramp Angles',
      'Builders measure the angles on skate ramps, triangular signs, and polygon shaped park signs. Triangle angles add to 180 degrees, and polygon rules handle the rest.',
      [
        x.wp(
          'A triangular ramp support has angles of 65 degrees and 55 degrees. What is the third angle?',
          60,
          [
            'Angles in a triangle add to 180: 180 $minus 65 $minus 55.',
            '180 $minus 120 = 60.',
            'The third angle is 60 degrees.',
          ],
          'Triangle angles add to 180 degrees.',
        ),
        x.wp(
          'An exterior angle of a triangular sign equals the sum of the two opposite interior angles, which are 40 degrees and 70 degrees. What is the exterior angle?',
          110,
          [
            'Add the two opposite interior angles: 40 + 70.',
            '40 + 70 = 110.',
            'The exterior angle is 110 degrees.',
          ],
          'An exterior angle equals the sum of the two opposite interiors.',
        ),
        x.wp(
          'A park sign is a hexagon. What is the sum of its interior angles?',
          720,
          [
            'Use (sides $minus 2) × 180 with 6 sides.',
            '(6 $minus 2) × 180 = 4 × 180 = 720.',
            'The interior angles sum to 720 degrees.',
          ],
          'Interior sum is (sides minus 2) times 180.',
        ),
        x.wp(
          'An isosceles ramp brace has a vertex angle of 40 degrees. What is the measure of each base angle?',
          70,
          [
            'The base angles are equal, and the total is 180: 180 $minus 40 = 140 left for both.',
            'Split it evenly: 140 ÷ 2 = 70.',
            'Each base angle is 70 degrees.',
          ],
          'Base angles in an isosceles triangle are equal.',
        ),
        x.wp(
          'A regular pentagon shaped sign has exterior angles that sum to 360 degrees, all equal. What is each exterior angle?',
          72,
          [
            'Divide the total by the number of sides: 360 ÷ 5.',
            '360 ÷ 5 = 72.',
            'Each exterior angle is 72 degrees.',
          ],
          'Exterior angles of any polygon sum to 360.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.spatial, 'Properties of triangles and quadrilaterals');
    sets.add(x.set(
      'Trail Signs and Kites',
      'Trail signs come in triangles and quadrilaterals of every kind, and the kite flying club sorts its kites by shape. Naming a shape means knowing its properties: equal sides, parallel sides, and right angles.',
      [
        x.mc(
          'A trail sign is a triangle with all three sides equal. What is it called?',
          0,
          'Equilateral',
          strOptions('Equilateral', ['Isosceles', 'Scalene', 'Right'], 'ts1'),
          [
            'All sides equal is the defining property of one triangle type.',
            'All sides equal is the defining property of one triangle type. Equilateral is the name for it.',
          ],
          'Match the property to the name.',
        ),
        x.mc(
          'A kite frame is a quadrilateral with both pairs of opposite sides parallel. What is it called?',
          0,
          'Parallelogram',
          strOptions('Parallelogram', ['Trapezoid', 'Kite', 'Rhombus only'], 'ts2'),
          [
            'Both pairs of opposite sides parallel is the defining property here.',
            'Both pairs of opposite sides parallel is the defining property here. Parallelogram is the name for it.',
          ],
          'Match the property to the name.',
        ),
        x.mc(
          'What do the interior angles of any triangle add to?',
          180,
          '180 degrees',
          strOptions('180 degrees', ['90 degrees', '270 degrees', '360 degrees'], 'ts3'),
          [
            'Every triangle, of any shape, has interior angles with the same total.',
            'The interior angles add to 180 degrees.',
          ],
          'This total never changes for triangles.',
        ),
        x.mc(
          'A triangle has exactly two equal sides. What is it called?',
          0,
          'Isosceles',
          strOptions('Isosceles', ['Equilateral', 'Scalene', 'Obtuse'], 'ts4'),
          [
            'Two equal sides is the defining property of one triangle type.',
            'Two equal sides is the defining property of one triangle type. Isosceles is the name for it.',
          ],
          'Match the property to the name.',
        ),
        x.mc(
          'What do the interior angles of any quadrilateral add to?',
          360,
          '360 degrees',
          strOptions('360 degrees', ['180 degrees', '270 degrees', '540 degrees'], 'ts5'),
          [
            'A quadrilateral splits into two triangles, each contributing 180 degrees.',
            '2 × 180 = 360, so the interior angles add to 360 degrees.',
          ],
          'Split the quadrilateral into two triangles.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Simple and compound interest');
    sets.add(x.set(
      'Savings for a Summer Trip',
      'A student in Hamilton saves for a summer trip and compares two accounts. One pays simple interest on the starting amount only. The other pays compound interest on the growing balance, and the difference grows every year.',
      [
        x.wp(
          'A simple interest account holds \$1,000 at 4 percent per year for 3 years. How much interest is earned?',
          120,
          [
            'Use I = P × r × t: 1000 × 0.04 × 3.',
            '1000 × 0.04 = 40 per year, and 40 × 3 = 120.',
            'The interest earned is 120 dollars.',
          ],
          'Simple interest uses the starting amount every year.',
        ),
        x.wp(
          'A compound account holds \$1,000 at 10 percent per year for 2 years. What is the total amount at the end?',
          1210,
          [
            'Year one: 1000 × 1.10 = 1100.',
            'Year two: 1100 × 1.10 = 1210.',
            'The total amount is 1210 dollars.',
          ],
          'Multiply the whole balance by 1 plus the rate each year.',
        ),
        x.wp(
          'A compound account holds \$1,000 at 5 percent per year for 2 years. What is the total amount at the end?',
          1102.5,
          [
            'Year one: 1000 × 1.05 = 1050.',
            'Year two: 1050 × 1.05 = 1102.5.',
            'The total amount is 1102.5 dollars.',
          ],
          'Multiply the whole balance by 1 plus the rate each year.',
        ),
        x.wp(
          'A simple interest account holds \$800 at 3 percent per year for 2 years. What is the total amount at the end?',
          848,
          [
            'Interest: 800 × 0.03 × 2 = 48.',
            'Add it on: 800 + 48 = 848.',
            'The total amount is 848 dollars.',
          ],
          'Find the simple interest, then add it on.',
        ),
        x.wp(
          'For \$1,000 at 10 percent over 2 years, compound interest totals \$210 and simple interest totals \$200. How much more does compounding earn?',
          10,
          [
            'Subtract the two interest totals: 210 $minus 200.',
            '210 $minus 200 = 10.',
            'Compounding earns 10 dollars more.',
          ],
          'Compare the two interest totals directly.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.financial, 'Percent change and budgeting');
    sets.add(x.set(
      'A Monthly Budget That Balances',
      'A student plans a monthly budget from allowance and chore money. Values in the budget appreciate, depreciate, and get split into percent parts, and what is left after expenses is what can be saved.',
      [
        x.wp(
          'Monthly money coming in is \$480, and the plan saves 25 percent of it. How much is saved?',
          120,
          [
            'Take 25 percent of 480: 0.25 × 480.',
            '0.25 × 480 = 120.',
            'The plan saves 120 dollars.',
          ],
          'Multiply the total by the percent as a decimal.',
        ),
        x.wp(
          'A used bike bought for \$400 appreciates by 15 percent as a collectible. What is its new value?',
          460,
          [
            'Find 15 percent of 400: 0.15 × 400 = 60.',
            'Add it on: 400 + 60 = 460.',
            'The new value is 460 dollars.',
          ],
          'Appreciation adds a percent of the value.',
        ),
        x.wp(
          'A games console bought for \$900 depreciates by 20 percent in a year. What is its value after a year?',
          720,
          [
            'Find 20 percent of 900: 0.20 × 900 = 180.',
            'Subtract: 900 $minus 180 = 720.',
            'The value after a year is 720 dollars.',
          ],
          'Depreciation subtracts a percent of the value.',
        ),
        x.wp(
          'A monthly budget is \$350. Expenses are \$120 for transit, \$85 for food, and \$45 for games. How much is left to save?',
          100,
          [
            'Add the expenses: 120 + 85 + 45 = 250.',
            'Subtract from the budget: 350 $minus 250 = 100.',
            '100 dollars is left to save.',
          ],
          'Total the expenses first, then subtract.',
        ),
        x.wp(
          'A savings jar grows from \$50 to \$65 in a month. What is the percent change?',
          30,
          [
            'The change is 65 $minus 50 = 15.',
            'Divide by the start: 15 ÷ 50 = 0.30.',
            'Multiply by 100: the percent change is 30 percent.',
          ],
          'Divide the change by the starting amount.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'EQAO style mixed review');
    sets.add(x.set(
      'Practice Test Week: Mixed Review',
      'It is practice test week at school, and the review booklet mixes every strand the way the EQAO does: a number question, an algebra question, a data question, a geometry question, and a percent question, one after another. Read each one for exactly what it asks.',
      [
        x.wp(
          'Practice question one: what is 3 to the power of 3?',
          27,
          [
            'Multiply three threes: 3 × 3 × 3.',
            '3 × 3 = 9, and 9 × 3 = 27.',
            'The answer is 27.',
          ],
          'The exponent counts the threes.',
        ),
        x.wp(
          'Practice question two: a line passes through (0, 1) and (2, 7). What is its slope?',
          3,
          [
            'Change in y: 7 $minus 1 = 6.',
            'Change in x: 2 $minus 0 = 2. Slope = 6 ÷ 2 = 3.',
            'The slope is 3.',
          ],
          'Slope is change in y over change in x.',
        ),
        x.wp(
          'Practice question three: what is the mean of 4, 8, 9, and 11?',
          8,
          [
            'Add the values: 4 + 8 + 9 + 11 = 32.',
            'Divide by the count: 32 ÷ 4 = 8.',
            'The mean is 8.',
          ],
          'Add them all, then divide by how many there are.',
        ),
        x.wp(
          'Practice question four: what is the area of a circle with radius 2 centimetres, using 3.14 for pi?',
          12.56,
          [
            'Square the radius: 2² = 4.',
            'Multiply by pi: 3.14 × 4 = 12.56.',
            'The area is 12.56 square centimetres.',
          ],
          'Square the radius first, then multiply by 3.14.',
        ),
        x.wp(
          'Practice question five: what is 20 percent of 150?',
          30,
          [
            'Take 20 percent of 150: 0.20 × 150.',
            '0.20 × 150 = 30.',
            'The answer is 30.',
          ],
          'Multiply by the percent as a decimal.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.algebra, 'Exam readiness: linear relations');
    sets.add(x.set(
      'Exam Week Sprint: Linear Relations',
      'Exam week has arrived, and the review plan is a busy one: short study blocks between family dinners and early nights. Every review question is about linear relations, so the plan is always the same: find the slope first, then the intercept, then answer what is asked.',
      [
        x.wp(
          'Review question one: for y = 4x + 3, what is y when x is 5?',
          23,
          [
            'Substitute x = 5: y = 4 × 5 + 3.',
            '4 × 5 = 20, and 20 + 3 = 23.',
            'y is 23.',
          ],
          'Substitute the value into the equation.',
        ),
        x.wp(
          'Review question two: a line passes through (1, 2) and (4, 14). What is its slope?',
          4,
          [
            'Change in y: 14 $minus 2 = 12.',
            'Change in x: 4 $minus 1 = 3. Slope = 12 ÷ 3 = 4.',
            'The slope is 4.',
          ],
          'Slope is change in y over change in x.',
        ),
        x.wp(
          'Review question three: what is the y intercept of y = 6x $minus 9?',
          -9,
          [
            'The y intercept is the constant term, the value when x is 0.',
            'y = 6 × 0 $minus 9 = ${_n(-9)}.',
            'The y intercept is ${_n(-9)}.',
          ],
          'Set x to 0.',
        ),
        x.wp(
          'Review question four: for y = 3x $minus 12, at what value of x does y equal 0?',
          4,
          [
            'Set y to 0: 0 = 3x $minus 12.',
            'Add 12: 12 = 3x. Divide by 3: x = 4.',
            'y equals 0 when x is 4.',
          ],
          'Set y to 0 and solve.',
        ),
        x.wp(
          'Review question five: a line is parallel to y = 5x + 2. What is its slope?',
          5,
          [
            'Parallel lines have equal slopes.',
            'The given slope is 5.',
            'The parallel line has slope 5.',
          ],
          'Parallel lines share a slope.',
        ),
      ],
    ));
  }

  {
    final x = b(Strand.number, 'Exam readiness: number sense');
    sets.add(x.set(
      'Exam Week Sprint: Number Sense',
      'The second exam week review block is number sense, squeezed into short evening sessions before an early bedtime. The questions mix exponents, roots, integers, and percents, so estimating first and keeping signs straight is the plan.',
      [
        x.wp(
          'Review question one: what is 2² × 2³?',
          32,
          [
            'Same base, so add the exponents: 2² × 2³ = 2⁵.',
            '2⁵ = 32.',
            'The answer is 32.',
          ],
          'Multiplying powers with the same base adds the exponents.',
        ),
        x.wp(
          'Review question two: what is the square root of 225?',
          15,
          [
            'Find the number that multiplies by itself to give 225.',
            '15 × 15 = 225.',
            'The square root of 225 is 15.',
          ],
          'A square root undoes squaring.',
        ),
        x.wp(
          'Review question three: what is ${_n(-6)} + 14 $minus 3?',
          5,
          [
            'Work left to right: ${_n(-6)} + 14 = 8.',
            'Then 8 $minus 3 = 5.',
            'The answer is 5.',
          ],
          'Add and subtract from left to right.',
        ),
        x.wp(
          'Review question four: what is 35 percent of 120?',
          42,
          [
            'Take 35 percent of 120: 0.35 × 120.',
            '0.35 × 120 = 42.',
            'The answer is 42.',
          ],
          'Multiply by the percent as a decimal.',
        ),
        x.wp(
          'Review question five: what is 3.5 × 10³ in standard form?',
          3500,
          [
            'The power of 3 moves the decimal point 3 places right.',
            '3.5 becomes 3500.',
            'The answer is 3500.',
          ],
          'The exponent counts the decimal moves.',
        ),
      ],
    ));
  }

  return sets;
}
