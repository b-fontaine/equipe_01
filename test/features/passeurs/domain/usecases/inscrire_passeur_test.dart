// Tests du cas d'usage InscrirePasseur : réservé au greffier, rang 1 et souffle de la voie.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/inscrire_passeur.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/voie.dart';

import '../../../../helpers/fausses_pieces.dart';

void main() {
  late FauxPasseursRepository repository;

  setUp(() => repository = FauxPasseursRepository());

  InscrirePasseur construire(Role role) =>
      InscrirePasseur(repository, UtilisateurCourantSimule(role: role));

  test('le greffier inscrit un veneur : rang 1, renom 0, souffle 30', () async {
    final inscrit = await construire(Role.greffier)(
      nom: 'Brume-Fauve',
      voie: Voie.veneur,
      proprietaire: 'pseudo-demo-2',
    );

    expect(
      inscrit,
      const Passeur(
        id: 1,
        nom: 'Brume-Fauve',
        voie: Voie.veneur,
        rang: 1,
        renom: 0,
        souffleActuel: 30,
        proprietaire: 'pseudo-demo-2',
      ),
    );
    expect(repository.passeurs, [inscrit]);
  });

  test('le souffle de départ dépend de la voie (lanternier : 16)', () async {
    final inscrit = await construire(Role.greffier)(
      nom: 'Fanal-Gris',
      voie: Voie.lanternier,
      proprietaire: 'pseudo-demo-3',
    );

    expect(inscrit.souffleActuel, 16);
  });

  test('le nom est nettoyé de ses espaces au début et à la fin', () async {
    final inscrit = await construire(Role.greffier)(
      nom: '  Brume-Fauve  ',
      voie: Voie.veneur,
      proprietaire: 'pseudo-demo-2',
    );

    expect(inscrit.nom, 'Brume-Fauve');
  });

  test(
    'refuse au passeur d’inscrire un passeur, sans rien enregistrer',
    () async {
      await expectLater(
        construire(Role.passeur)(
          nom: 'Brume-Fauve',
          voie: Voie.veneur,
          proprietaire: 'pseudo-demo-2',
        ),
        throwsA(isA<AccesRefuse>()),
      );
      expect(repository.passeurs, isEmpty);
    },
  );

  test('refuse un nom vide, sans rien enregistrer', () async {
    await expectLater(
      construire(Role.greffier)(
        nom: '   ',
        voie: Voie.veneur,
        proprietaire: 'pseudo-demo-2',
      ),
      throwsA(isA<NomDePasseurVide>()),
    );
    expect(repository.passeurs, isEmpty);
  });

  test('refuse un propriétaire vide, sans rien enregistrer', () async {
    await expectLater(
      construire(Role.greffier)(
        nom: 'Brume-Fauve',
        voie: Voie.veneur,
        proprietaire: ' ',
      ),
      throwsA(isA<ProprietaireVide>()),
    );
    expect(repository.passeurs, isEmpty);
  });
}
