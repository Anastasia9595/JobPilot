import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/models/auth_failure.dart';

/// The only class that talks to Supabase Auth.
class AuthService {
  AuthService(this._auth);

  final GoTrueClient _auth;

  bool get isSignedIn => _auth.currentSession != null;

  Stream<bool> get signedInChanges =>
      _auth.onAuthStateChange.map((state) => state.session != null);

  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithPassword(email: email, password: password);
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    }
  }

  /// Returns true when a session started right away. False means the person
  /// still has to confirm their e-mail address.
  Future<bool> signUp(String email, String password) async {
    try {
      final response = await _auth.signUp(email: email, password: password);
      return response.session != null;
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    }
  }

  Future<void> signOut() => _auth.signOut();
}
