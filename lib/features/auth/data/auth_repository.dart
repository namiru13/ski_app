import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/auth/domain/auth_user.dart';

part 'auth_repository.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  throw UnimplementedError(
    'authRepositoryProvider must be overridden in main.dart',
  );
}

abstract class AuthRepository {
  Stream<AuthUser?> authStateChanges();

  AuthUser? get currentUser;

  Future<AuthUser> signInWithEmailAndPassword(String email, String password);

  Future<AuthUser> createUserWithEmailAndPassword(
    String email,
    String password,
  );

  Future<void> signOut();
}
