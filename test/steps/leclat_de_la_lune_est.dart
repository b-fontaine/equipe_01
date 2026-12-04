// Étape « l'éclat de la lune est {n} » : juge la traversée avec cet éclat.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

import '../helpers/traversee_en_cours.dart';

/// Usage: l'éclat de la lune est {11}
Future<void> leclatDeLaLuneEst(WidgetTester tester, num eclat) async {
  TraverseeEnCours.jugement = jugerTraversee(
    TraverseeEnCours.passeur!,
    TraverseeEnCours.route!,
    eclat.toInt(),
  );
}
