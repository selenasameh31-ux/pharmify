import '../repositories/catalog_seed_repository.dart';

class SeedCatalogIfEmpty {
  final CatalogSeedRepository _repo;
  const SeedCatalogIfEmpty(this._repo);
  Future<void> call() => _repo.seedIfEmpty();
}
