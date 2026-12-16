// Étape « j'ouvre la route … » : remplit le formulaire (nature « Bête ») et le valide.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/ecran_des_routes.dart';

/// Usage: j'ouvre la route {'Gué des Saules'} de péril {17} avec une usure de {6} et un renom promis de {100}
Future<void> jouvreLaRouteDePerilAvecUneUsureDeEtUnRenomPromisDe(
  WidgetTester tester,
  String titre,
  num peril,
  num usure,
  num renomPromis,
) => saisirEtOuvrirRoute(tester, titre, '$peril', '$usure', '$renomPromis');
