// Delivery for encouragement moments: the companion sprite
// presents every moment. The sprite animates first with its
// rarity glow, then the text fades in. A tap skips and
// dismisses the moment at any point, and non choice moments
// dismiss themselves after a few seconds. Choice moments
// stay until the child picks one of the three struggle
// choices or taps to dismiss, because the choice is the
// point of that moment.
//
// Sound: the app has no sound effects or audio files, so
// the sound hook defaults to a muted no op. A hook only
// runs when the caller passes soundOn true, which the
// store defaults to false. Separately, when soundOn is
// true and the caller passes a speech speed, the card
// shows a listen button that reads the companion line
// aloud with the device speech engine.
// All user facing text avoids dashes, per the family rule.

import 'dart:async';

import 'package:flutter/material.dart';

import '../speech.dart';
import '../sprites/catalog.dart';
import '../sprites/sprite_view.dart';
import '../theme/game_theme.dart';
import 'encouragement_types.dart';

const String encouragementDismissHint = 'Tap to continue';

/// The default sound hook: muted, because the app ships no
/// sounds and no sound setting yet.
void mutedEncouragementSound() {}

class EncouragementView extends StatefulWidget {
  final EncMoment moment;

  /// The companion sprite presenting the moment, when the
  /// child has earned one.
  final SpriteDef? sprite;

  final VoidCallback onDismiss;

  /// Called when a struggle choice button is tapped.
  final ValueChanged<EncChoice>? onChoice;

  /// Sound gate: the hook runs only when this is true.
  final bool soundOn;
  final VoidCallback onSound;

  /// Read aloud speed for the companion line. When set,
  /// and the sound setting is on, a listen button appears
  /// on the card and reads the shown line aloud with the
  /// device speech engine. Null hides the button.
  final SpeechSpeed? speechSpeed;

  /// Test seam for the listen button's speech service.
  final SpeechService? speechService;

  /// How long a non choice moment stays before it dismisses
  /// itself.
  final Duration autoDismissAfter;

  const EncouragementView({
    super.key,
    required this.moment,
    required this.onDismiss,
    this.sprite,
    this.onChoice,
    this.soundOn = false,
    this.onSound = mutedEncouragementSound,
    this.speechSpeed,
    this.speechService,
    this.autoDismissAfter = const Duration(seconds: 7),
  });

  @override
  State<EncouragementView> createState() => _EncouragementViewState();
}

class _EncouragementViewState extends State<EncouragementView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade;
  Timer? _timer;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    _fade = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    // Animation first: the sprite plays, then the text fades
    // in behind it.
    Future<void>.delayed(const Duration(milliseconds: 350), () {
      if (mounted) _fade.forward();
    });
    if (widget.soundOn) widget.onSound();
    if (!widget.moment.isChoice) {
      _timer = Timer(widget.autoDismissAfter, _dismiss);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fade.dispose();
    super.dispose();
  }

  void _dismiss() {
    if (_dismissed || !mounted) return;
    _dismissed = true;
    _timer?.cancel();
    widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    final sprite = widget.sprite;
    final moment = widget.moment;
    final accent = moment.isCelebration
        ? GamePalette.gold
        : moment.kind == EncKind.struggle
        ? GamePalette.neonViolet
        : GamePalette.neonCyan;
    return GestureDetector(
      onTap: _dismiss,
      child: GameCard(
        accent: accent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (sprite != null)
                  SpriteView(
                    sprite: sprite,
                    size: 64,
                    animated: true,
                    animState: moment.isCelebration
                        ? SpriteAnimState.victory
                        : SpriteAnimState.idle,
                    animToken: 1,
                  )
                else
                  const Icon(
                    Icons.auto_awesome,
                    size: 44,
                    color: GamePalette.gold,
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: FadeTransition(
                    opacity: _fade,
                    child: Text(
                      moment.text,
                      style: const TextStyle(
                        color: GamePalette.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (widget.soundOn && widget.speechSpeed != null) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: SpeakButton(
                  text: moment.text,
                  speed: widget.speechSpeed!,
                  service: widget.speechService,
                  compact: true,
                ),
              ),
            ],
            if (moment.isChoice) ...[
              const SizedBox(height: 14),
              for (final choice in EncChoice.values) ...[
                GlowButton(
                  onPressed: () {
                    if (_dismissed) return;
                    _dismissed = true;
                    widget.onChoice?.call(choice);
                  },
                  color: choice == EncChoice.walkthrough
                      ? GamePalette.neonCyan
                      : choice == EncChoice.easierSet
                      ? GamePalette.neonGreen
                      : GamePalette.neonViolet,
                  child: Text(choice.label),
                ),
                const SizedBox(height: 4),
                Text(
                  choice.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: GamePalette.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ] else ...[
              const SizedBox(height: 8),
              const Text(
                encouragementDismissHint,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: GamePalette.textMuted,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Every user facing string here, for the no dash test.
List<String> allEncouragementViewStrings() {
  return [
    encouragementDismissHint,
    for (final c in EncChoice.values) c.label,
    for (final c in EncChoice.values) c.description,
  ];
}
