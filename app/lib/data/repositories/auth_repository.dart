import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';

/// Single source of truth for "who is signed in".
abstract class AuthRepository {
  bool get isSignedIn;

  /// Emits true on sign-in and false on sign-out.
  Stream<bool> get signedInChanges;

  Future<void> signIn(String email, String password);

  /// Returns true when a session started right away, false when the e-mail
  /// address must be confirmed first.
  Future<bool> signUp(String email, String password);

  Future<void> signOut();
}

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._service);

  final AuthService _service;

  @override
  bool get isSignedIn => _service.isSignedIn;

  @override
  Stream<bool> get signedInChanges => _service.signedInChanges;

  @override
  Future<void> signIn(String email, String password) =>
      _service.signIn(email, password);

  @override
  Future<bool> signUp(String email, String password) =>
      _service.signUp(email, password);

  @override
  Future<void> signOut() => _service.signOut();
}

/// Tests override this provider with a fake.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return SupabaseAuthRepository(
    AuthService(Supabase.instance.client.auth),
  );
});
