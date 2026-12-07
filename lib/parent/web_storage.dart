// Web storage persistence: request, detection, and the
// plain language warning shown when browser storage may
// not last between visits. All web specific code sits
// behind a conditional import, so Android and other native
// builds never see it.

import 'web_storage_stub.dart'
    if (dart.library.js_interop) 'web_storage_web.dart' as impl;

class WebStorageStatus {
  final bool isWeb;

  /// Whether a persistence request was made during the check.
  final bool persistRequested;

  /// Whether the browser reports storage as persistent.
  final bool persisted;

  /// Whether the plain language warning should be shown.
  final bool warningNeeded;

  /// The warning text, empty when no warning is needed.
  final String message;

  const WebStorageStatus({
    required this.isWeb,
    required this.persistRequested,
    required this.persisted,
    required this.warningNeeded,
    required this.message,
  });
}

/// On web, request persistent storage and detect likely non
/// persistent storage. On every other platform this reports
/// that no warning is needed.
Future<WebStorageStatus> checkWebStorage() => impl.checkWebStorage();
