import '../entities/doctor.dart';

abstract class DoctorsRepository {
  Stream<List<Doctor>> watchDoctors();
  Future<void> saveDoctor(Doctor d);
  Future<void> deleteDoctor(String id);
}
