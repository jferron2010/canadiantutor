// The profile lock challenge shown at profile selection
// when a parent has set a lock on a child profile. Returns
// true when the child (or a parent, through the override)
// opens the lock, and false when the attempt is backed out
// of. A parent override always works with the parent PIN,
// whatever kind of lock the profile uses.

import 'package:flutter/material.dart';

import 'parent_store.dart';

class LockChallengeScreen extends StatefulWidget {
  final ParentStore parentStore;
  final ProfileLockConfig config;
  final String childName;

  const LockChallengeScreen({
    super.key,
    required this.parentStore,
    required this.config,
    required this.childName,
  });

  @override
  State<LockChallengeScreen> createState() => _LockChallengeScreenState();
}

class _LockChallengeScreenState extends State<LockChallengeScreen> {
  final List<String> _picked = [];
  final _pinController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _pickPicture(String id) {
    if (_picked.length >= 3) return;
    setState(() {
      _picked.add(id);
      _error = null;
    });
  }

  void _checkPicture() {
    if (widget.parentStore.verifyPictureSequence(widget.config, _picked)) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _picked.clear();
      _error = 'That is not the right picture order. Try again.';
    });
  }

  void _checkPin() {
    if (widget.parentStore.verifyLockPin(
      widget.config,
      _pinController.text.trim(),
    )) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _error = 'That PIN is not right.';
      _pinController.clear();
    });
  }

  Future<void> _parentOverride() async {
    final controller = TextEditingController();
    final entered = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Parent override'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: true,
          maxLength: 6,
          decoration: const InputDecoration(
            labelText: 'Parent PIN',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Open'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (entered == null || !mounted) return;
    if (widget.parentStore.hasParentPin &&
        widget.parentStore.verifyParentPin(entered)) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() => _error = 'That parent PIN is not right.');
  }

  @override
  Widget build(BuildContext context) {
    final isPicture = widget.config.mode == ProfileLockMode.picture;
    return Scaffold(
      appBar: AppBar(title: Text('${widget.childName}\u2019s lock')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            isPicture
                ? 'Tap your three pictures in the right order.'
                : 'Enter your PIN to start playing.',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          if (isPicture) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Icon(
                      i < _picked.length
                          ? Icons.circle
                          : Icons.circle_outlined,
                      size: 18,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final picture in lockPictures)
                  InkWell(
                    onTap: () => _pickPicture(picture.id),
                    child: Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(picture.icon, size: 38),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: () => setState(_picked.clear),
                  child: const Text('Start over'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: _picked.length == 3 ? _checkPicture : null,
                  child: const Text('Open'),
                ),
              ],
            ),
          ] else ...[
            TextField(
              controller: _pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'PIN',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 54,
              child: FilledButton(
                onPressed: _checkPin,
                child: const Text('Open'),
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          TextButton(
            onPressed: _parentOverride,
            child: const Text('A grown up can open this instead'),
          ),
        ],
      ),
    );
  }
}
