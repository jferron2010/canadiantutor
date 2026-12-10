// The parent zone: dashboard per child, the weekly report,
// export and import, profile locks, and parent settings.
// Reached only through the grown up gate.

import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models.dart';
import '../services.dart';
import '../speech.dart';
import 'dashboard_data.dart';
import 'export_import.dart';
import 'parent_store.dart';
import 'report_pdf.dart';
import 'web_storage.dart';

class ParentZoneScreen extends StatefulWidget {
  final ProfileStore store;
  final ParentStore parentStore;

  const ParentZoneScreen({
    super.key,
    required this.store,
    required this.parentStore,
  });

  @override
  State<ParentZoneScreen> createState() => _ParentZoneScreenState();
}

class _ParentZoneScreenState extends State<ParentZoneScreen> {
  List<(String, ProgressService)> _children = [];
  String? _selectedId;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final children = <(String, ProgressService)>[];
    for (final id in widget.store.profileIds) {
      children.add((id, await ProgressService.loadFor(id)));
    }
    if (!mounted) return;
    setState(() {
      _children = children;
      _selectedId = _selectedId ?? widget.store.activeProfileId;
      if (_selectedId == null && children.isNotEmpty) {
        _selectedId = children.first.$1;
      }
      _loading = false;
    });
  }

  (String, ProgressService)? get _selected {
    for (final child in _children) {
      if (child.$1 == _selectedId) return child;
    }
    return _children.isEmpty ? null : _children.first;
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _shareReport(ChildDashboard dashboard) async {
    final bytes = await const PdfWeeklyReportBuilder().buildPdf(dashboard);
    await Printing.sharePdf(
      bytes: Uint8List.fromList(bytes),
      filename: 'weekly_report_${dashboard.childName}.pdf',
    );
  }

  Future<void> _previewReport(ChildDashboard dashboard) async {
    final bytes = await const PdfWeeklyReportBuilder().buildPdf(dashboard);
    await Printing.layoutPdf(onLayout: (_) async => Uint8List.fromList(bytes));
  }

  Future<void> _export(String profileId, String childName) async {
    final raw = await SharedPreferences.getInstance();
    final json = exportProfileJson(raw, profileId);
    final safeName = childName.replaceAll(RegExp(r'[^A-Za-z0-9]'), '_');
    await Share.shareXFiles([
      XFile.fromData(
        utf8.encode(json),
        name: '${safeName}_progress.json',
        mimeType: 'application/json',
      ),
    ], text: 'Progress export for $childName');
  }

  Future<void> _import(String targetId, String targetName) async {
    final picked = await FilePicker.pickFiles();
    if (picked.isEmpty) return;
    final bytes = await picked.first.readAsBytes();
    final text = utf8.decode(bytes, allowMalformed: true);
    if (!isValidExportJson(text)) {
      _snack('That file is not a progress export from this app.');
      return;
    }
    final sourceId = exportedProfileId(text) ?? 'another device';
    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Replace progress?'),
        content: Text(
          'This replaces all saved progress for $targetName with the '
          'progress in the chosen file, which came from profile '
          '$sourceId. A backup of the current progress is saved first '
          'and kept in the parent zone storage.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Replace progress'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final raw = await SharedPreferences.getInstance();
    try {
      final count = await importProfileJson(
        raw,
        text,
        targetProfileId: targetId,
        parentStore: widget.parentStore,
      );
      await _load();
      _snack('Progress restored. $count saved values were imported.');
    } on FormatException catch (e) {
      _snack(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent zone')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const _WebStorageWarning(),
                if (_children.isEmpty)
                  const Text(
                    'No child profiles yet. Add a child first, then '
                    'come back here for reports and settings.',
                  )
                else ...[
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final (id, progress) in _children)
                        ChoiceChip(
                          label: Text(progress.profile.name),
                          selected: _selected?.$1 == id,
                          onSelected: (_) => setState(() => _selectedId = id),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_selected != null)
                    _DashboardView(
                      key: ValueKey(_selected!.$1),
                      profileId: _selected!.$1,
                      progress: _selected!.$2,
                      parentStore: widget.parentStore,
                      onShareReport: _shareReport,
                      onPreviewReport: _previewReport,
                      onExport: () =>
                          _export(_selected!.$1, _selected!.$2.profile.name),
                      onImport: () =>
                          _import(_selected!.$1, _selected!.$2.profile.name),
                    ),
                ],
                const SizedBox(height: 16),
                _ParentSettingsCard(parentStore: widget.parentStore),
              ],
            ),
    );
  }
}

class _WebStorageWarning extends StatelessWidget {
  const _WebStorageWarning();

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

class _DashboardView extends StatelessWidget {
  final String profileId;
  final ProgressService progress;
  final ParentStore parentStore;
  final void Function(ChildDashboard dashboard) onShareReport;
  final void Function(ChildDashboard dashboard) onPreviewReport;
  final VoidCallback onExport;
  final VoidCallback onImport;

  const _DashboardView({
    super.key,
    required this.profileId,
    required this.progress,
    required this.parentStore,
    required this.onShareReport,
    required this.onPreviewReport,
    required this.onExport,
    required this.onImport,
  });

  Widget _row(String label, String value) {
    // Both sides flex: a long value measured at its natural
    // width used to leave the label zero width, so the label
    // wrapped letter by letter down the card.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: Text(label)),
          const SizedBox(width: 12),
          Flexible(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = buildDashboard(profileId: profileId, progress: progress);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _section('${dashboard.childName} at a glance', [
          _row('Grade', dashboard.grade.label),
          _row(
            'Topics completed',
            '${dashboard.topicsCompleted} of ${dashboard.topicsTotal}',
          ),
          _row(
            'Word problems solved',
            '${dashboard.wordProblemsSolved} of '
                '${dashboard.wordProblemsTotal}',
          ),
          _row('Sprites earned', '${dashboard.spritesEarned}'),
          if (dashboard.mostRecentSpriteName != null)
            _row('Most recent sprite', dashboard.mostRecentSpriteName!),
          _row('Bosses beaten', '${dashboard.bossesBeaten}'),
          for (final band in AgeBand.values)
            if ((dashboard.bossesBeatenByBand[band] ?? 0) > 0)
              _row(
                'Bosses beaten, ${band.label}',
                '${dashboard.bossesBeatenByBand[band]}',
              ),
        ]),
        _section('Accuracy by strand', [
          if (dashboard.totalAttempted == 0)
            const Text('No questions answered yet.')
          else ...[
            _row(
              'Overall',
              '${dashboard.overallPercent} percent '
                  '(${dashboard.totalCorrect} of '
                  '${dashboard.totalAttempted})',
            ),
            for (final row in dashboard.strandAccuracy)
              _row(
                row.strand.label,
                row.total == 0
                    ? 'Not started yet'
                    : '${row.percent} percent (${row.correct} of '
                          '${row.total})',
              ),
          ],
        ]),
        _section('This week', [
          _row('Practice days', '${dashboard.practiceDaysThisWeek} of 7'),
          _row('Questions answered', '${dashboard.questionsThisWeek}'),
          _row(
            'Practice time',
            'About ${dashboard.estimatedMinutesThisWeek} minutes '
                '(an estimate)',
          ),
          const Text(
            'The time is an estimate. It counts the questions answered '
            'this week and allows 45 seconds for each one.',
            style: TextStyle(fontSize: 12),
          ),
          _row('Practice days in total', '${dashboard.practiceDaysTotal}'),
          _row('Day streak', '${dashboard.dayStreak}'),
          _row('Best run of correct answers', '${dashboard.bestRun}'),
          _row('Current run of correct answers', '${dashboard.currentRun}'),
        ]),
        _section('Encouragement', [
          _row('Sessions this week', '${dashboard.sessionsThisWeek}'),
          _row('Best streak of correct answers', '${dashboard.bestRun}'),
          _row('Comebacks after a wrong first try', '${dashboard.comebacks}'),
          _row(
            'Topics finished after missed questions',
            '${dashboard.topicsPushedThrough}',
          ),
          if (dashboard.unfinishedRunTopic != null)
            _row('Left unfinished', dashboard.unfinishedRunTopic!)
          else
            const Text('No run was left unfinished.'),
        ]),
        _section('Struggle spots', [
          if (dashboard.struggleSpots.isEmpty)
            const Text('No topic stands out as a struggle spot right now.')
          else
            for (final spot in dashboard.struggleSpots)
              _row(
                '${spot.topic} (${spot.grade.label})',
                '${spot.correct} of ${spot.attempted} correct',
              ),
          if (dashboard.unfinishedRunTopic != null)
            Text(
              'A run in ${dashboard.unfinishedRunTopic} was left '
              'unfinished and is saved for later.',
            ),
        ]),
        _section('Weekly report', [
          const Text(
            'A one to two page PDF with this week\u2019s highlights, '
            'ready to preview, save, or share.',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              FilledButton(
                onPressed: () => onPreviewReport(dashboard),
                child: const Text('Preview report'),
              ),
              OutlinedButton(
                onPressed: () => onShareReport(dashboard),
                child: const Text('Share report'),
              ),
            ],
          ),
        ]),
        _section('Export and import', [
          const Text(
            'Export saves every part of this child\u2019s progress into '
            'one file. Import restores such a file into this profile. '
            'A backup of the current progress is saved before any '
            'import replaces it.',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              FilledButton(
                onPressed: onExport,
                child: const Text('Export progress'),
              ),
              OutlinedButton(
                onPressed: onImport,
                child: const Text('Import progress'),
              ),
            ],
          ),
        ]),
        _LockSettingsCard(
          key: ValueKey('lock_$profileId'),
          profileId: profileId,
          childName: dashboard.childName,
          parentStore: parentStore,
        ),
        _SpeechSettingsCard(
          key: ValueKey('speech_$profileId'),
          progress: progress,
        ),
      ],
    );
  }
}

/// The read aloud speed for one child: Slow or Normal.
/// Saved into the child's own profile the moment it is
/// tapped, the same store the child facing Settings uses.
class _SpeechSettingsCard extends StatefulWidget {
  final ProgressService progress;

  const _SpeechSettingsCard({super.key, required this.progress});

  @override
  State<_SpeechSettingsCard> createState() => _SpeechSettingsCardState();
}

class _SpeechSettingsCardState extends State<_SpeechSettingsCard> {
  late SpeechSpeed _speed;

  @override
  void initState() {
    super.initState();
    _speed = widget.progress.speechSpeed;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Listening speed',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'The listen button reads lessons and questions aloud '
              'at this speed. Slow is the starting speed for '
              'grades 1 to 3 and Normal from grade 4 up, until '
              'someone chooses here or in the child settings.',
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                for (final speed in SpeechSpeed.values)
                  ChoiceChip(
                    label: Text(speed.label),
                    selected: _speed == speed,
                    onSelected: (_) async {
                      setState(() => _speed = speed);
                      await widget.progress.saveSpeechSpeed(speed);
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LockSettingsCard extends StatefulWidget {
  final String profileId;
  final String childName;
  final ParentStore parentStore;

  const _LockSettingsCard({
    super.key,
    required this.profileId,
    required this.childName,
    required this.parentStore,
  });

  @override
  State<_LockSettingsCard> createState() => _LockSettingsCardState();
}

class _LockSettingsCardState extends State<_LockSettingsCard> {
  late ProfileLockMode _mode;
  final List<String> _pictures = [];
  final _pinController = TextEditingController();
  final _pinConfirmController = TextEditingController();
  String? _message;

  @override
  void initState() {
    super.initState();
    final config = widget.parentStore.lockFor(widget.profileId);
    _mode = config.mode;
    _pictures.addAll(config.pictureSequence);
  }

  @override
  void dispose() {
    _pinController.dispose();
    _pinConfirmController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    switch (_mode) {
      case ProfileLockMode.none:
        await widget.parentStore.clearLock(widget.profileId);
        setState(() => _message = 'Lock removed.');
      case ProfileLockMode.picture:
        if (_pictures.length != 3) {
          setState(() => _message = 'Pick exactly three pictures, in order.');
          return;
        }
        await widget.parentStore.setLock(
          widget.profileId,
          ProfileLockConfig(
            mode: ProfileLockMode.picture,
            pictureSequence: List.of(_pictures),
          ),
        );
        setState(() => _message = 'Picture password saved.');
      case ProfileLockMode.pin:
        final pin = _pinController.text.trim();
        if (!PinHasher.isValidPinFormat(pin)) {
          setState(() => _message = 'Choose a PIN of four to six digits.');
          return;
        }
        if (pin != _pinConfirmController.text.trim()) {
          setState(() => _message = 'The two PINs do not match.');
          return;
        }
        await widget.parentStore.setLock(
          widget.profileId,
          ParentStore.pinLock(pin),
        );
        setState(() => _message = 'PIN lock saved.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Profile lock for ${widget.childName}',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              'Locks are optional and off unless you set one. A lock '
              'is asked for when this profile is picked. A grown up '
              'can always open it with the parent PIN.',
            ),
            const SizedBox(height: 8),
            DropdownButton<ProfileLockMode>(
              value: _mode,
              isExpanded: true,
              items: [
                for (final mode in ProfileLockMode.values)
                  DropdownMenuItem(value: mode, child: Text(mode.label)),
              ],
              onChanged: (mode) => setState(() {
                _mode = mode ?? ProfileLockMode.none;
                _message = null;
              }),
            ),
            if (_mode == ProfileLockMode.picture) ...[
              const Text('Tap three pictures in the order to use.'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final picture in lockPictures)
                    InkWell(
                      onTap: () {
                        if (_pictures.length >= 3) return;
                        setState(() => _pictures.add(picture.id));
                      },
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(picture.icon, size: 30),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _pictures.isEmpty
                    ? 'No pictures picked yet.'
                    : 'Picked so far: ${_pictures.map((id) => lockPictureById(id).label).join(', ')}',
              ),
              TextButton(
                onPressed: () => setState(_pictures.clear),
                child: const Text('Start over'),
              ),
            ],
            if (_mode == ProfileLockMode.pin) ...[
              TextField(
                controller: _pinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                decoration: const InputDecoration(
                  labelText: 'New lock PIN',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _pinConfirmController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                decoration: const InputDecoration(
                  labelText: 'Enter the lock PIN again',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
            if (_message != null) ...[
              const SizedBox(height: 8),
              Text(_message!),
            ],
            const SizedBox(height: 8),
            FilledButton(onPressed: _save, child: const Text('Save lock')),
          ],
        ),
      ),
    );
  }
}

class _ParentSettingsCard extends StatefulWidget {
  final ParentStore parentStore;

  const _ParentSettingsCard({required this.parentStore});

  @override
  State<_ParentSettingsCard> createState() => _ParentSettingsCardState();
}

class _ParentSettingsCardState extends State<_ParentSettingsCard> {
  late final TextEditingController _emailController;
  final _currentPinController = TextEditingController();
  final _newPinController = TextEditingController();
  String? _message;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(
      text: widget.parentStore.parentEmail,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _currentPinController.dispose();
    _newPinController.dispose();
    super.dispose();
  }

  Future<void> _saveEmail() async {
    await widget.parentStore.setParentEmail(_emailController.text);
    setState(() => _message = 'Email address saved.');
  }

  Future<void> _changePin() async {
    if (!widget.parentStore.verifyParentPin(
      _currentPinController.text.trim(),
    )) {
      setState(() => _message = 'The current PIN is not right.');
      return;
    }
    final next = _newPinController.text.trim();
    if (!PinHasher.isValidPinFormat(next)) {
      setState(() => _message = 'Choose a new PIN of four to six digits.');
      return;
    }
    await widget.parentStore.setParentPin(next);
    _currentPinController.clear();
    _newPinController.clear();
    setState(() => _message = 'Parent PIN changed.');
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Parent settings',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Parent email address',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Kept for a future version that may send the weekly '
              'report automatically. This version sends no email at '
              'all, and this address is stored only on this device.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _saveEmail,
              child: const Text('Save email address'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _currentPinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'Current parent PIN',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _newPinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'New parent PIN',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _changePin,
              child: const Text('Change parent PIN'),
            ),
            if (_message != null) ...[
              const SizedBox(height: 8),
              Text(_message!),
            ],
          ],
        ),
      ),
    );
  }
}
