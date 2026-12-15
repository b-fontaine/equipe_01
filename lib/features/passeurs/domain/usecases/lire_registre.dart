// Cas d'usage : lire le registre des passeurs (ouvert à tous les rôles).
import '../../../traversees/domain/entities/passeur.dart';
import '../repositories/passeurs_repository.dart';

class LireRegistre {
  LireRegistre(this._repository);

  final PasseursRepository _repository;

  Future<List<Passeur>> call() => _repository.tous();
}
