// Tests du cas d'usage OuvrirRoute : réservé au greffier, valeurs vérifiées, route ouverte.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/routes/domain/usecases/ouvrir_route.dart';

import '../../../../helpers/fausses_pieces.dart';

void main() {
  late FauxRoutesRepository repository;

  setUp(() => repository = FauxRoutesRepository());

  Future<RouteDeTraversee> ouvrir({
    Role role = Role.greffier,
    String titre = 'Gué des Saules',
    int? peril = 17,
    int? usure = 6,
    int? renomPromis = 100,
  }) => OuvrirRoute(repository, UtilisateurCourantSimule(role: role))(
    titre: titre,
    nature: NatureDePeril.bete,
    peril: peril,
    usure: usure,
    renomPromis: renomPromis,
  );

  test('le greffier ouvre une route : elle est enregistrée, ouverte', () async {
    final route = await ouvrir();

    expect(
      route,
      const RouteDeTraversee(
        id: 1,
        titre: 'Gué des Saules',
        nature: NatureDePeril.bete,
        peril: 17,
        usure: 6,
        renomPromis: 100,
        statut: StatutDeRoute.ouverte,
      ),
    );
    expect(repository.routes, [route]);
  });

  test('le titre est nettoyé de ses espaces au début et à la fin', () async {
    expect((await ouvrir(titre: '  Gué des Saules ')).titre, 'Gué des Saules');
  });

  test('refuse au passeur d’ouvrir une route, sans rien enregistrer', () async {
    await expectLater(ouvrir(role: Role.passeur), throwsA(isA<AccesRefuse>()));
    expect(repository.routes, isEmpty);
  });

  test('le refus du rôle passe avant la vérification des valeurs', () async {
    await expectLater(
      ouvrir(role: Role.passeur, titre: '', peril: null),
      throwsA(isA<AccesRefuse>()),
    );
  });

  test(
    'accepte les plus petites valeurs : péril 1, usure 0, renom 0',
    () async {
      final route = await ouvrir(peril: 1, usure: 0, renomPromis: 0);

      expect(repository.routes, [route]);
    },
  );

  final refus = <String, Future<RouteDeTraversee> Function()>{
    'Le titre de la route est obligatoire.': () => ouvrir(titre: '   '),
    'Le péril doit être un nombre entier, au moins 1.': () => ouvrir(peril: 0),
    'L’usure doit être un nombre entier, au moins 0.': () => ouvrir(usure: -1),
    'Le renom promis doit être un nombre entier, au moins 0.': () =>
        ouvrir(renomPromis: -1),
  };
  for (final MapEntry(key: message, value: action) in refus.entries) {
    test('refuse sans rien enregistrer : $message', () async {
      await expectLater(
        action(),
        throwsA(
          isA<RouteInvalide>().having((e) => e.toString(), 'message', message),
        ),
      );
      expect(repository.routes, isEmpty);
    });
  }

  test('refuse un nombre manquant (champ vide ou texte)', () async {
    await expectLater(ouvrir(peril: null), throwsA(isA<RouteInvalide>()));
    await expectLater(ouvrir(usure: null), throwsA(isA<RouteInvalide>()));
    await expectLater(ouvrir(renomPromis: null), throwsA(isA<RouteInvalide>()));
    expect(repository.routes, isEmpty);
  });
}
