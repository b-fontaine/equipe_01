// Tests de l'écran des traversées : choix obligatoires, registre à jour, accessibilité.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ecran_des_traversees.dart';
import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('sans passeur ni route choisis, on ne peut pas juger', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await tester.tap(find.text('Traversées'));
    await tester.pumpAndSettle();

    final bouton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Juger la traversée'),
    );
    expect(bouton.onPressed, isNull);
    expect(find.text('Aucune traversée jugée.'), findsOneWidget);
  });

  testWidgets('l’écran des traversées respecte les règles d’accessibilité', (
    tester,
  ) async {
    await ouvrirEcranDesTraversees(
      tester,
      passeur: veneurDeRang1('Brume-Fauve'),
      route: routeDeBete('Gué des Saules'),
    );

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
