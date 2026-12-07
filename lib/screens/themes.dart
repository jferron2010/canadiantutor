// Theme picker and the non battle capstone celebrations.
// Every pack shows in the picker. Live packs can be chosen by
// any child at any grade: the recommendation label is
// guidance, never a lock. Packs still in production show as
// coming soon so the roadmap is visible to families.

import 'package:flutter/material.dart';

import '../services.dart';
import '../theme/game_theme.dart';
import '../themes/theme_pack.dart';

class ThemePickerScreen extends StatelessWidget {
  final ProgressService progress;

  const ThemePickerScreen({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final current = progress.profile.themeId;
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a Theme')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Every theme teaches the same math. Pick the world you like best, and switch any time.',
            style: TextStyle(color: GamePalette.textSecondary, fontSize: 15),
          ),
          const SizedBox(height: 16),
          for (final pack in themePacks)
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (pack.heroArt != null)
                    Image.asset(
                      pack.heroArt!,
                      height: 130,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    title: Text(
                      pack.name,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      '${pack.tagline}\n${pack.recommendedLabel}',
                    ),
                    trailing: pack.id == current
                        ? const Icon(
                            Icons.check_circle,
                            color: GamePalette.neonGreen,
                            size: 30,
                          )
                        : pack.live
                            ? const Icon(
                                Icons.arrow_circle_right,
                                color: GamePalette.neonCyan,
                                size: 30,
                              )
                            : const Chip(label: Text('Coming soon')),
                    onTap: pack.live && pack.id != current
                        ? () async {
                            await progress.saveProfile(
                              progress.profile.copyWith(themeId: pack.id),
                            );
                            if (context.mounted) {
                              Navigator.of(context).pop();
                            }
                          }
                        : null,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Detective Agency capstone: the case board fills with clues
/// as topics finish, and a full meter cracks the case.
class DetectiveCaseScreen extends StatelessWidget {
  final ProgressService progress;

  const DetectiveCaseScreen({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final solved = progress.capstonesFor('detective');
    final ready = progress.battleAvailable;
    final topic = progress.battleEarningTopic;
    return Scaffold(
      appBar: AppBar(title: const Text('The Case Board')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/art/detective_board.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Case ${solved + 1}: The Missing Numbers',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ready
                        ? 'Every clue is on the board. This case is ready to crack.'
                        : 'Clues on the board: ${progress.battleCorrectSince} of ${progress.battleThreshold}. Finish more questions to pin the next clue.',
                    style: const TextStyle(
                      color: GamePalette.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                  if (topic != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Freshest clue came from: $topic',
                      style: const TextStyle(
                        color: GamePalette.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    'Cases solved so far: $solved',
                    style: const TextStyle(
                      color: GamePalette.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (ready)
            SizedBox(
              height: 56,
              child: FilledButton.icon(
                icon: const Icon(Icons.search),
                label: const Text(
                  'Crack the case',
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () async {
                  await progress.recordCapstoneCelebrated('detective');
                  if (context.mounted) {
                    showDialog<void>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Case solved!'),
                        content: const Text(
                          'Sharp work, detective. The board is clear and a brand new case is already waiting.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pop(),
                            child: const Text('Back to work'),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
        ],
      ),
    );
  }
}

/// Garden Friends capstone: correct answers grow the garden,
/// and a full meter triggers the big bloom.
class GardenScreen extends StatelessWidget {
  final ProgressService progress;

  const GardenScreen({super.key, required this.progress});

  static const _stages = [
    'A tiny seed is sleeping in the soil.',
    'A green sprout is peeking out.',
    'Leaves are opening to the sun.',
    'Buds are forming on every stem.',
    'The garden is ready for its big bloom!',
  ];

  @override
  Widget build(BuildContext context) {
    final blooms = progress.capstonesFor('garden');
    final ready = progress.battleAvailable;
    final stageIndex = ready
        ? _stages.length - 1
        : (progress.battleCorrectSince * (_stages.length - 1) /
                  progress.battleThreshold)
              .floor()
              .clamp(0, _stages.length - 2);
    return Scaffold(
      appBar: AppBar(title: const Text('My Garden')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/art/garden_bg.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final art in [
                'assets/art/garden_bunny.png',
                'assets/art/garden_bird.png',
                'assets/art/garden_fox.png',
                'assets/art/garden_flowers.png',
              ])
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    art,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Garden growth',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _stages[stageIndex],
                    style: const TextStyle(
                      color: GamePalette.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Seeds planted: ${progress.battleCorrectSince} of ${progress.battleThreshold} for the next bloom. Big blooms so far: $blooms.',
                    style: const TextStyle(
                      color: GamePalette.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (ready)
            SizedBox(
              height: 56,
              child: FilledButton.icon(
                icon: const Icon(Icons.local_florist),
                label: const Text(
                  'Bloom the garden',
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () async {
                  await progress.recordCapstoneCelebrated('garden');
                  if (context.mounted) {
                    showDialog<void>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Big bloom!'),
                        content: const Text(
                          'The whole garden burst into flower, and your animal friends came to see. A new patch is ready to plant.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pop(),
                            child: const Text('Keep growing'),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
        ],
      ),
    );
  }
}
