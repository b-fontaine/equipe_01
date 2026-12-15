// Tests de l'écran du registre : le greffier inscrit un passeur, le passeur est refusé.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ouvrir_application.dart';

void main() {
  Future<void> ouvrirLeRegistre(WidgetTester tester) async {
    await ouvrirApplication(tester);
    await tester.tap(find.text('Passeurs'));
    await tester.pumpAndSettle();
  }

  testWidgets('le registre est vide au départ', (tester) async {
    await ouvrirLeRegistre(tester);

    expect(find.text('Registre des passeurs'), findsOneWidget);
    expect(find.text('Aucun passeur inscrit.'), findsOneWidget);
  });

  testWidgets('le greffier inscrit un veneur, qui apparaît dans la liste', (
    tester,
  ) async {
    await ouvrirLeRegistre(tester);
    await tester.tap(find.text('Greffier'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Nom du passeur'),
      'Brume-Fauve',
    );
    await tester.tap(find.text('Inscrire'));
    await tester.pumpAndSettle();

    expect(find.text('Brume-Fauve'), findsOneWidget);
    expect(find.text('Veneur · rang 1 · souffle 30'), findsOneWidget);
  });

  testWidgets('le passeur voit le refus', (tester) async {
    await ouvrirLeRegistre(tester);

    await tester.enterText(
      find.widgetWithText(TextField, 'Nom du passeur'),
      'Brume-Fauve',
    );
    await tester.tap(find.text('Inscrire'));
    await tester.pumpAndSettle();

    expect(
      find.text('Accès refusé : action réservée au rôle Greffier.'),
      findsOneWidget,
    );
    expect(find.text('Aucun passeur inscrit.'), findsOneWidget);
  });

  testWidgets('l’écran du registre respecte les règles d’accessibilité', (
    tester,
  ) async {
    await ouvrirLeRegistre(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
