// Export and import of one child's complete progress.
//
// Export writes every key stored under the child's profile
// prefix, plus the profile record itself (which lives under
// the same prefix), into one JSON document. Every value
// carries an explicit type tag, so the round trip is
// lossless for every type SharedPreferences can hold: bool,
// int, double, String, and List<String>. In particular an
// int never comes back as a double.
//
// Import restores such a document into a chosen profile.
// Before anything is overwritten, the caller saves a backup
// of the current data through ParentStore.saveImportBackup.

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../services.dart';
import 'parent_store.dart';

/// Format marker and version for export documents.
const String exportFormat = 'canadianTutorProgress';
const int exportVersion = 1;

String profilePrefixFor(String profileId) => 'profile.$profileId.';

/// Encode one stored value with its type tag.
Map<String, Object?> encodeValue(Object? value) {
  if (value is bool) return {'t': 'bool', 'v': value};
  if (value is int) return {'t': 'int', 'v': value};
  if (value is double) return {'t': 'double', 'v': value};
  if (value is String) return {'t': 'string', 'v': value};
  if (value is List) return {'t': 'stringList', 'v': value.cast<String>()};
  throw ArgumentError('Unsupported stored value type: ${value.runtimeType}');
}

/// Decode one typed value written by [encodeValue].
Object? decodeValue(Object? raw) {
  if (raw is! Map) throw const FormatException('Bad value entry');
  final value = raw['v'];
  switch (raw['t']) {
    case 'bool':
      return value as bool;
    case 'int':
      return (value as num).toInt();
    case 'double':
      return (value as num).toDouble();
    case 'string':
      return value as String;
    case 'stringList':
      return (value as List).cast<String>();
  }
  throw FormatException('Unknown value type: ${raw['t']}');
}

/// Build the export JSON document for one child profile.
String exportProfileJson(SharedPreferences raw, String profileId) {
  final prefix = profilePrefixFor(profileId);
  final keys = raw.getKeys().where((k) => k.startsWith(prefix)).toList()
    ..sort();
  final values = <String, Object?>{};
  for (final key in keys) {
    values[key.substring(prefix.length)] = encodeValue(raw.get(key));
  }
  final profileProgress = ProgressService(raw, keyPrefix: prefix);
  final document = <String, Object?>{
    'format': exportFormat,
    'version': exportVersion,
    'profileId': profileId,
    'childName': profileProgress.hasProfile
        ? profileProgress.profile.name
        : '',
    'exportedAt': DateTime.now().toIso8601String(),
    'values': values,
  };
  return jsonEncode(document);
}

/// Read the profile id a document was exported from, or
/// null when the text is not a valid export document.
String? exportedProfileId(String jsonText) {
  try {
    final document = jsonDecode(jsonText);
    if (document is! Map) return null;
    if (document['format'] != exportFormat) return null;
    return document['profileId'] as String?;
  } catch (_) {
    return null;
  }
}

/// Whether the text parses as an export document of a
/// supported version with a values map.
bool isValidExportJson(String jsonText) {
  try {
    final document = jsonDecode(jsonText);
    if (document is! Map) return false;
    if (document['format'] != exportFormat) return false;
    if (document['version'] != exportVersion) return false;
    return document['values'] is Map;
  } catch (_) {
    return false;
  }
}

/// Restore an export document into [targetProfileId].
///
/// A backup of the target profile's current data is saved
/// into the parent store first, then every existing key
/// under the target prefix is removed and the document's
/// values are written. Returns the number of keys restored.
Future<int> importProfileJson(
  SharedPreferences raw,
  String jsonText, {
  required String targetProfileId,
  required ParentStore parentStore,
}) async {
  if (!isValidExportJson(jsonText)) {
    throw const FormatException('That file is not a progress export.');
  }
  final document = jsonDecode(jsonText) as Map;
  final values = (document['values'] as Map).cast<String, Object?>();

  // Decode everything before touching storage, so a bad
  // entry cannot leave a half restored profile behind.
  final decoded = <String, Object?>{};
  values.forEach((key, rawValue) {
    decoded[key] = decodeValue(rawValue);
  });

  // Backup of the current data before any overwrite.
  await parentStore.saveImportBackup(
    targetProfileId,
    exportProfileJson(raw, targetProfileId),
  );

  final target = PrefixedPrefs(raw, profilePrefixFor(targetProfileId));
  await target.clear();
  for (final entry in decoded.entries) {
    final value = entry.value;
    if (value is bool) {
      await target.setBool(entry.key, value);
    } else if (value is int) {
      await target.setInt(entry.key, value);
    } else if (value is double) {
      await target.setDouble(entry.key, value);
    } else if (value is String) {
      await target.setString(entry.key, value);
    } else if (value is List<String>) {
      await target.setStringList(entry.key, value);
    }
  }
  await raw.reload();
  return decoded.length;
}
