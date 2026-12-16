// Étape « l'écran des traversées est ouvert pour… » : base en mémoire, passeur et route choisis.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/ecran_des_traversees.dart';

/// Usage: l'écran des traversées est ouvert pour le veneur {'Brume-Fauve'} et la route de bête {'Gué des Saules'} de péril {17}
Future<void> lecranDesTraverseesEstOuvertPourLeVeneurEtLaRouteDeBeteDePeril(
  WidgetTester tester,
  String nom,
  String titre,
  num peril,
) async {
  await ouvrirEcranDesTraversees(
    tester,
    passeur: veneurDeRang1(nom),
    route: routeDeBete(titre, peril: peril.toInt()),
  );
  await choisir(tester, 'Qui traverse ?', nom);
  await choisir(tester, 'Quelle route ?', titre);
}
