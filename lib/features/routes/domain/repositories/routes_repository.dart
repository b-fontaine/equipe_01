// Contrat d'accès aux routes : le domaine dit ce dont il a besoin, la couche data dit comment.
import '../../../../core/domain/entities/route_de_traversee.dart';

abstract interface class RoutesRepository {
  /// Enregistre une route et la renvoie avec son identifiant.
  Future<RouteDeTraversee> enregistrer(RouteDeTraversee route);

  /// Renvoie toutes les routes, par ordre alphabétique de titre.
  Future<List<RouteDeTraversee>> toutes();
}
