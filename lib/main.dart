// Canadian math tutor, grades 1 to 12, province packs,
// parent chosen themes. Offline, no account, no ads.
// One device can hold several child profiles, each with its
// own grade, province, theme, and progress.

import 'package:flutter/material.dart';

import 'models.dart';
import 'parent/gate.dart';
import 'parent/lock_challenge.dart';
import 'parent/parent_store.dart';
import 'parent/parent_zone.dart';
import 'screens/family.dart';
import 'screens/home.dart';
import 'services.dart';
import 'theme/game_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await ProfileStore.load();
  ProgressService? active;
  String? activeId;
  if (store.hasProfiles) {
    activeId = store.activeProfileId ?? store.profileIds.first;
    active = await ProgressService.loadFor(activeId);
    if (!active.hasProfile) active = null;
  }
  runApp(
    MathTutorApp(store: store, initialProgress: active, initialId: activeId),
  );
}

class MathTutorApp extends StatefulWidget {
  /// The family profile store. Loaded lazily when null, which
  /// is how widget tests enter with a ready made progress.
  final ProfileStore? store;
  final ProgressService? initialProgress;
  final String? initialId;

  const MathTutorApp({
    super.key,
    this.store,
    this.initialProgress,
    this.initialId,
  });

  @override
  State<MathTutorApp> createState() => _MathTutorAppState();
}

class _MathTutorAppState extends State<MathTutorApp> {
  ProgressService? _progress;
  String? _activeId;
  ProfileStore? _store;

  @override
  void initState() {
    super.initState();
    _progress = widget.initialProgress;
    _activeId = widget.initialId;
    _store = widget.store;
  }

  Future<ProfileStore> _ensureStore() async {
    return _store ??= await ProfileStore.load();
  }

  Future<void> _createProfile(Profile profile) async {
    final store = await _ensureStore();
    final id = await store.createProfileId();
    final progress = await ProgressService.loadFor(id);
    await progress.saveProfile(profile);
    if (!mounted) return;
    setState(() {
      _activeId = id;
      _progress = progress;
    });
  }

  Future<void> _switchTo(String id) async {
    final store = await _ensureStore();
    await store.setActiveProfileId(id);
    final progress = await ProgressService.loadFor(id);
    if (!mounted) return;
    setState(() {
      _activeId = id;
      _progress = progress;
    });
  }

  /// Open the parent zone through the grown up gate.
  Future<void> _openParents() async {
    final store = await _ensureStore();
    final parentStore = await ParentStore.load();
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ParentGateScreen(
          store: parentStore,
          zoneBuilder: (_) =>
              ParentZoneScreen(store: store, parentStore: parentStore),
        ),
      ),
    );
  }

  /// When a profile has a parent set lock, the lock must be
  /// opened before the child's space loads. Profiles with no
  /// lock pass straight through, exactly as before.
  Future<bool> _checkProfileLock(String id) async {
    final parentStore = await ParentStore.load();
    final config = parentStore.lockFor(id);
    if (!config.isLocked) return true;
    final progress = await ProgressService.loadFor(id);
    if (!mounted) return false;
    final opened = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => LockChallengeScreen(
          parentStore: parentStore,
          config: config,
          childName: progress.profile.name,
        ),
      ),
    );
    return opened ?? false;
  }

  Future<void> _openSwitcher() async {
    final store = await _ensureStore();
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProfileSwitcherScreen(
          store: store,
          onParents: _openParents,
          onSelect: (id) async {
            Navigator.of(context).pop();
            if (await _checkProfileLock(id)) {
              _switchTo(id);
            }
          },
          onAdd: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ChildSetupScreen(
                  title: 'Add a child',
                  onSave: (profile) {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                    _createProfile(profile);
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Math Tutor',
      debugShowCheckedModeBanner: false,
      theme: gameTheme(),
      // On a wide desktop screen the app stays a centred column instead
      // of stretching across the whole window. On a phone the column
      // is wider than the screen, so nothing changes there. The builder
      // wraps the navigator, so every screen, including pushed ones,
      // gets the same treatment.
      builder: (context, child) {
        return Container(
          color: GamePalette.background,
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: child,
          ),
        );
      },
      home: _progress == null || !_progress!.hasProfile
          ? ChildSetupScreen(onSave: _createProfile)
          : HomeScreen(
              key: ValueKey(_activeId),
              progress: _progress!,
              onSwitchProfile: _openSwitcher,
              onParents: _openParents,
            ),
    );
  }
}
