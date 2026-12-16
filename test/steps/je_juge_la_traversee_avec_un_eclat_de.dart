// Étape « je juge la traversée avec un éclat de {…} » : saisit l'éclat et valide.
import 'package:flutter_test/flutter_test.dart';

import '../helpers/ecran_des_traversees.dart';

/// Usage: je juge la traversée avec un éclat de {10}
Future<void> jeJugeLaTraverseeAvecUnEclatDe(WidgetTester tester, num eclat) =>
    jugerAvecEclat(tester, '$eclat');
