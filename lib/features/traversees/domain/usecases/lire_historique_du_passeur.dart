// Cas d'usage (story 7) : lire les traversées d'un passeur (ouvert à tous les rôles).
import '../entities/traversee.dart';
import '../repositories/traversees_repository.dart';

class LireHistoriqueDuPasseur {
  LireHistoriqueDuPasseur(this._repository);

  final TraverseesRepository _repository;

  Future<List<Traversee>> call(int passeurId) =>
      _repository.duPasseur(passeurId);
}
