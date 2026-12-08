// Ten question practice runs.
//
// Every practice run is exactly 10 questions drawn from a
// pool: the pool is shuffled, items are taken in order, and
// when the pool holds fewer than 10 the shuffled pool cycles
// again with a fresh shuffle. The same exercise never appears
// twice in a row when the pool has at least two exercises, so
// repeats in small pools still feel varied.
//
// Callers that know how to read an item's question text pass
// textOf (and shapeOf): the run is then built from the pool
// deduped by question text, so when the pool holds at least
// as many distinct questions as the run is long, no question
// text ever repeats inside one run, and the ordering avoids
// placing the same question shape back to back whenever the
// drawn items allow a different shape next.

import 'dart:math';

/// Questions in one practice run.
const int runLength = 10;

/// First names that appear in question stories. Two questions
/// that differ only by one of these names are the same
/// question wearing a different hat, so the helpers below
/// treat them as one.
const Set<String> storyNames = {
  'ana',
  'ava',
  'ben',
  'cara',
  'dan',
  'emma',
  'ethan',
  'eve',
  'finn',
  'gia',
  'hal',
  'ivy',
  'jay',
  'kim',
  'liam',
  'lou',
  'lucas',
  'maya',
  'mia',
  'ned',
  'noah',
  'ola',
  'pam',
  'sam',
  'sara',
  'sofia',
  'zoe',
};

final RegExp _fractionPattern = RegExp(r'\d+/\d+');
final RegExp _numberPattern = RegExp(r'\d[\d,]*(\.\d+)?');
final RegExp _wordPattern = RegExp(r"[A-Za-z']+");

/// Replace every story name in [text] with a placeholder,
/// keeping the rest of the text, numbers included, untouched.
String _namesOut(String text) {
  return text.replaceAllMapped(_wordPattern, (match) {
    final word = match.group(0)!;
    return storyNames.contains(word.toLowerCase()) ? '@' : word;
  });
}

/// The identity of a question for variety: its text with story
/// names blanked out. Two questions whose name keys match
/// differ only by a name, so they count as the same question.
String questionNameKey(String question) =>
    _namesOut(question).replaceAll(RegExp(r'\s+'), ' ').trim();

/// The shape of a question: its text lowercased, with every
/// number replaced by # and every story name replaced by @.
/// Two questions with the same skeleton are one template with
/// different numbers or names plugged in.
String questionSkeleton(String question) {
  var s = question.toLowerCase();
  s = s.replaceAll(_fractionPattern, '#');
  s = s.replaceAll(_numberPattern, '#');
  s = _namesOut(s);
  return s.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// Build one run of [length] items from [pool].
///
/// Without [textOf] the pool is shuffled and taken in order.
/// When the pool is smaller than the run, reshuffled copies
/// cycle until the run is full, and the first item of each new
/// cycle is swapped away when it would repeat the previous
/// item. An empty pool gives an empty run.
///
/// With [textOf] the pool is first deduped by question text,
/// so a run never repeats a question text while unused
/// distinct questions remain: when the deduped pool is at
/// least [length] long, the run is [length] distinct texts.
/// With [shapeOf] the drawn items are then ordered so the
/// same shape never sits back to back when a different shape
/// is still available in the run.
List<T> buildRun<T>(
  List<T> pool, {
  int length = runLength,
  Random? random,
  String Function(T)? textOf,
  String Function(T)? shapeOf,
}) {
  if (pool.isEmpty || length <= 0) return <T>[];
  final rng = random ?? Random();

  if (textOf == null) {
    final run = <T>[];
    while (run.length < length) {
      final cycle = List<T>.of(pool)..shuffle(rng);
      if (run.isNotEmpty && cycle.length > 1 && cycle.first == run.last) {
        final swapAt = cycle.indexWhere((item) => item != run.last);
        if (swapAt > 0) {
          final first = cycle[0];
          cycle[0] = cycle[swapAt];
          cycle[swapAt] = first;
        }
      }
      for (final item in cycle) {
        if (run.length >= length) break;
        run.add(item);
      }
    }
    return run;
  }

  // Dedupe by question text, first occurrence wins. From here
  // the run cycles over distinct questions only.
  final seenTexts = <String>{};
  final unique = <T>[
    for (final item in pool)
      if (seenTexts.add(textOf(item))) item,
  ];
  final run = <T>[];
  while (run.length < length) {
    final cycle = List<T>.of(unique)..shuffle(rng);
    if (run.isNotEmpty && cycle.length > 1) {
      // Within a cycle every text is distinct, so a boundary
      // repeat is only possible when the cycle opens with the
      // text the run just ended on. Swap it away.
      if (textOf(cycle.first) == textOf(run.last)) {
        final swapAt =
            cycle.indexWhere((item) => textOf(item) != textOf(run.last));
        if (swapAt > 0) {
          final first = cycle[0];
          cycle[0] = cycle[swapAt];
          cycle[swapAt] = first;
        }
      }
    }
    for (final item in cycle) {
      if (run.length >= length) break;
      run.add(item);
    }
  }

  if (shapeOf == null) return run;
  // Greedy reorder: always take the next drawn item whose
  // shape differs from the previous item's shape when one is
  // available, so templates alternate instead of clumping.
  final remaining = List<T>.of(run);
  final ordered = <T>[];
  String? lastShape;
  while (remaining.isNotEmpty) {
    var pick = 0;
    if (lastShape != null) {
      final different =
          remaining.indexWhere((item) => shapeOf(item) != lastShape);
      if (different > 0) pick = different;
    }
    final item = remaining.removeAt(pick);
    ordered.add(item);
    lastShape = shapeOf(item);
  }
  return ordered;
}

/// A cycling deck for boss battle questions: draws every pool
/// item once per shuffle, then reshuffles, never repeating
/// the same item twice in a row across the reshuffle when
/// the pool has at least two items. When [textOf] is given
/// the deck is deduped by question text and the reshuffle
/// boundary avoids repeating the previous question text,
/// matching the guarantee buildRun makes for practice runs.
class CyclingDeck<T> {
  final List<T> _pool;
  final Random _rng;
  final String Function(T)? _textOf;
  List<T> _deck = <T>[];
  int _index = 0;
  T? _lastDrawn;

  CyclingDeck(List<T> pool, {Random? random, String Function(T)? textOf})
      : _pool = _dedupe(pool, textOf),
        _rng = random ?? Random(),
        _textOf = textOf {
    _reshuffle();
  }

  static List<T> _dedupe<T>(List<T> pool, String Function(T)? textOf) {
    if (textOf == null) return List<T>.of(pool);
    final seen = <String>{};
    return [
      for (final item in pool)
        if (seen.add(textOf(item))) item,
    ];
  }

  bool _sameAsLast(T item) {
    final last = _lastDrawn;
    if (last == null) return false;
    final textOf = _textOf;
    return textOf != null ? textOf(item) == textOf(last) : item == last;
  }

  void _reshuffle() {
    _deck = List<T>.of(_pool)..shuffle(_rng);
    if (_lastDrawn != null && _deck.length > 1 && _sameAsLast(_deck.first)) {
      final swapAt = _deck.indexWhere((item) => !_sameAsLast(item));
      if (swapAt > 0) {
        final first = _deck[0];
        _deck[0] = _deck[swapAt];
        _deck[swapAt] = first;
      }
    }
    _index = 0;
  }

  bool get isEmpty => _pool.isEmpty;

  /// The item at the top of the deck, without drawing it.
  T get current {
    if (_deck.isEmpty) throw StateError('deck is empty');
    return _deck[_index];
  }

  /// Move to the next item, reshuffling at the end of a cycle.
  void advance() {
    if (_deck.isEmpty) return;
    _lastDrawn = _deck[_index];
    _index++;
    if (_index >= _deck.length) _reshuffle();
  }
}
