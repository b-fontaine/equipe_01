// Étape « l'écran des routes est ouvert avec le rôle {'…'} » : repart d'une base vide en mémoire.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/ecran_des_routes.dart';
import '../helpers/ouvrir_application.dart';

/// Usage: l'écran des routes est ouvert avec le rôle {'Greffier'}
Future<void> lecranDesRoutesEstOuvertAvecLeRole(
  WidgetTester tester,
  String role,
) async {
  await ouvrirApplication(tester);
  await allerAuxRoutes(tester, role: role);
}
