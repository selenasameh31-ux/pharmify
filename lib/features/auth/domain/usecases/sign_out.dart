import '../repositories/auth_repository.dart';

class SignOut {
  final AuthRepository _repo;
  const SignOut(this._repo);
  Future<void> call() => _repo.signOut();
}
