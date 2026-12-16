// Tests de la fiche d'un passeur : ses valeurs, un historique vide, l'accessibilité.
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/ecran_des_traversees.dart';
import '../../../helpers/ouvrir_application.dart';

void main() {
  Future<void> ouvrirLaFiche(WidgetTester tester) async {
    await ouvrirApplication(tester, passeurs: [veneurDeRang1('Brume-Fauve')]);
    await tester.tap(find.text('Passeurs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Brume-Fauve'));
    await tester.pumpAndSettle();
  }

  testWidgets('la fiche montre la voie, le rang, le souffle et le renom', (
    tester,
  ) async {
    await ouvrirLaFiche(tester);

    expect(find.text('Brume-Fauve'), findsOneWidget);
    expect(find.text('Veneur · rang 1 · souffle 30 · renom 0'), findsOneWidget);
    expect(find.text('Aucune traversée pour ce passeur.'), findsOneWidget);
  });

  testWidgets('la fiche respecte les règles d’accessibilité', (tester) async {
    await ouvrirLaFiche(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
