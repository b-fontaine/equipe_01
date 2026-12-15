// Contrat d'accès au registre des passeurs : le domaine dit ce dont il a besoin, la couche data dit comment.
import '../../../traversees/domain/entities/passeur.dart';

abstract interface class PasseursRepository {
  /// Enregistre un passeur et le renvoie avec son identifiant.
  Future<Passeur> inscrire(Passeur passeur);

  /// Renvoie tous les passeurs, par ordre alphabétique de nom.
  Future<List<Passeur>> tous();
}
