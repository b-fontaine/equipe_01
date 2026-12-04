// Étape « le total est {n} » : vérifie le total du dernier jugement.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/traversee_en_cours.dart';

/// Usage: le total est {17}
Future<void> leTotalEst(WidgetTester tester, num total) async {
  expect(TraverseeEnCours.jugement?.total, total.toInt());
}
