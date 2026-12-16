// Étape « un veneur de rang {n} » : repart d'une traversée vide avec un veneur du rang donné.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/voie.dart';

import '../helpers/traversee_en_cours.dart';

/// Usage: un veneur de rang {1}
Future<void> unVeneurDeRang(WidgetTester tester, num rang) async {
  TraverseeEnCours.vider();
  addTearDown(TraverseeEnCours.vider);
  TraverseeEnCours.passeur = Passeur(
    voie: Voie.veneur,
    rang: rang.toInt(),
    souffleActuel: 30,
  );
}
