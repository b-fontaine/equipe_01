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

  testWidgets('le dé remplit l’éclat, que le greffier peut encore corriger', (
    tester,
  ) async {
    await ouvrirApplication(
      tester,
      valeurDuDe: 14,
      passeurs: [veneurDeRang1('Brume-Fauve')],
      routes: [routeDeBete('Gué des Saules')],
    );
    await tester.tap(find.text('Traversées'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Dé à 20 faces, pas encore lancé'), findsOne);

    await tester.tap(find.text('Lancer le dé de lune'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, '14'), findsOneWidget);
    expect(find.bySemanticsLabel('Dé à 20 faces, valeur 14'), findsOne);
    // Lancer le dé ne juge rien : c'est le greffier qui décide.
    expect(find.text('Aucune traversée jugée.'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, '14'), '3');
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Dé à 20 faces, valeur 3'), findsOne);
  });

  testWidgets('le décor change avec la nature de la route choisie', (
    tester,
  ) async {
    await ouvrirEcranDesTraversees(
      tester,
      passeur: veneurDeRang1('Brume-Fauve'),
      route: routeDeBete('Gué des Saules'),
    );
    expect(find.text('La brume attend'), findsOneWidget);

    await choisir(tester, 'Quelle route ?', 'Gué des Saules');

    expect(find.text('La brume attend'), findsNothing);
    expect(find.text('La forêt aux yeux jaunes'), findsOneWidget);
  });

  testWidgets('l’écran tient sur un téléphone, sans débordement', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await ouvrirEcranDesTraversees(
      tester,
      passeur: veneurDeRang1('Brume-Fauve'),
      route: routeDeBete('Gué des Saules'),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Lancer le dé de lune'), findsOneWidget);
  });
}
