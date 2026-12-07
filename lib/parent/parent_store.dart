// Family level storage for the parent zone: the grown up
// PIN, the parent email address kept for future digests,
// and the optional per child profile locks.
//
// The PIN is never stored in plain text. Each PIN is hashed
// with SHA 256 from the crypto package together with a
// random per PIN salt, and only the salt and the digest are
// kept on the device.

import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services.dart';

/// How a child profile is locked at selection time. Locks
/// are optional and off by default.
enum ProfileLockMode { none, picture, pin }

extension ProfileLockModeLabel on ProfileLockMode {
  String get label {
    switch (this) {
      case ProfileLockMode.none:
        return 'No lock';
      case ProfileLockMode.picture:
        return 'Picture password';
      case ProfileLockMode.pin:
        return 'PIN lock';
    }
  }

  String get key => name;
}

ProfileLockMode profileLockModeFromKey(String? key) {
  for (final mode in ProfileLockMode.values) {
    if (mode.key == key) return mode;
  }
  return ProfileLockMode.none;
}

/// One built in picture used by picture passwords. Pictures
/// are Material icons and simple shapes, never emoji.
class LockPicture {
  final String id;
  final IconData icon;
  final String label;

  const LockPicture(this.id, this.icon, this.label);
}

/// The small built in picture set for young kids. A picture
/// password is a sequence of three of these, in order.
const List<LockPicture> lockPictures = [
  LockPicture('star', Icons.star, 'Star'),
  LockPicture('heart', Icons.favorite, 'Heart'),
  LockPicture('cat', Icons.pets, 'Paw'),
  LockPicture('rocket', Icons.rocket_launch, 'Rocket'),
  LockPicture('music', Icons.music_note, 'Music note'),
  LockPicture('flower', Icons.local_florist, 'Flower'),
  LockPicture('bike', Icons.directions_bike, 'Bicycle'),
  LockPicture('anchor', Icons.anchor, 'Anchor'),
];

LockPicture lockPictureById(String id) {
  for (final picture in lockPictures) {
    if (picture.id == id) return picture;
  }
  return lockPictures.first;
}

/// The lock settings for one child profile.
class ProfileLockConfig {
  final ProfileLockMode mode;

  /// Picture ids in order, for picture mode. Always three
  /// entries when the mode is picture.
  final List<String> pictureSequence;

  /// Salted digest material for pin mode. Both fields are
  /// empty unless the mode is pin.
  final String pinSalt;
  final String pinHash;

  const ProfileLockConfig({
    this.mode = ProfileLockMode.none,
    this.pictureSequence = const [],
    this.pinSalt = '',
    this.pinHash = '',
  });

  bool get isLocked => mode != ProfileLockMode.none;

  Map<String, Object?> toJson() => {
    'mode': mode.key,
    'pictures': pictureSequence,
    'pinSalt': pinSalt,
    'pinHash': pinHash,
  };

  static ProfileLockConfig fromJson(Object? raw) {
    if (raw is! Map) return const ProfileLockConfig();
    try {
      return ProfileLockConfig(
        mode: profileLockModeFromKey(raw['mode'] as String?),
        pictureSequence: ((raw['pictures'] as List?) ?? const [])
            .cast<String>(),
        pinSalt: (raw['pinSalt'] as String?) ?? '',
        pinHash: (raw['pinHash'] as String?) ?? '',
      );
    } catch (_) {
      return const ProfileLockConfig();
    }
  }
}

/// Salted SHA 256 helpers shared by the parent PIN and the
/// per profile PIN locks.
class PinHasher {
  static String newSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return base64Url.encode(bytes);
  }

  static String hash(String pin, String salt) {
    return sha256.convert(utf8.encode('$salt::$pin')).toString();
  }

  /// Constant work comparison so a wrong guess reveals
  /// nothing through timing differences in the digest text.
  static bool matches(String pin, String salt, String expectedHash) {
    final actual = hash(pin, salt);
    if (actual.length != expectedHash.length) return false;
    var diff = 0;
    for (var i = 0; i < actual.length; i++) {
      diff |= actual.codeUnitAt(i) ^ expectedHash.codeUnitAt(i);
    }
    return diff == 0;
  }

  static bool isValidPinFormat(String pin) {
    if (pin.length < 4 || pin.length > 6) return false;
    return pin.codeUnits.every((c) => c >= 0x30 && c <= 0x39);
  }
}

/// Family level parent zone settings. Stored under the
/// 'parentzone.' prefix, separate from every child profile
/// and from the family profile list.
class ParentStore {
  final PrefixedPrefs prefs;

  ParentStore(this.prefs);

  static Future<ParentStore> load() async {
    final raw = await SharedPreferences.getInstance();
    return ParentStore(PrefixedPrefs(raw, 'parentzone.'));
  }

  /// Build a store over an existing preferences instance,
  /// which is how tests seed it.
  factory ParentStore.over(SharedPreferences raw) =>
      ParentStore(PrefixedPrefs(raw, 'parentzone.'));

  // The grown up PIN.

  bool get hasParentPin => (prefs.getString('pinHash') ?? '').isNotEmpty;

  Future<void> setParentPin(String pin) async {
    final salt = PinHasher.newSalt();
    await prefs.setString('pinSalt', salt);
    await prefs.setString('pinHash', PinHasher.hash(pin, salt));
  }

  bool verifyParentPin(String pin) {
    final salt = prefs.getString('pinSalt') ?? '';
    final hash = prefs.getString('pinHash') ?? '';
    if (salt.isEmpty || hash.isEmpty) return false;
    return PinHasher.matches(pin, salt, hash);
  }

  // Parent email, stored as groundwork for future automatic
  // weekly digests. This version never sends any email.

  String get parentEmail => prefs.getString('parentEmail') ?? '';

  Future<void> setParentEmail(String email) async {
    await prefs.setString('parentEmail', email.trim());
  }

  // Per profile locks.

  ProfileLockConfig lockFor(String profileId) {
    final raw = prefs.getString('lock_$profileId');
    if (raw == null) return const ProfileLockConfig();
    try {
      return ProfileLockConfig.fromJson(jsonDecode(raw));
    } catch (_) {
      return const ProfileLockConfig();
    }
  }

  Future<void> setLock(String profileId, ProfileLockConfig config) async {
    if (config.mode == ProfileLockMode.none) {
      await prefs.remove('lock_$profileId');
      return;
    }
    await prefs.setString('lock_$profileId', jsonEncode(config.toJson()));
  }

  Future<void> clearLock(String profileId) async {
    await prefs.remove('lock_$profileId');
  }

  /// Build a pin mode lock config for a profile.
  static ProfileLockConfig pinLock(String pin) {
    final salt = PinHasher.newSalt();
    return ProfileLockConfig(
      mode: ProfileLockMode.pin,
      pinSalt: salt,
      pinHash: PinHasher.hash(pin, salt),
    );
  }

  bool verifyLockPin(ProfileLockConfig config, String pin) {
    if (config.mode != ProfileLockMode.pin) return false;
    return PinHasher.matches(pin, config.pinSalt, config.pinHash);
  }

  bool verifyPictureSequence(
    ProfileLockConfig config,
    List<String> sequence,
  ) {
    if (config.mode != ProfileLockMode.picture) return false;
    if (sequence.length != config.pictureSequence.length) return false;
    for (var i = 0; i < sequence.length; i++) {
      if (sequence[i] != config.pictureSequence[i]) return false;
    }
    return true;
  }

  // Safety net backup written before any import overwrite.

  Future<void> saveImportBackup(String profileId, String json) async {
    await prefs.setString('importBackup_$profileId', json);
  }

  String? importBackup(String profileId) =>
      prefs.getString('importBackup_$profileId');
}
