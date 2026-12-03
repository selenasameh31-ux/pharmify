import '../entities/medicine.dart';

abstract class MedicinesRepository {
  Stream<List<Medicine>> watchMedicines();
  Future<void> saveMedicine(Medicine m);
  Future<void> deleteMedicine(String id);
}
