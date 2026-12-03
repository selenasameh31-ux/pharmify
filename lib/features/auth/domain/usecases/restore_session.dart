import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class RestoreSession {
  final AuthRepository _repo;
  const RestoreSession(this._repo);
  Future<AppUser?> call() => _repo.restoreSession();
}
