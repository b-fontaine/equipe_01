// Annuaire get_it : seul endroit où l'on enregistre les pièces de l'application.
import 'package:get_it/get_it.dart';

import '../../features/jets/data/jets_repository_drift.dart';
import '../../features/jets/domain/repositories/jets_repository.dart';
import '../../features/jets/domain/usecases/lancer_un_de.dart';
import '../../features/jets/domain/usecases/lire_historique.dart';
import '../../features/jets/domain/usecases/vider_historique.dart';
import '../../features/jets/presentation/jets_cubit.dart';
import '../../features/passeurs/data/passeurs_repository_drift.dart';
import '../../features/passeurs/domain/repositories/passeurs_repository.dart';
import '../../features/passeurs/domain/usecases/inscrire_passeur.dart';
import '../../features/passeurs/domain/usecases/lire_registre.dart';
import '../../features/passeurs/presentation/fiche_passeur_cubit.dart';
import '../../features/passeurs/presentation/passeurs_cubit.dart';
import '../../features/routes/data/routes_repository_drift.dart';
import '../../features/routes/domain/repositories/routes_repository.dart';
import '../../features/routes/domain/usecases/lire_routes.dart';
import '../../features/routes/domain/usecases/ouvrir_route.dart';
import '../../features/routes/presentation/routes_cubit.dart';
import '../../features/traversees/data/traversees_repository_drift.dart';
import '../../features/traversees/domain/repositories/traversees_repository.dart';
import '../../features/traversees/domain/usecases/juger_une_traversee.dart';
import '../../features/traversees/domain/usecases/lancer_le_de_de_lune.dart';
import '../../features/traversees/domain/usecases/lire_historique_du_passeur.dart';
import '../../features/traversees/domain/usecases/lire_traversees.dart';
import '../../features/traversees/presentation/traversees_cubit.dart';
import '../data/base_de_donnees.dart';
import '../data/horloge_systeme.dart';
import '../data/source_de_hasard_aleatoire.dart';
import '../domain/roles/utilisateur_courant.dart';
import '../domain/services/horloge.dart';
import '../domain/services/source_de_hasard.dart';
import '../presentation/role_cubit.dart';

final sl = GetIt.instance;

/// Enregistre toutes les pièces. Les tests peuvent fournir leur base et leur hasard.
void configurerDependances({BaseDeDonnees? base, SourceDeHasard? hasard}) {
  // Commun : base de données, horloge et utilisateur courant simulé.
  sl.registerLazySingleton<BaseDeDonnees>(
    () => base ?? BaseDeDonnees(),
    dispose: (b) => b.close(),
  );
  sl.registerLazySingleton<Horloge>(HorlogeSysteme.new);
  sl.registerLazySingleton<SourceDeHasard>(
    () => hasard ?? SourceDeHasardAleatoire(),
  );
  sl.registerLazySingleton<UtilisateurCourantSimule>(
    UtilisateurCourantSimule.new,
  );
  // Le même objet, vu sous son contrat : le domaine ne connaît que UtilisateurCourant.
  sl.registerLazySingleton<UtilisateurCourant>(
    sl.get<UtilisateurCourantSimule>,
  );
  sl.registerFactory<RoleCubit>(() => RoleCubit(sl()));

  // Feature jets : data, puis domain, puis presentation.
  sl.registerLazySingleton<JetsRepository>(() => JetsRepositoryDrift(sl()));
  sl.registerFactory<LancerUnDe>(() => LancerUnDe(sl(), sl(), sl()));
  sl.registerFactory<LireHistorique>(() => LireHistorique(sl()));
  sl.registerFactory<ViderHistorique>(() => ViderHistorique(sl(), sl()));
  sl.registerFactory<JetsCubit>(
    () => JetsCubit(
      lancerUnDe: sl(),
      lireHistorique: sl(),
      viderHistorique: sl(),
    ),
  );

  // Feature passeurs (registre) : data, puis domain, puis presentation.
  sl.registerLazySingleton<PasseursRepository>(
    () => PasseursRepositoryDrift(sl()),
  );
  sl.registerFactory<InscrirePasseur>(() => InscrirePasseur(sl(), sl()));
  sl.registerFactory<LireRegistre>(() => LireRegistre(sl()));
  sl.registerFactory<PasseursCubit>(
    () => PasseursCubit(inscrirePasseur: sl(), lireRegistre: sl()),
  );

  // Feature routes : data, puis domain, puis presentation.
  sl.registerLazySingleton<RoutesRepository>(() => RoutesRepositoryDrift(sl()));
  sl.registerFactory<OuvrirRoute>(() => OuvrirRoute(sl(), sl()));
  sl.registerFactory<LireRoutes>(() => LireRoutes(sl()));
  sl.registerFactory<RoutesCubit>(
    () => RoutesCubit(ouvrirRoute: sl(), lireRoutes: sl()),
  );

  // Feature traversees (stories 3, 4 et 7) : data, puis domain, puis presentation.
  sl.registerLazySingleton<TraverseesRepository>(
    () => TraverseesRepositoryDrift(sl()),
  );
  sl.registerFactory<JugerUneTraversee>(() => JugerUneTraversee(sl(), sl()));
  sl.registerFactory<LancerLeDeDeLune>(() => LancerLeDeDeLune(sl()));
  sl.registerFactory<LireTraversees>(() => LireTraversees(sl()));
  sl.registerFactory<LireHistoriqueDuPasseur>(
    () => LireHistoriqueDuPasseur(sl()),
  );
  sl.registerFactory<TraverseesCubit>(
    () => TraverseesCubit(
      jugerUneTraversee: sl(),
      lireTraversees: sl(),
      lancerLeDeDeLune: sl(),
    ),
  );
  // Fiche d'un passeur : lit l'historique de ses traversées.
  sl.registerFactory<FichePasseurCubit>(
    () => FichePasseurCubit(lireHistoriqueDuPasseur: sl()),
  );
}
