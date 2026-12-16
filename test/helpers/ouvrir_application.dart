// Ouvre l'application complète sur une base en mémoire, avec un dé truqué, pour les tests d'écran.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/app.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/core/di/injection.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/repositories/passeurs_repository.dart';
import 'package:projet_fil_rouge/features/routes/domain/repositories/routes_repository.dart';

import 'fausses_pieces.dart';

Future<void> ouvrirApplication(
  WidgetTester tester, {
  int valeurDuDe = 10,
  List<Passeur> passeurs = const [],
  List<RouteDeTraversee> routes = const [],
}) async {
  await sl.reset();
  configurerDependances(
    base: BaseDeDonnees(NativeDatabase.memory()),
    hasard: FausseSourceDeHasard(valeurDuDe),
  );
  addTearDown(sl.reset);
  for (final passeur in passeurs) {
    await sl<PasseursRepository>().inscrire(passeur);
  }
  for (final route in routes) {
    await sl<RoutesRepository>().enregistrer(route);
  }
  await tester.pumpWidget(const App());
  await tester.pumpAndSettle();
}
