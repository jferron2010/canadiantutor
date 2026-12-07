// Non web platforms: storage persistence is handled by the
// operating system, so there is nothing to request and no
// warning to show.

import 'web_storage.dart';

Future<WebStorageStatus> checkWebStorage() async {
  return const WebStorageStatus(
    isWeb: false,
    persistRequested: false,
    persisted: true,
    warningNeeded: false,
    message: '',
  );
}
