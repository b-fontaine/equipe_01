// Test du repository drift des traversées sur une base en mémoire : enregistrer, relire, filtrer.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/core/domain/entities/issue.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_repository_drift.dart';
import 'package:projet_fil_rouge/features/routes/data/routes_repository_drift.dart';
import 'package:projet_fil_rouge/features/traversees/data/traversees_repository_drift.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/traversee.dart';

import '../../../helpers/ecran_des_traversees.dart';

void main() {
  late BaseDeDonnees base;
  late TraverseesRepositoryDrift repository;
  late Passeur brume;
  late Passeur cendre;
  late RouteDeTraversee gue;

  setUp(() async {
    base = BaseDeDonnees(NativeDatabase.memory());
    repository = TraverseesRepositoryDrift(base);
    final passeurs = PasseursRepositoryDrift(base);
    brume = await passeurs.inscrire(veneurDeRang1('Brume-Fauve'));
    cendre = await passeurs.inscrire(veneurDeRang1('Cendre-Lente'));
    gue = await RoutesRepositoryDrift(base)
        .enregistrer(routeDeBete('Gué des Saules'));
  });
  tearDown(() => base.close());

  Traversee traversee(Passeur passeur, int eclat, Issue issue) => Traversee(
    passeur: passeur,
    route: gue,
    eclat: eclat,
    total: eclat + 6,
    issue: issue,
    rangAvant: 1,
  );

  test('relit les traversées avec leur passeur et leur route, la dernière '
      'en premier', () async {
    final premiere = await repository.enregistrer(
      traversee(brume, 20, Issue.tenuePleineLune),
    );
    final seconde = await repository.enregistrer(
      traversee(cendre, 1, Issue.rompueLuneNoire),
    );

    expect(
      premiere,
      traversee(brume, 20, Issue.tenuePleineLune).copierAvecId(1),
    );
    expect(await repository.toutes(), [seconde, premiere]);
  });

  test('l’historique d’un passeur ne contient que ses traversées', () async {
    final sienne = await repository.enregistrer(
      traversee(brume, 11, Issue.tenue),
    );
    await repository.enregistrer(traversee(cendre, 10, Issue.rompue));

    expect(await repository.duPasseur(brume.id!), [sienne]);
  });

  test('stocke l’issue par son code', () async {
    await repository.enregistrer(traversee(brume, 20, Issue.tenuePleineLune));

    final ligne = await base
        .customSelect('SELECT issue FROM traversees')
        .getSingle();
    expect(ligne.read<String>('issue'), 'tenue_pleine_lune');
  });
}
