// Tests du TraverseesCubit avec blocTest : charger, juger, refus, éclat invalide, erreur.
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/issue.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/juger_une_traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/lancer_le_de_de_lune.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/lire_traversees.dart';
import 'package:projet_fil_rouge/features/traversees/presentation/traversees_cubit.dart';
import 'package:projet_fil_rouge/features/traversees/presentation/traversees_state.dart';

import '../../../helpers/ecran_des_traversees.dart';
import '../../../helpers/fausses_pieces.dart';

void main() {
  late FauxTraverseesRepository repository;
  final passeur = veneurDeRang1('Brume-Fauve').copierAvecId(1);
  final route = routeDeBete('Gué des Saules').copierAvecId(1);
  final tenue = Traversee(
    id: 1,
    passeur: passeur,
    route: route,
    eclat: 11,
    total: 17,
    issue: Issue.tenue,
    rangAvant: 1,
  );

  setUp(() => repository = FauxTraverseesRepository());

  TraverseesCubit construire(Role role) => TraverseesCubit(
    jugerUneTraversee: JugerUneTraversee(
      repository,
      UtilisateurCourantSimule(role: role),
    ),
    lireTraversees: LireTraversees(repository),
    lancerLeDeDeLune: LancerLeDeDeLune(FausseSourceDeHasard(14)),
  );

  Future<void> juger(TraverseesCubit cubit, int? eclat) =>
      cubit.juger(passeur: passeur, route: route, eclat: eclat);

  blocTest<TraverseesCubit, TraverseesState>(
    'charger affiche le chargement, puis le registre vide',
    build: () => construire(Role.passeur),
    act: (cubit) => cubit.charger(),
    expect: () => [
      const TraverseesChargement(),
      const TraverseesPret(traversees: []),
    ],
  );

  blocTest<TraverseesCubit, TraverseesState>(
    'juger montre la dernière traversée et l’ajoute au registre',
    build: () => construire(Role.greffier),
    seed: () => const TraverseesPret(traversees: []),
    act: (cubit) => juger(cubit, 11),
    expect: () => [
      TraverseesPret(traversees: [tenue], derniere: tenue),
    ],
  );

  blocTest<TraverseesCubit, TraverseesState>(
    'le passeur est refusé : le registre ne change pas',
    build: () => construire(Role.passeur),
    seed: () => const TraverseesPret(traversees: []),
    act: (cubit) => juger(cubit, 11),
    expect: () => [
      const TraverseesPret(
        traversees: [],
        alerte: 'Accès refusé : action réservée au rôle Greffier.',
      ),
    ],
  );

  for (final eclat in [null, 0, 21]) {
    blocTest<TraverseesCubit, TraverseesState>(
      'un éclat de $eclat est refusé avec un message clair',
      build: () => construire(Role.greffier),
      seed: () => const TraverseesPret(traversees: []),
      act: (cubit) => juger(cubit, eclat),
      expect: () => [
        const TraverseesPret(
          traversees: [],
          alerte: 'L’éclat doit être un nombre entier de 1 à 20.',
        ),
      ],
    );
  }

  blocTest<TraverseesCubit, TraverseesState>(
    'une erreur de la base affiche l’état d’erreur',
    setUp: () => repository.enPanne = true,
    build: () => construire(Role.greffier),
    act: (cubit) => cubit.charger(),
    expect: () => [const TraverseesChargement(), isA<TraverseesErreur>()],
  );
}
