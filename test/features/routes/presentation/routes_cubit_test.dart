// Tests du RoutesCubit avec blocTest : charger, ouvrir, refus, erreur de la base.
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/routes/domain/usecases/lire_routes.dart';
import 'package:projet_fil_rouge/features/routes/domain/usecases/ouvrir_route.dart';
import 'package:projet_fil_rouge/features/routes/presentation/routes_cubit.dart';
import 'package:projet_fil_rouge/features/routes/presentation/routes_state.dart';

import '../../../helpers/fausses_pieces.dart';

void main() {
  late FauxRoutesRepository repository;

  setUp(() => repository = FauxRoutesRepository());

  RoutesCubit construire(Role role) => RoutesCubit(
    ouvrirRoute: OuvrirRoute(repository, UtilisateurCourantSimule(role: role)),
    lireRoutes: LireRoutes(repository),
  );

  Future<bool> ouvrirLeGue(RoutesCubit cubit, {int? peril = 17}) =>
      cubit.ouvrir(
        titre: 'Gué des Saules',
        nature: NatureDePeril.bete,
        peril: peril,
        usure: 6,
        renomPromis: 100,
      );

  const gue = RouteDeTraversee(
    id: 1,
    titre: 'Gué des Saules',
    nature: NatureDePeril.bete,
    peril: 17,
    usure: 6,
    renomPromis: 100,
  );

  blocTest<RoutesCubit, RoutesState>(
    'charger affiche le chargement, puis la liste vide',
    build: () => construire(Role.passeur),
    act: (cubit) => cubit.charger(),
    expect: () => [const RoutesChargement(), const RoutesPret(routes: [])],
  );

  blocTest<RoutesCubit, RoutesState>(
    'le greffier ouvre une route : elle apparaît dans la liste',
    build: () => construire(Role.greffier),
    seed: () => const RoutesPret(routes: []),
    act: (cubit) async => expect(await ouvrirLeGue(cubit), isTrue),
    expect: () => [
      const RoutesPret(
        routes: [gue],
        alerte: 'La route « Gué des Saules » est ouverte.',
      ),
    ],
  );

  blocTest<RoutesCubit, RoutesState>(
    'le passeur est refusé : la liste ne change pas, une alerte s’affiche',
    build: () => construire(Role.passeur),
    seed: () => const RoutesPret(routes: [gue]),
    act: (cubit) async => expect(await ouvrirLeGue(cubit), isFalse),
    expect: () => [
      const RoutesPret(
        routes: [gue],
        alerte: 'Accès refusé : action réservée au rôle Greffier.',
      ),
    ],
  );

  blocTest<RoutesCubit, RoutesState>(
    'un second refus identique affiche de nouveau l’alerte',
    build: () => construire(Role.greffier),
    seed: () => const RoutesPret(routes: []),
    act: (cubit) async {
      await ouvrirLeGue(cubit, peril: null);
      await ouvrirLeGue(cubit, peril: null);
    },
    expect: () => [
      const RoutesPret(
        routes: [],
        alerte: 'Le péril doit être un nombre entier, au moins 1.',
      ),
      const RoutesPret(routes: []),
      const RoutesPret(
        routes: [],
        alerte: 'Le péril doit être un nombre entier, au moins 1.',
      ),
    ],
  );

  blocTest<RoutesCubit, RoutesState>(
    'une erreur de la base affiche l’état d’erreur',
    setUp: () => repository.enPanne = true,
    build: () => construire(Role.greffier),
    act: (cubit) => cubit.charger(),
    expect: () => [const RoutesChargement(), isA<RoutesErreur>()],
  );
}
