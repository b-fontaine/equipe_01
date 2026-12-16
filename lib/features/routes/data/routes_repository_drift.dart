// Implémentation du contrat RoutesRepository avec la base drift.
import 'package:drift/drift.dart';

import '../../../core/data/base_de_donnees.dart';
import '../../../core/domain/entities/nature_de_peril.dart';
import '../../../core/domain/entities/route_de_traversee.dart';
import '../domain/repositories/routes_repository.dart';

class RoutesRepositoryDrift implements RoutesRepository {
  RoutesRepositoryDrift(this._base);

  final BaseDeDonnees _base;

  @override
  Future<RouteDeTraversee> enregistrer(RouteDeTraversee route) async {
    final ligne = await _base
        .into(_base.routes)
        .insertReturning(
          RoutesCompanion.insert(
            titre: route.titre,
            nature: route.nature.name,
            peril: route.peril,
            usure: route.usure,
            renomPromis: route.renomPromis,
            statut: route.statut.name,
          ),
        );
    return routeDepuisLigne(ligne);
  }

  @override
  Future<List<RouteDeTraversee>> toutes() async {
    final requete = _base.select(_base.routes)
      ..orderBy([(t) => OrderingTerm.asc(t.titre)]);
    final lignes = await requete.get();
    return lignes.map(routeDepuisLigne).toList();
  }
}

/// Traduit une ligne de la base en entité ; sert aussi au registre des traversées.
RouteDeTraversee routeDepuisLigne(RouteLigne ligne) => RouteDeTraversee(
  id: ligne.id,
  titre: ligne.titre,
  nature: NatureDePeril.values.byName(ligne.nature),
  peril: ligne.peril,
  usure: ligne.usure,
  renomPromis: ligne.renomPromis,
  statut: StatutDeRoute.values.byName(ligne.statut),
);
