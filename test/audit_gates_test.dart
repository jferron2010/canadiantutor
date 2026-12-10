// Audit gates: permanent guards for the defect classes the
// December 2026 exhaustive audit found, so they fail the
// suite if they ever ship again.
//
// 1. Wrong keys: bare computation questions ("What is a op
//    b?") are recomputed with exact rational arithmetic and
//    compared with the stored answer, including the
//    "q remainder r" answer form.
// 2. Ambiguous multiple choice: no two options of one
//    question may carry the same numeric value, unless the
//    question wording demands a specific form (lowest terms,
//    a mixed number, and so on), where equal values in
//    different forms are the point of the question.
// 3. Precision guessing: a typed answer that is a rounding
//    of the exact value implied by its own steps must carry
//    a rounding instruction in the question text.
// 4. Word problem depth: every word problem topic pool
//    holds at least 10 distinct problems, and simulated
//    runs never repeat a question text.
// 5. Pinned regressions for the specific items the audit
//    caught, so they can never quietly return.

import 'dart:math';

import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/content/scenarios.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/practice_run.dart';
import 'package:canadian_tutor_app/screens/walkthrough.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// An exact rational number.
class Rat {
  final BigInt n;
  final BigInt d; // always positive

  Rat(this.n, this.d);

  factory Rat.fromInt(int v) => Rat(BigInt.from(v), BigInt.one);

  factory Rat.make(BigInt n, BigInt d) {
    if (d < BigInt.zero) {
      n = -n;
      d = -d;
    }
    final g = n.gcd(d);
    return Rat(n ~/ g, d ~/ g);
  }

  Rat operator +(Rat o) => Rat.make(n * o.d + o.n * d, d * o.d);
  Rat operator -(Rat o) => Rat.make(n * o.d - o.n * d, d * o.d);
  Rat operator *(Rat o) => Rat.make(n * o.n, d * o.d);
  Rat operator /(Rat o) => Rat.make(n * o.d, d * o.n);

  @override
  bool operator ==(Object other) =>
      other is Rat && n == other.n && d == other.d;

  @override
  int get hashCode => Object.hash(n, d);

  double get toDouble => n.toDouble() / d.toDouble();

  /// Rounds to [places] decimal places, halves away from zero,
  /// matching how the content rounds its keys.
  Rat roundTo(int places) {
    final scale = BigInt.from(10).pow(places);
    final scaled = n * scale;
    var q = scaled ~/ d;
    final r = (scaled - q * d).abs();
    if (r * BigInt.two >= d) {
      q += scaled >= BigInt.zero ? BigInt.one : -BigInt.one;
    }
    return Rat.make(q, scale);
  }

  @override
  String toString() => d == BigInt.one ? '$n' : '$n/$d';
}

final RegExp _intPattern = RegExp(r'^-?\d+$');
final RegExp _decPattern = RegExp(r'^-?\d+\.\d+$');
final RegExp _fracPattern = RegExp(r'^(-?\d+)/(\d+)$');
final RegExp _mixedPattern = RegExp(r'^(-?\d+)\s+(\d+)/(\d+)$');

/// Parses a numeric token: integer, decimal, fraction, or
/// mixed number. Returns null when the token is not numeric.
Rat? parseRat(String raw) {
  var s = raw.trim().replaceAll('−', '-').replaceAll(',', '');
  if (s.startsWith('\$')) s = s.substring(1);
  if (s.endsWith('°')) s = s.substring(0, s.length - 1);
  final mixed = _mixedPattern.firstMatch(s);
  if (mixed != null) {
    final whole = BigInt.parse(mixed.group(1)!);
    final num = BigInt.parse(mixed.group(2)!);
    final den = BigInt.parse(mixed.group(3)!);
    final sign = whole < BigInt.zero ? -BigInt.one : BigInt.one;
    return Rat.make(whole * den + sign * num, den);
  }
  final frac = _fracPattern.firstMatch(s);
  if (frac != null) {
    return Rat.make(BigInt.parse(frac.group(1)!), BigInt.parse(frac.group(2)!));
  }
  if (_intPattern.hasMatch(s)) return Rat.fromInt(int.parse(s));
  if (_decPattern.hasMatch(s)) {
    final neg = s.startsWith('-');
    final parts = s.replaceAll('-', '').split('.');
    final scale = BigInt.from(10).pow(parts[1].length);
    var value = BigInt.parse(parts[0]) * scale + BigInt.parse(parts[1]);
    if (neg) value = -value;
    return Rat.make(value, scale);
  }
  return null;
}

/// Decimal places in a decimal token, or null when it is not
/// a plain decimal.
int? decimalPlaces(String raw) {
  final s = raw.trim().replaceAll('−', '-');
  if (!_decPattern.hasMatch(s)) return null;
  return s.split('.')[1].length;
}

/// Parses an option or answer into a value, treating percents
/// as their fraction of 100 and stripping money and degree
/// marks. Returns null for non numeric text.
Rat? parseValue(String raw) {
  var s = raw.trim();
  if (s.endsWith('%')) {
    final base = parseRat(s.substring(0, s.length - 1));
    return base == null ? null : base / Rat.fromInt(100);
  }
  return parseRat(s);
}

const List<String> _roundingWords = [
  'round',
  'decimal place',
  'nearest',
  'to one decimal',
  'to two decimal',
];

bool hasRoundingInstruction(String question) {
  final q = question.toLowerCase();
  return _roundingWords.any(q.contains);
}

const List<String> _formWords = [
  'lowest terms',
  'simplest form',
  'mixed number',
  'improper fraction',
  'as a percent',
  'as a decimal',
  'as a fraction',
];

bool demandsForm(String question) {
  final q = question.toLowerCase();
  return _formWords.any(q.contains);
}

List<MathExercise> everyExercise() => [
  ...allExercises,
  for (final set in allScenarioSets) ...set.questions,
];

void main() {
  group('audit gates', () {
    test('bare computation questions recompute to their keys', () {
      final operand = r'(-?\d[\d,]*(?:\.\d+)?(?:\s+\d+/\d+)?|\d+/\d+)';
      final pattern = RegExp(
        '^(?:What is|Calculate|Work out|Evaluate|Find)\\s+'
        '$operand\\s*([+\\-−×÷])\\s*$operand\\s*[?.]?\$',
      );
      var checked = 0;
      for (final e in everyExercise()) {
        final q = e.question.replaceAll('−', '-').trim();
        final m = pattern.firstMatch(q);
        if (m == null) continue;
        final a = parseRat(m.group(1)!);
        final b = parseRat(m.group(3)!);
        if (a == null || b == null) continue;
        Rat? exact;
        switch (m.group(2)) {
          case '+':
            exact = a + b;
            break;
          case '-':
            exact = a - b;
            break;
          case '×':
            exact = a * b;
            break;
          case '÷':
            if (b.n == BigInt.zero) continue;
            exact = a / b;
            break;
        }
        if (exact == null) continue;
        final remainder = RegExp(r'^(\d+) remainder (\d+)$')
            .firstMatch(e.answer.trim());
        if (remainder != null && m.group(2) == '÷') {
          final qq = int.parse(remainder.group(1)!);
          final rr = int.parse(remainder.group(2)!);
          expect(
            Rat.fromInt(qq) * b + Rat.fromInt(rr),
            a,
            reason: '${e.id}: remainder key does not recompose',
          );
          expect(
            rr.toDouble(),
            lessThan(b.toDouble),
            reason: '${e.id}: remainder must be smaller than the divisor',
          );
          checked++;
          continue;
        }
        final key = parseValue(e.answer);
        if (key == null) continue;
        if (key == exact) {
          checked++;
          continue;
        }
        // A key that is a rounding of the exact value is the
        // rounding gate's business, not a wrong key.
        final places = decimalPlaces(e.answer) ?? 0;
        if (key == exact.roundTo(places)) continue;
        fail(
          '${e.id}: "${e.question}" recomputes to $exact '
          'but the key is "${e.answer}"',
        );
      }
      expect(
        checked,
        greaterThan(300),
        reason: 'the recomputation gate should cover hundreds of items',
      );
    });

    test('multiple choice options never duplicate a value', () {
      var checked = 0;
      for (final e in everyExercise()) {
        if (e.options.length < 2) continue;
        final values = [for (final o in e.options) parseValue(o)];
        if (values.any((v) => v == null)) continue;
        if (demandsForm(e.question)) continue;
        final seen = <Rat, String>{};
        for (var i = 0; i < e.options.length; i++) {
          final v = values[i]!;
          final prior = seen[v];
          expect(
            prior,
            isNull,
            reason:
                '${e.id}: options "$prior" and "${e.options[i]}" share the value $v in "${e.question}"',
          );
          seen[v] = e.options[i];
        }
        checked++;
      }
      expect(checked, greaterThan(1000));
    });

    test('typed roundings carry a rounding instruction', () {
      final fracToken = RegExp(r'(\d+)\s*/\s*(\d+)');
      final divToken = RegExp(r'(\d+(?:\.\d+)?)\s*÷\s*(\d+(?:\.\d+)?)');
      var flagged = <String>[];
      for (final e in everyExercise()) {
        if (e.options.isNotEmpty) continue;
        final key = parseValue(e.answer);
        final places = decimalPlaces(e.answer);
        if (key == null || places == null) continue;
        if (hasRoundingInstruction(e.question)) continue;
        var isRounding = false;
        for (final step in e.steps) {
          for (final m in fracToken.allMatches(step)) {
            final v = Rat.make(
              BigInt.parse(m.group(1)!),
              BigInt.parse(m.group(2)!),
            );
            if (v != key && v.roundTo(places) == key) isRounding = true;
          }
          for (final m in divToken.allMatches(step)) {
            final a = parseRat(m.group(1)!);
            final b = parseRat(m.group(2)!);
            if (a == null || b == null || b.n == BigInt.zero) continue;
            final v = a / b;
            if (v != key && v.roundTo(places) == key) isRounding = true;
          }
          for (final m in RegExp(r'\d+\.\d{3,}').allMatches(step)) {
            final v = parseRat(m.group(0)!);
            if (v != null && v != key && v.roundTo(places) == key) {
              isRounding = true;
            }
          }
        }
        if (isRounding) flagged.add(e.id);
      }
      expect(
        flagged,
        isEmpty,
        reason:
            'typed answers that are roundings without a rounding instruction: $flagged',
      );
    });

    test(
      'every word problem topic pool holds at least 10 distinct problems',
      () {
        final byTopic = <String, List<MathExercise>>{};
        for (final e in allExercises.where((e) => !e.isDrill)) {
          final key = '${e.grade.number}|${e.topic}';
          byTopic.putIfAbsent(key, () => []).add(e);
        }
        expect(byTopic.length, greaterThan(80));
        for (final entry in byTopic.entries) {
          final distinct = entry.value
              .map((e) => questionNameKey(e.question))
              .toSet();
          expect(
            distinct.length,
            greaterThanOrEqualTo(10),
            reason:
                '${entry.key} has ${distinct.length} distinct word problems',
          );
        }
      },
    );

    test('simulated word problem runs never repeat a question text', () {
      final byTopic = <String, List<MathExercise>>{};
      for (final e in allExercises.where((e) => !e.isDrill)) {
        final key = '${e.grade.number}|${e.topic}';
        byTopic.putIfAbsent(key, () => []).add(e);
      }
      for (final entry in byTopic.entries) {
        for (var seed = 0; seed < 10; seed++) {
          final run = buildRun(
            entry.value,
            random: Random(seed),
            textOf: (e) => e.question,
            shapeOf: (e) => questionSkeleton(e.question),
          );
          final texts = run.map((e) => e.question).toList();
          expect(
            texts.toSet().length,
            texts.length,
            reason: '${entry.key} seed $seed repeats a question text',
          );
        }
      }
    });

    test('pinned regressions from the December 2026 audit', () {
      final byId = {for (final e in everyExercise()) e.id: e};
      // The Grade 4 unit rate items: 9 divided by 6 is 1.50.
      expect(byId['g4best1']!.answerValue, 1.5);
      expect(byId['x4ur7']!.answerValue, 1.5);
      // Scientific notation keys are the exact values.
      expect(byId['x12pn6']!.answerValue, 0.005);
      expect(byId['x12pn8']!.answerValue, 0.025);
      // The pattern item must be solvable: the change from
      // the first to the fourth term divides by 3 exactly and
      // the key is that change.
      final pi = byId['x7pi6']!;
      // Strip ordinals like 4th first, so the term position
      // is not mistaken for a term value.
      final cleaned = pi.question
          .replaceAll('−', '-')
          .replaceAll(RegExp(r'\d+(st|nd|rd|th)\b'), '');
      final nums = RegExp(r'-?\d+')
          .allMatches(cleaned)
          .map((m) => int.parse(m.group(0)!))
          .toList();
      expect(nums.length, greaterThanOrEqualTo(2), reason: pi.question);
      final change = (nums[1] - nums[0]) / 3;
      expect(change, change.roundToDouble());
      expect(pi.answerValue, change);
      // The self contradictory item no longer pairs 0.13
      // with 12.5 percent.
      final fd = byId['x7fd7']!;
      expect(
        fd.question.contains('0.13') && fd.question.contains('12.5'),
        isFalse,
        reason: fd.question,
      );
    });

    testWidgets('walkthrough dialog fits a phone screen at every step', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // The drill with the longest walkthrough is the worst
      // case for dialog height.
      MathExercise? worst;
      var worstLength = 0;
      for (final e in allExercises.where((e) => e.isDrill)) {
        final steps = buildWalkthroughSteps(e);
        final length = steps.fold<int>(0, (sum, s) => sum + s.length);
        if (length > worstLength) {
          worstLength = length;
          worst = e;
        }
      }
      final target = worst!;
      final steps = buildWalkthroughSteps(target);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () => showWalkthroughDialog(context, target),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      // Pump frames by hand: game theme widgets may animate.
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(tester.takeException(), isNull);
      for (var i = 0; i < steps.length - 1; i++) {
        await tester.tap(find.text(walkthroughNextStep));
        for (var j = 0; j < 5; j++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(
          tester.takeException(),
          isNull,
          reason: 'overflow or error at walkthrough step ${i + 2}',
        );
      }
      expect(find.text(walkthroughBack), findsOneWidget);
    });
  });
}
