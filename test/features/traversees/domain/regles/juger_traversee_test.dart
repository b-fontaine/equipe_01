// Tests unitaires de la règle jugerTraversee (règle 3 : total et passage).
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

void main() {
  group('jugerTraversee, cas d’acceptation de PROJET.md', () {
    test(
      'veneur de rang 1, route bete de péril 17, éclat 11 : total 17, tenue',
      () {
        final jugement = jugerTraversee(
          const Passeur(voie: Voie.veneur, rang: 1, souffleActuel: 30),
          const RouteDeTraversee(
            nature: NatureDePeril.bete,
            peril: 17,
            usure: 6,
            renomPromis: 100,
          ),
          11,
        );

        expect(jugement.total, 17);
        expect(jugement.issue, Issue.tenue);
      },
    );

    test('même passeur, même route, éclat 10 : total 16, rompue', () {
      final jugement = jugerTraversee(
        const Passeur(voie: Voie.veneur, rang: 1, souffleActuel: 30),
        const RouteDeTraversee(
          nature: NatureDePeril.bete,
          peril: 17,
          usure: 6,
          renomPromis: 100,
        ),
        10,
      );

      expect(jugement.total, 16);
      expect(jugement.issue, Issue.rompue);
    });

    test(
      'heraut de rang 1, route faction de péril 10, éclat 10 : total 16, tenue',
      () {
        final jugement = jugerTraversee(
          const Passeur(voie: Voie.heraut, rang: 1, souffleActuel: 24),
          const RouteDeTraversee(
            nature: NatureDePeril.faction,
            peril: 10,
            usure: 4,
            renomPromis: 400,
          ),
          10,
        );

        expect(jugement.total, 16);
        expect(jugement.issue, Issue.tenue);
      },
    );
  });

  group('jugerTraversee, le rang compte dans le total', () {
    const cas = [
      (rang: 1, attendu: 17),
      (rang: 3, attendu: 19),
      (rang: 5, attendu: 21),
    ];

    for (final c in cas) {
      test(
        'veneur de rang ${c.rang}, route bete, éclat 11 : total ${c.attendu}',
        () {
          final jugement = jugerTraversee(
            Passeur(voie: Voie.veneur, rang: c.rang, souffleActuel: 30),
            const RouteDeTraversee(
              nature: NatureDePeril.bete,
              peril: 17,
              usure: 6,
              renomPromis: 100,
            ),
            11,
          );

          expect(jugement.total, c.attendu);
        },
      );
    }
  });
}
