// Family setup: create a child profile with a name, a grade
// from 1 to 12, a province pack, and a theme pack. Every theme
// is offered to every child; the labels are guidance only.
// The switcher lets a parent move between children, add
// another child, or remove a profile.

import 'package:flutter/material.dart';

import '../models.dart';
import '../parent/web_storage.dart';
import '../provinces.dart';
import '../services.dart';
import '../theme/game_theme.dart';
import '../themes/theme_pack.dart';

class ChildSetupScreen extends StatefulWidget {
  /// Called with the finished profile when the family taps save.
  final void Function(Profile profile) onSave;
  final String title;

  const ChildSetupScreen({
    super.key,
    required this.onSave,
    this.title = 'Who is learning?',
  });

  @override
  State<ChildSetupScreen> createState() => _ChildSetupScreenState();
}

class _ChildSetupScreenState extends State<ChildSetupScreen> {
  final _nameController = TextEditingController();
  int _grade = 5;
  String _provinceId = 'ontario';
  String _themeId = 'arena';

  @override
  void initState() {
    super.initState();
    // The Start button enables from the name text, so the
    // screen must rebuild as the name is typed.
    _nameController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'First name',
              border: OutlineInputBorder(),
            ),
            textCapitalization: TextCapitalization.words,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 20),
          const Text(
            'Grade',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var g = 1; g <= 12; g++)
                ChoiceChip(
                  label: Text('$g'),
                  selected: _grade == g,
                  onSelected: (_) => setState(() => _grade = g),
                ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Province curriculum',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
          ),
          const SizedBox(height: 8),
          for (final pack in provincePacks)
            RadioListTile<String>(
              value: pack.id,
              groupValue: _provinceId,
              title: Text(pack.name),
              subtitle: Text('${pack.testName}  ·  ${pack.note}'),
              onChanged: pack.live
                  ? (v) => setState(() => _provinceId = v!)
                  : null,
            ),
          const SizedBox(height: 12),
          const Text(
            'Theme',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
          ),
          const SizedBox(height: 4),
          const Text(
            'Every theme teaches the same math. Pick whichever world sounds fun.',
            style: TextStyle(color: GamePalette.textSecondary),
          ),
          const SizedBox(height: 8),
          for (final pack in themePacks)
            RadioListTile<String>(
              value: pack.id,
              groupValue: _themeId,
              title: Text(pack.name),
              subtitle: Text(
                pack.live
                    ? '${pack.tagline} ${pack.recommendedLabel}.'
                    : 'Coming soon. ${pack.recommendedLabel}.',
              ),
              onChanged: pack.live
                  ? (v) => setState(() => _themeId = v!)
                  : null,
            ),
          const SizedBox(height: 20),
          SizedBox(
            height: 56,
            child: FilledButton(
              onPressed: () {
                final name = _nameController.text.trim();
                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Type a first name to start.'),
                    ),
                  );
                  return;
                }
                widget.onSave(
                  Profile(
                    name: name,
                    grade: gradeFromNumber(_grade),
                    provinceId: _provinceId,
                    themeId: _themeId,
                  ),
                );
              },
              child: const Text(
                'Start learning',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSwitcherScreen extends StatelessWidget {
  final ProfileStore store;

  /// Called with the chosen profile id.
  final void Function(String profileId) onSelect;

  /// Called when the family wants to add a child.
  final VoidCallback onAdd;

  /// Called when a grown up taps the Parents button. Null in
  /// tests and contexts with no parent zone wired up.
  final VoidCallback? onParents;

  const ProfileSwitcherScreen({
    super.key,
    required this.store,
    required this.onSelect,
    required this.onAdd,
    this.onParents,
  });

  Future<List<(String, Profile)>> _loadProfiles() async {
    final out = <(String, Profile)>[];
    for (final id in store.profileIds) {
      final progress = await ProgressService.loadFor(id);
      out.add((id, progress.profile));
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Who is playing?')),
      body: FutureBuilder<List<(String, Profile)>>(
        future: _loadProfiles(),
        builder: (context, snapshot) {
          final profiles = snapshot.data ?? const <(String, Profile)>[];
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const _WebStorageWarningCard(),
              for (final (id, profile) in profiles)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        profile.name.isEmpty
                            ? '?'
                            : profile.name.substring(0, 1).toUpperCase(),
                      ),
                    ),
                    title: Text(
                      profile.name,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      '${profile.grade.label}  ·  ${provinceById(profile.provinceId).name}  ·  ${themePackById(profile.themeId).name}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelect(id),
                  ),
                ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add another child'),
                onPressed: onAdd,
              ),
              if (onParents != null) ...[
                const SizedBox(height: 12),
                FilledButton.icon(
                  icon: const Icon(Icons.lock),
                  label: const Text('Parents'),
                  onPressed: onParents,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// On web, when the browser will not keep site data
/// permanently, progress may not be saved between visits.
/// This card explains that in plain words and points to the
/// export safety net in the parent zone. It renders nothing
/// on native platforms and nothing when storage is fine.
class _WebStorageWarningCard extends StatelessWidget {
  const _WebStorageWarningCard();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<WebStorageStatus>(
      future: checkWebStorage(),
      builder: (context, snapshot) {
        final status = snapshot.data;
        if (status == null || !status.warningNeeded) {
          return const SizedBox.shrink();
        }
        return Card(
          color: Theme.of(context).colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(status.message),
          ),
        );
      },
    );
  }
}
