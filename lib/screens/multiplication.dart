// Multiplication fluency track: pick a level, race 20
// questions against the ghost of your last run, and set a
// personal best with a perfect run. Timed pressure is a
// choice for grades 1 to 3: the untimed mode hides the clock
// and the ghost and just counts correct answers.

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../content/multiplication.dart';
import '../models.dart';
import '../services.dart';
import '../speech.dart';
import '../theme/game_theme.dart';

class MultiplicationHomeScreen extends StatelessWidget {
  final ProgressService progress;

  const MultiplicationHomeScreen({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final timedAllowed = !progress.profile.grade.timedOptional;
    return Scaffold(
      appBar: AppBar(title: const Text('Multiplication Track')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Race your own ghost. A perfect run in a faster time sets a new best.',
            style: TextStyle(color: GamePalette.textSecondary, fontSize: 15),
          ),
          const SizedBox(height: 16),
          for (final level in multLevels)
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: Text(
                  level.name,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Text(
                  '${level.detail}\n${level.recommendedLabel}'
                  '${progress.multBestMs(level.key) != null ? '\nBest: ${fmtStopwatch(progress.multBestMs(level.key)!)}' : ''}'
                  '${progress.multRuns(level.key) > 0 ? '  Runs: ${progress.multRuns(level.key)}' : ''}',
                ),
                trailing: const Icon(
                  Icons.play_circle_fill,
                  color: GamePalette.neonCyan,
                  size: 36,
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MultiplicationRunScreen(
                        progress: progress,
                        level: level,
                        timed: timedAllowed,
                      ),
                    ),
                  );
                },
              ),
            ),
          if (!timedAllowed)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                'Untimed mode is on for this grade. A parent can turn the clock on in practice settings later; for now, just enjoy the questions.',
                style: TextStyle(color: GamePalette.textMuted, fontSize: 13),
              ),
            ),
        ],
      ),
    );
  }
}

class MultiplicationRunScreen extends StatefulWidget {
  final ProgressService progress;
  final MultLevel level;
  final bool timed;

  const MultiplicationRunScreen({
    super.key,
    required this.progress,
    required this.level,
    required this.timed,
  });

  @override
  State<MultiplicationRunScreen> createState() =>
      _MultiplicationRunScreenState();
}

class _MultiplicationRunScreenState extends State<MultiplicationRunScreen> {
  late final List<MultQuestion> _questions;
  final _controller = TextEditingController();
  final _focus = FocusNode();
  final _stopwatch = Stopwatch();
  Timer? _ticker;
  int _index = 0;
  int _correct = 0;
  String? _feedback;
  bool _finished = false;
  bool _newBest = false;
  int _finalMs = 0;

  @override
  void initState() {
    super.initState();
    _questions = generateMultRun(widget.level.key, Random());
    _stopwatch.start();
    _ticker = Timer.periodic(const Duration(milliseconds: 100), (_) {
      if (mounted && !_finished) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _stopwatch.stop();
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_finished || _feedback != null) return;
    final q = _questions[_index];
    final typed = int.tryParse(_controller.text.trim());
    final right = typed == q.answer;
    if (right) _correct++;
    setState(() {
      _feedback = right
          ? 'Correct!'
          : 'It was ${q.prompt} = ${q.answer}.';
    });
    await Future.delayed(
      Duration(milliseconds: right ? 350 : 1100),
    );
    if (!mounted) return;
    _controller.clear();
    if (_index + 1 >= _questions.length) {
      _stopwatch.stop();
      _finalMs = _stopwatch.elapsedMilliseconds;
      final best = await widget.progress.recordMultRun(
        widget.level.key,
        _finalMs,
        _correct,
        _questions.length,
      );
      if (!mounted) return;
      setState(() {
        _finished = true;
        _newBest = best;
        _feedback = null;
      });
    } else {
      setState(() {
        _index++;
        _feedback = null;
      });
      _focus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _resultScreen(context);
    final ghostMs = widget.progress.multGhostMs(widget.level.key);
    final ghostF = widget.timed
        ? ghostFraction(_stopwatch.elapsedMilliseconds, ghostMs, _questions.length)
        : 0.0;
    final myF = _index / _questions.length;
    final q = _questions[_index];
    return Scaffold(
      appBar: AppBar(title: Text(widget.level.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: SpeakButton(
                text: 'What is ${q.prompt}?',
                speed: widget.progress.speechSpeed,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Question ${_index + 1} of ${_questions.length}',
              style: const TextStyle(
                color: GamePalette.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            if (widget.timed) ...[
              _raceBar('You', myF, GamePalette.neonCyan),
              const SizedBox(height: 6),
              _raceBar('Ghost', ghostF, GamePalette.neonViolet),
              const SizedBox(height: 8),
              Text(
                fmtStopwatch(_stopwatch.elapsedMilliseconds),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: GamePalette.textPrimary,
                ),
              ),
            ],
            const Spacer(),
            Text(
              q.prompt,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.w900,
                color: GamePalette.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              focusNode: _focus,
              autofocus: true,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
              decoration: const InputDecoration(
                hintText: 'Your answer',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 56,
              child: FilledButton(
                onPressed: _feedback == null ? _submit : null,
                child: const Text('Answer', style: TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 28,
              child: Text(
                _feedback ?? '',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: _feedback == 'Correct!'
                      ? GamePalette.neonGreen
                      : GamePalette.gold,
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _raceBar(String label, double fraction, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(
            label,
            style: const TextStyle(
              color: GamePalette.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: fraction.clamp(0, 1),
              minHeight: 10,
              backgroundColor: GamePalette.panelLight,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
      ],
    );
  }

  Widget _resultScreen(BuildContext context) {
    final best = widget.progress.multBestMs(widget.level.key);
    return Scaffold(
      appBar: AppBar(title: Text(widget.level.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'You got $_correct of ${_questions.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: GamePalette.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            if (widget.timed)
              Text(
                'Time: ${fmtStopwatch(_finalMs)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  color: GamePalette.textSecondary,
                ),
              ),
            if (_newBest)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text(
                  'New personal best!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: GamePalette.gold,
                  ),
                ),
              )
            else if (best != null && widget.timed)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  'Best: ${fmtStopwatch(best)}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    color: GamePalette.textMuted,
                  ),
                ),
              ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => MultiplicationRunScreen(
                      progress: widget.progress,
                      level: widget.level,
                      timed: widget.timed,
                    ),
                  ),
                );
              },
              child: const Text('Race again'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back to levels'),
            ),
          ],
        ),
      ),
    );
  }
}
