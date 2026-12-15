// Cas d'usage protégé (story 2) : seul le greffier ouvre une route.
import '../../../../core/domain/entities/nature_de_peril.dart';
import '../../../../core/domain/entities/route_de_traversee.dart';
import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../repositories/routes_repository.dart';

/// Erreur levée quand une valeur saisie est refusée ; [message] dit laquelle.
class RouteInvalide implements Exception {
  const RouteInvalide(this.message);

  final String message;

  @override
  String toString() => message;
}

class OuvrirRoute {
  OuvrirRoute(this._repository, this._utilisateur);

  static const garde = RequireRole({Role.greffier});

  final RoutesRepository _repository;
  final UtilisateurCourant _utilisateur;

  /// Ouvre une route et la renvoie avec son identifiant.
  ///
  /// Un nombre nul veut dire que la saisie n'était pas un nombre entier.
  /// Lève [AccesRefuse] si le rôle courant n'est pas greffier, [RouteInvalide]
  /// si une valeur est refusée ; rien n'est alors enregistré.
  Future<RouteDeTraversee> call({
    required String titre,
    required NatureDePeril nature,
    required int? peril,
    required int? usure,
    required int? renomPromis,
  }) async {
    garde.verifier(_utilisateur);
    final titrePropre = titre.trim();
    if (titrePropre.isEmpty) {
      throw const RouteInvalide('Le titre de la route est obligatoire.');
    }

    return _repository.enregistrer(
      RouteDeTraversee(
        titre: titrePropre,
        nature: nature,
        peril: _auMoins(1, peril, 'Le péril'),
        usure: _auMoins(0, usure, 'L’usure'),
        renomPromis: _auMoins(0, renomPromis, 'Le renom promis'),
      ),
    );
  }

  int _auMoins(int minimum, int? valeur, String champ) {
    if (valeur == null || valeur < minimum) {
      throw RouteInvalide(
        '$champ doit être un nombre entier, au moins $minimum.',
      );
    }
    return valeur;
  }
}
