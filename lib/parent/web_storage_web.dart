// Web only storage checks, built on package:web.
//
// Two things happen here:
// 1. Persistent storage is requested through
//    navigator.storage.persist, which asks the browser to
//    keep this site's data instead of evicting it under
//    storage pressure.
// 2. Likely non persistent storage is detected: when the
//    browser refuses persistence, the site is probably in a
//    private browsing window or under an eviction policy,
//    and saved progress may not survive between visits.
//
// A full move of the storage layer to IndexedDB was assessed
// and not done in this pass: SharedPreferences on web is the
// storage every existing profile already lives in, and
// swapping its backing store risks existing saves. The
// persistence request, this detection, the warning, and the
// export and import safety net cover the risk for now.

import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'web_storage.dart';

Future<WebStorageStatus> checkWebStorage() async {
  var persisted = false;
  var requested = false;
  try {
    final storage = web.window.navigator.storage;
    persisted = (await storage.persisted().toDart).toDart;
    if (!persisted) {
      requested = true;
      persisted = (await storage.persist().toDart).toDart;
    }
  } catch (_) {
    persisted = false;
  }
  if (persisted) {
    return WebStorageStatus(
      isWeb: true,
      persistRequested: requested,
      persisted: true,
      warningNeeded: false,
      message: '',
    );
  }
  return WebStorageStatus(
    isWeb: true,
    persistRequested: requested,
    persisted: false,
    warningNeeded: true,
    message:
        'This browser is not keeping site data permanently, which can '
        'happen in a private browsing window. Progress may not be saved '
        'between visits. Use Export in the parent zone to keep a safe '
        'copy of each child\u2019s progress, and open the app in a regular '
        'browser window for everyday use.',
  );
}
