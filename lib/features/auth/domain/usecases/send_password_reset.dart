import '../repositories/auth_repository.dart';

class SendPasswordReset {
  final AuthRepository _repo;
  const SendPasswordReset(this._repo);
  Future<void> call(String email) => _repo.sendPasswordReset(email);
}
