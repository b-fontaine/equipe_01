// Tests du cas d'usage JugerUneTraversee : réservé au greffier, jugement enregistré une seule fois.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/issue.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/juger_une_traversee.dart';

import '../../../../helpers/ecran_des_traversees.dart';
import '../../../../helpers/fausses_pieces.dart';

void main() {
  late FauxTraverseesRepository repository;
  final passeur = veneurDeRang1('Brume-Fauve').copierAvecId(1);
  final route = routeDeBete('Gué des Saules').copierAvecId(1);

  setUp(() => repository = FauxTraverseesRepository());

  Future<Traversee> juger({
    Role role = Role.greffier,
    RouteDeTraversee? surRoute,
    int eclat = 11,
  }) => JugerUneTraversee(repository, UtilisateurCourantSimule(role: role))(
    passeur: passeur,
    route: surRoute ?? route,
    eclat: eclat,
  );

  test('le greffier juge : le résultat de la règle est enregistré', () async {
    final traversee = await juger();

    expect(
      traversee,
      Traversee(
        id: 1,
        passeur: passeur,
        route: route,
        eclat: 11,
        total: 17,
        issue: Issue.tenue,
        rangAvant: 1,
      ),
    );
    expect(repository.traversees, [traversee]);
  });

  test('même lune, même jugement', () async {
    final premiere = await juger(eclat: 10);
    final seconde = await juger(eclat: 10);

    expect((premiere.total, premiere.issue), (16, Issue.rompue));
    expect((seconde.total, seconde.issue), (premiere.total, premiere.issue));
  });

  test('refuse au passeur de juger, sans rien enregistrer', () async {
    await expectLater(juger(role: Role.passeur), throwsA(isA<AccesRefuse>()));
    expect(repository.traversees, isEmpty);
  });

  for (final eclat in [0, 21]) {
    test('refuse un éclat de $eclat, sans rien enregistrer', () async {
      await expectLater(juger(eclat: eclat), throwsA(isA<EclatInvalide>()));
      expect(repository.traversees, isEmpty);
    });
  }

  test('refuse une route fermée, sans rien enregistrer', () async {
    final fermee = RouteDeTraversee(
      id: 2,
      titre: 'Col du Fanal',
      nature: route.nature,
      peril: 10,
      usure: 4,
      renomPromis: 100,
      statut: StatutDeRoute.fermee,
    );

    await expectLater(juger(surRoute: fermee), throwsA(isA<RouteFermee>()));
    expect(repository.traversees, isEmpty);
  });
}
