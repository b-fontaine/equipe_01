// Contrat d'accès au registre des traversées : le domaine dit ce dont il a besoin, la couche data dit comment.
import '../entities/traversee.dart';

abstract interface class TraverseesRepository {
  /// Enregistre une traversée et la renvoie avec son identifiant.
  Future<Traversee> enregistrer(Traversee traversee);

  /// Renvoie toutes les traversées, de la plus récente à la plus ancienne.
  Future<List<Traversee>> toutes();

  /// Renvoie les traversées du passeur [passeurId], de la plus récente à la plus ancienne.
  Future<List<Traversee>> duPasseur(int passeurId);
}
