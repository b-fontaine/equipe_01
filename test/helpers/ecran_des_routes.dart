// Gestes communs aux tests de l'écran des routes : l'ouvrir avec un rôle, remplir le formulaire.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Affiche l'écran des routes, puis choisit le [role] dans la barre de titre.
Future<void> allerAuxRoutes(WidgetTester tester, {required String role}) async {
  await tester.tap(find.text('Routes'));
  await tester.pumpAndSettle();
  // « Passeur » est unique à l'écran : l'onglet du bas s'appelle « Passeurs ».
  await tester.tap(find.text(role));
  await tester.pumpAndSettle();
}

/// Remplit le formulaire (nature laissée sur « Bête ») et appuie sur « Ouvrir la route ».
Future<void> saisirEtOuvrirRoute(
  WidgetTester tester,
  String titre,
  String peril,
  String usure,
  String renomPromis,
) async {
  final saisies = {
    'Titre de la route': titre,
    'Péril': peril,
    'Usure': usure,
    'Renom promis': renomPromis,
  };
  for (final MapEntry(key: champ, value: texte) in saisies.entries) {
    await tester.enterText(find.widgetWithText(TextField, champ), texte);
  }
  await tester.tap(find.text('Ouvrir la route'));
  await tester.pumpAndSettle();
}
