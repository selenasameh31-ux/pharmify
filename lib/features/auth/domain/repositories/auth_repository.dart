import '../entities/app_user.dart';

abstract class AuthRepository {
  Future<AppUser?> restoreSession();
  Future<AppUser> signIn(String email, String password);
  Future<AppUser> signUp(String name, String email, String password);
  Future<void> signOut();

  Future<void> sendPasswordReset(String email);

  Future<AppUser> signInWithGoogle();
}
