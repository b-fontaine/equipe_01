// Tests de la règle 2 (lunes franches) : éclat de 1 à 20, pleine cendrelune et lune noire.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

void main() {
  group('lune noire et pleine cendrelune, cas de l’énoncé', () {
    test('veneur de rang 5, route bete de péril 5, éclat 1 : rompue_lune_noire malgré un total de 11', () {
      final jugement = jugerTraversee(
        const Passeur(voie: Voie.veneur, rang: 5, souffleActuel: 70),
        const RouteDeTraversee(
          nature: NatureDePeril.bete,
          peril: 5,
          usure: 6,
          renomPromis: 100,
        ),
        1,
      );

      expect(jugement.total, 11);
      expect(jugement.issue, Issue.rompueLuneNoire);
      expect(jugement.issue.code, 'rompue_lune_noire');
    });

    test('lanternier de rang 1, route bete de péril 40, éclat 20 : tenue_pleine_lune avec un total de 21', () {
      final jugement = jugerTraversee(
        const Passeur(voie: Voie.lanternier, rang: 1, souffleActuel: 16),
        const RouteDeTraversee(
          nature: NatureDePeril.bete,
          peril: 40,
          usure: 8,
          renomPromis: 100,
        ),
        20,
      );

      expect(jugement.total, 21);
      expect(jugement.issue, Issue.tenuePleineLune);
      expect(jugement.issue.code, 'tenue_pleine_lune');
    });
  });

  group('les codes des issues ordinaires', () {
    test('tenue et rompue', () {
      expect(Issue.tenue.code, 'tenue');
      expect(Issue.rompue.code, 'rompue');
    });
  });

  group('un éclat hors de 1 à 20 est refusé (eclat_invalide)', () {
    const passeur = Passeur(voie: Voie.veneur, rang: 1, souffleActuel: 30);
    const route = RouteDeTraversee(
      nature: NatureDePeril.bete,
      peril: 17,
      usure: 6,
      renomPromis: 100,
    );

    for (final eclat in [0, -3, 21, 100]) {
      test('éclat $eclat : erreur eclat_invalide', () {
        expect(
          () => jugerTraversee(passeur, route, eclat),
          throwsA(
            isA<EclatInvalide>().having(
              (e) => e.code,
              'code',
              'eclat_invalide',
            ),
          ),
        );
      });
    }
  });

  group('les bornes 1 et 20 sont acceptées', () {
    const passeur = Passeur(voie: Voie.veneur, rang: 1, souffleActuel: 30);
    const route = RouteDeTraversee(
      nature: NatureDePeril.bete,
      peril: 17,
      usure: 6,
      renomPromis: 100,
    );

    test('éclat 2 : jugement ordinaire (total 8, rompue)', () {
      expect(
        jugerTraversee(passeur, route, 2),
        const Jugement(total: 8, issue: Issue.rompue),
      );
    });

    test('éclat 19 : jugement ordinaire (total 25, tenue)', () {
      expect(
        jugerTraversee(passeur, route, 19),
        const Jugement(total: 25, issue: Issue.tenue),
      );
    });
  });
}
