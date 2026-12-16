// Implémentation du contrat TraverseesRepository avec la base drift.
import 'package:drift/drift.dart';

import '../../../core/data/base_de_donnees.dart';
import '../../../core/domain/entities/issue.dart';
import '../../passeurs/data/passeurs_repository_drift.dart';
import '../../routes/data/routes_repository_drift.dart';
import '../domain/entities/traversee.dart';
import '../domain/repositories/traversees_repository.dart';

class TraverseesRepositoryDrift implements TraverseesRepository {
  TraverseesRepositoryDrift(this._base);

  final BaseDeDonnees _base;

  @override
  Future<Traversee> enregistrer(Traversee traversee) async {
    final id = await _base
        .into(_base.traversees)
        .insert(
          TraverseesCompanion.insert(
            passeurId: traversee.passeur.id!,
            routeId: traversee.route.id!,
            eclat: traversee.eclat,
            total: traversee.total,
            issue: traversee.issue.code,
            rangAvant: traversee.rangAvant,
          ),
        );
    return traversee.copierAvecId(id);
  }

  @override
  Future<List<Traversee>> toutes() => _lire();

  @override
  Future<List<Traversee>> duPasseur(int passeurId) =>
      _lire(passeurId: passeurId);

  Future<List<Traversee>> _lire({int? passeurId}) async {
    final t = _base.traversees;
    final requete = _base.select(t).join([
      innerJoin(_base.passeurs, _base.passeurs.id.equalsExp(t.passeurId)),
      innerJoin(_base.routes, _base.routes.id.equalsExp(t.routeId)),
    ])..orderBy([OrderingTerm.desc(t.id)]);
    if (passeurId != null) requete.where(t.passeurId.equals(passeurId));

    return [for (final ligne in await requete.get()) _versEntite(ligne)];
  }

  Traversee _versEntite(TypedResult resultat) {
    final ligne = resultat.readTable(_base.traversees);
    return Traversee(
      id: ligne.id,
      passeur: passeurDepuisLigne(resultat.readTable(_base.passeurs)),
      route: routeDepuisLigne(resultat.readTable(_base.routes)),
      eclat: ligne.eclat,
      total: ligne.total,
      issue: Issue.values.firstWhere((i) => i.code == ligne.issue),
      rangAvant: ligne.rangAvant,
    );
  }
}
