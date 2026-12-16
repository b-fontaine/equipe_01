// Étape « j'ouvre la fiche du passeur {'…'} » : passe par le registre des passeurs.
import 'package:flutter_test/flutter_test.dart';

/// Usage: j'ouvre la fiche du passeur {'Brume-Fauve'}
Future<void> jouvreLaFicheDuPasseur(WidgetTester tester, String nom) async {
  await tester.tap(find.text('Passeurs'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(nom));
  await tester.pumpAndSettle();
}
