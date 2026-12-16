// Tests de l'écran des routes : liste vide, saisie incomplète, champs vidés, accessibilité.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ecran_des_routes.dart';
import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('la liste est vide au départ', (tester) async {
    await ouvrirApplication(tester);
    await allerAuxRoutes(tester, role: 'Passeur');

    expect(find.text('Routes du comptoir'), findsOneWidget);
    expect(find.text('Aucune route ouverte.'), findsOneWidget);
  });

  testWidgets('les champs sont vidés après une ouverture réussie', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await allerAuxRoutes(tester, role: 'Greffier');
    await saisirEtOuvrirRoute(tester, 'Gué des Saules', '17', '6', '100');

    expect(
      find.text('La route « Gué des Saules » est ouverte.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(TextField, '17'), findsNothing);
  });

  testWidgets('une saisie refusée garde les champs remplis', (tester) async {
    await ouvrirApplication(tester);
    await allerAuxRoutes(tester, role: 'Greffier');
    await saisirEtOuvrirRoute(tester, 'Gué des Saules', '', '6', '100');

    expect(
      find.text('Le péril doit être un nombre entier, au moins 1.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(TextField, 'Gué des Saules'), findsOneWidget);
    expect(find.text('Aucune route ouverte.'), findsOneWidget);
  });

  testWidgets('l’écran des routes respecte les règles d’accessibilité', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await allerAuxRoutes(tester, role: 'Passeur');

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
