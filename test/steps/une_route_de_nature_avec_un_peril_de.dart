// Étape « une route de nature {'…'} avec un péril de {n} » : fixe la route à traverser.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';

import '../helpers/traversee_en_cours.dart';

/// Usage: une route de nature {'bete'} avec un péril de {17}
Future<void> uneRouteDeNatureAvecUnPerilDe(
  WidgetTester tester,
  String nature,
  num peril,
) async {
  TraverseeEnCours.route = RouteDeTraversee(
    nature: NatureDePeril.values.byName(nature),
    peril: peril.toInt(),
    usure: 6,
    renomPromis: 100,
  );
}
