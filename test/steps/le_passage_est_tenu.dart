// Étape « le passage est tenu » : vérifie l'issue du dernier jugement.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

import '../helpers/traversee_en_cours.dart';

/// Usage: le passage est tenu
Future<void> lePassageEstTenu(WidgetTester tester) async {
  expect(TraverseeEnCours.jugement?.issue, Issue.tenue);
}
