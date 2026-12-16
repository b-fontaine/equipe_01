// Implémentation du contrat PasseursRepository avec la base drift.
import 'package:drift/drift.dart';

import '../../../core/data/base_de_donnees.dart';
import '../../../core/domain/entities/passeur.dart';
import '../../../core/domain/entities/voie.dart';
import '../domain/repositories/passeurs_repository.dart';

class PasseursRepositoryDrift implements PasseursRepository {
  PasseursRepositoryDrift(this._base);

  final BaseDeDonnees _base;

  @override
  Future<Passeur> inscrire(Passeur passeur) async {
    final ligne = await _base
        .into(_base.passeurs)
        .insertReturning(
          PasseursCompanion.insert(
            nom: passeur.nom,
            voieCode: passeur.voie.name,
            rang: passeur.rang,
            renom: passeur.renom,
            souffleActuel: passeur.souffleActuel,
            proprietaire: passeur.proprietaire,
          ),
        );
    return passeurDepuisLigne(ligne);
  }

  @override
  Future<List<Passeur>> tous() async {
    final requete = _base.select(_base.passeurs)
      ..orderBy([(t) => OrderingTerm.asc(t.nom)]);
    final lignes = await requete.get();
    return lignes.map(passeurDepuisLigne).toList();
  }
}

/// Traduit une ligne de la base en entité ; sert aussi au registre des traversées.
Passeur passeurDepuisLigne(PasseurLigne ligne) => Passeur(
  id: ligne.id,
  nom: ligne.nom,
  voie: Voie.values.byName(ligne.voieCode),
  rang: ligne.rang,
  renom: ligne.renom,
  souffleActuel: ligne.souffleActuel,
  proprietaire: ligne.proprietaire,
);
