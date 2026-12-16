// Étape « mon rôle est {'…'} » : le choisit dans la barre de titre.
import 'package:flutter_test/flutter_test.dart';

/// Usage: mon rôle est {'Greffier'}
Future<void> monRoleEst(WidgetTester tester, String role) async {
  await tester.tap(find.text(role));
  await tester.pumpAndSettle();
}
