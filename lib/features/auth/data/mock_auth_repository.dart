import 'dart:async';
import 'package:ski_app/features/auth/data/auth_repository.dart';
import 'package:ski_app/features/auth/domain/auth_user.dart';

class MockAuthRepository implements AuthRepository {
  MockAuthRepository() {
    // Initial state: logged out
    _controller.add(null);
  }

  final _controller = StreamController<AuthUser?>.broadcast();
  AuthUser? _currentUser;

  @override
  Stream<AuthUser?> authStateChanges() async* {
    // Emit the current user (null initially) immediately for GoRouter redirect logic.
    yield _currentUser;
    // Then forward any subsequent changes.
    yield* _controller.stream;
  }

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Future<AuthUser> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    if (password == 'error') {
      throw Exception('Invalid password');
    }
    final user = AuthUser(id: 'mock_id_123', email: email);
    _currentUser = user;
    _controller.add(user);
    return user;
  }

  @override
  Future<AuthUser> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    final user = AuthUser(
      id: 'mock_id_new_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
    );
    _currentUser = user;
    _controller.add(user);
    return user;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    _controller.add(null);
  }
}
