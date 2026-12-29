import 'dart:async';

import 'package:flutter/foundation.dart';

/// Tells go_router to re-run its redirect when the sign-in state changes.
class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier(Stream<bool> signedInChanges) {
    _subscription = signedInChanges.listen((_) => notifyListeners());
  }

  late final StreamSubscription<bool> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
