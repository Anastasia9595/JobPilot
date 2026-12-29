import 'dart:async';

import 'package:jobpilot/data/repositories/auth_repository.dart';
import 'package:jobpilot/domain/models/auth_failure.dart';

/// In-memory AuthRepository for tests.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({bool signedIn = false}) : _signedIn = signedIn;

  bool _signedIn;
  final _controller = StreamController<bool>.broadcast();

  /// Set to make the next sign-in or sign-up fail.
  AuthFailure? failWith;

  /// Whether sign-up starts a session right away.
  bool signUpStartsSession = true;

  final List<String> calls = [];

  @override
  bool get isSignedIn => _signedIn;

  @override
  Stream<bool> get signedInChanges => _controller.stream;

  void _setSignedIn(bool value) {
    _signedIn = value;
    _controller.add(value);
  }

  @override
  Future<void> signIn(String email, String password) async {
    calls.add('signIn:$email');
    if (failWith != null) throw failWith!;
    _setSignedIn(true);
  }

  @override
  Future<bool> signUp(String email, String password) async {
    calls.add('signUp:$email');
    if (failWith != null) throw failWith!;
    if (signUpStartsSession) _setSignedIn(true);
    return signUpStartsSession;
  }

  @override
  Future<void> signOut() async {
    calls.add('signOut');
    _setSignedIn(false);
  }
}
