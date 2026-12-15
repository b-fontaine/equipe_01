// Tests du PasseursCubit avec blocTest : charger, inscrire, refus pour le passeur.
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/inscrire_passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/lire_registre.dart';
import 'package:projet_fil_rouge/features/passeurs/presentation/passeurs_cubit.dart';
import 'package:projet_fil_rouge/features/passeurs/presentation/passeurs_state.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/voie.dart';

import '../../../helpers/fausses_pieces.dart';

void main() {
  late FauxPasseursRepository repository;

  setUp(() => repository = FauxPasseursRepository());

  PasseursCubit construire(Role role) => PasseursCubit(
    inscrirePasseur: InscrirePasseur(
      repository,
      UtilisateurCourantSimule(role: role),
    ),
    lireRegistre: LireRegistre(repository),
  );

  const brumeFauve = Passeur(
    id: 1,
    nom: 'Brume-Fauve',
    voie: Voie.veneur,
    rang: 1,
    souffleActuel: 30,
    proprietaire: 'pseudo-demo-2',
  );

  blocTest<PasseursCubit, PasseursState>(
    'charger affiche le chargement, puis le registre vide',
    build: () => construire(Role.passeur),
    act: (cubit) => cubit.charger(),
    expect: () => [
      const PasseursChargement(),
      const PasseursPret(passeurs: []),
    ],
  );

  blocTest<PasseursCubit, PasseursState>(
    'le greffier inscrit un passeur : il apparaît dans le registre',
    build: () => construire(Role.greffier),
    seed: () => const PasseursPret(passeurs: []),
    act: (cubit) => cubit.inscrire(
      nom: 'Brume-Fauve',
      voie: Voie.veneur,
      proprietaire: 'pseudo-demo-2',
    ),
    expect: () => [
      const PasseursPret(
        passeurs: [brumeFauve],
        alerte: 'Brume-Fauve est inscrit au registre.',
      ),
    ],
  );

  blocTest<PasseursCubit, PasseursState>(
    'le passeur est refusé : le registre ne change pas, une alerte s’affiche',
    build: () => construire(Role.passeur),
    seed: () => const PasseursPret(passeurs: []),
    act: (cubit) => cubit.inscrire(
      nom: 'Brume-Fauve',
      voie: Voie.veneur,
      proprietaire: 'pseudo-demo-2',
    ),
    expect: () => [
      isA<PasseursPret>()
          .having((s) => s.passeurs, 'passeurs', isEmpty)
          .having((s) => s.alerte, 'alerte', contains('Accès refusé')),
    ],
  );

  blocTest<PasseursCubit, PasseursState>(
    'un nom vide est refusé avec un message clair',
    build: () => construire(Role.greffier),
    seed: () => const PasseursPret(passeurs: []),
    act: (cubit) => cubit.inscrire(
      nom: '',
      voie: Voie.veneur,
      proprietaire: 'pseudo-demo-2',
    ),
    expect: () => [
      isA<PasseursPret>().having(
        (s) => s.alerte,
        'alerte',
        'Le nom du passeur est obligatoire.',
      ),
    ],
  );
}
