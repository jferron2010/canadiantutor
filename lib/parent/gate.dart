// The grown up gate. It guards the parent zone only; a
// child's play is never behind this gate.
//
// First entry asks the parent to set a PIN of four to six
// digits and enter it a second time to confirm. Later
// entries ask for the PIN, and each wrong attempt adds a
// short wait before the next try is allowed.

import 'dart:async';

import 'package:flutter/material.dart';

import 'parent_store.dart';

class ParentGateScreen extends StatefulWidget {
  final ParentStore store;

  /// Builds the parent zone once the gate opens.
  final WidgetBuilder zoneBuilder;

  const ParentGateScreen({
    super.key,
    required this.store,
    required this.zoneBuilder,
  });

  @override
  State<ParentGateScreen> createState() => _ParentGateScreenState();
}

class _ParentGateScreenState extends State<ParentGateScreen> {
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _error;
  int _wrongAttempts = 0;
  int _waitSeconds = 0;
  Timer? _timer;

  bool get _settingUp => !widget.store.hasParentPin;

  @override
  void dispose() {
    _timer?.cancel();
    _pinController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _startWait() {
    _waitSeconds = _wrongAttempts * 2;
    if (_waitSeconds > 10) _waitSeconds = 10;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _waitSeconds--;
        if (_waitSeconds <= 0) timer.cancel();
      });
    });
  }

  Future<void> _submit() async {
    final pin = _pinController.text.trim();
    if (_settingUp) {
      if (!PinHasher.isValidPinFormat(pin)) {
        setState(() => _error = 'Choose a PIN of four to six digits.');
        return;
      }
      if (pin != _confirmController.text.trim()) {
        setState(() => _error = 'The two PINs do not match. Try again.');
        return;
      }
      await widget.store.setParentPin(pin);
      if (!mounted) return;
      _openZone();
      return;
    }
    if (widget.store.verifyParentPin(pin)) {
      _openZone();
      return;
    }
    setState(() {
      _wrongAttempts++;
      _error = 'That PIN is not right.';
      _pinController.clear();
    });
    _startWait();
  }

  void _openZone() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: widget.zoneBuilder),
    );
  }

  @override
  Widget build(BuildContext context) {
    final waiting = _waitSeconds > 0;
    return Scaffold(
      appBar: AppBar(title: const Text('Parents')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.lock, size: 44),
          const SizedBox(height: 12),
          Text(
            _settingUp ? 'Set a parent PIN' : 'Enter your parent PIN',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _settingUp
                ? 'This PIN opens the parent zone on this device. '
                    'Your child\u2019s learning is never locked by it.'
                : 'The parent zone holds progress reports, settings, '
                    'and profile locks for grown ups.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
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
          if (_settingUp) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _confirmController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'Enter the PIN again',
                border: OutlineInputBorder(),
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ],
          if (waiting) ...[
            const SizedBox(height: 8),
            Text(
              'Please wait $_waitSeconds seconds before trying again.',
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: waiting ? null : _submit,
              child: Text(_settingUp ? 'Save PIN and continue' : 'Open parent zone'),
            ),
          ),
        ],
      ),
    );
  }
}
