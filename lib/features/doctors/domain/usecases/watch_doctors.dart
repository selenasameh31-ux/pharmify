import '../entities/doctor.dart';
import '../repositories/doctors_repository.dart';

class WatchDoctors {
  final DoctorsRepository _repo;
  const WatchDoctors(this._repo);
  Stream<List<Doctor>> call() => _repo.watchDoctors();
}
