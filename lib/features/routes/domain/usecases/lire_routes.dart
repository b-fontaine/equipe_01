// Cas d'usage : lire la liste des routes (ouvert à tous les rôles).
import '../../../../core/domain/entities/route_de_traversee.dart';
import '../repositories/routes_repository.dart';

class LireRoutes {
  LireRoutes(this._repository);

  final RoutesRepository _repository;

  Future<List<RouteDeTraversee>> call() => _repository.toutes();
}
