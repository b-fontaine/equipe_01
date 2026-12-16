// Cas d'usage protégé (stories 3 et 4) : seul le greffier juge une traversée, qui entre au registre.
// L'éclat est saisi par le greffier : aucun hasard ici. Le souffle, le renom et le rang du passeur
// ne changent pas encore : ce seront les stories 5 et 6.
import '../../../../core/domain/entities/passeur.dart';
import '../../../../core/domain/entities/route_de_traversee.dart';
import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../entities/traversee.dart';
import '../regles/juger_traversee.dart';
import '../repositories/traversees_repository.dart';

/// Erreur levée quand la route n'accepte plus de traversée.
class RouteFermee implements Exception {
  const RouteFermee();

  @override
  String toString() => 'Cette route est fermée.';
}

class JugerUneTraversee {
  JugerUneTraversee(this._repository, this._utilisateur);

  static const garde = RequireRole({Role.greffier});

  final TraverseesRepository _repository;
  final UtilisateurCourant _utilisateur;

  /// Juge la traversée et la renvoie avec son identifiant.
  ///
  /// Lève [AccesRefuse] si le rôle courant n'est pas greffier, [RouteFermee] si la route
  /// est fermée, [EclatInvalide] si l'éclat n'est pas entre 1 et 20 ; rien n'est alors enregistré.
  Future<Traversee> call({
    required Passeur passeur,
    required RouteDeTraversee route,
    required int eclat,
  }) async {
    garde.verifier(_utilisateur);
    if (route.statut == StatutDeRoute.fermee) throw const RouteFermee();

    final jugement = jugerTraversee(passeur, route, eclat);
    return _repository.enregistrer(
      Traversee(
        passeur: passeur,
        route: route,
        eclat: eclat,
        total: jugement.total,
        issue: jugement.issue,
        rangAvant: passeur.rang,
      ),
    );
  }
}
