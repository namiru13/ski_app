import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;
import 'package:ski_app/features/auth/data/auth_repository.dart';
import 'package:ski_app/features/auth/domain/auth_user.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._supabaseClient);

  final SupabaseClient _supabaseClient;

  @override
  Stream<AuthUser?> authStateChanges() {
    return _supabaseClient.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user == null) return null;
      return _mapUser(user);
    });
  }

  @override
  AuthUser? get currentUser {
    final user = _supabaseClient.auth.currentUser;
    if (user == null) return null;
    return _mapUser(user);
  }

  @override
  Future<AuthUser> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final response = await _supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
    if (response.user == null) {
      throw Exception('Sign in failed');
    }
    return _mapUser(response.user!);
  }

  @override
  Future<AuthUser> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
    );
    if (response.user == null) {
      throw Exception('Sign up failed');
    }
    return _mapUser(response.user!);
  }

  @override
  Future<void> signOut() async {
    await _supabaseClient.auth.signOut();
  }

  AuthUser _mapUser(User user) {
    return AuthUser(id: user.id, email: user.email ?? '');
  }
}
