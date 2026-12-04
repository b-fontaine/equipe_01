// Tests de la table des aptitudes : ce que chaque voie apporte face à chaque nature de péril.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/aptitude.dart';

void main() {
  // Valeurs figées de l'énoncé (thème A, clou niveau 1).
  const table = {
    Voie.veneur: [5, 1, 0, 0],
    Voie.pisteur: [1, 5, 0, 0],
    Voie.lanternier: [0, 1, 5, 1],
    Voie.heraut: [1, 0, 1, 5],
  };
  const natures = [
    NatureDePeril.bete,
    NatureDePeril.terrain,
    NatureDePeril.mirage,
    NatureDePeril.faction,
  ];

  for (final MapEntry(key: voie, value: valeurs) in table.entries) {
    for (var i = 0; i < natures.length; i++) {
      test(
        '${voie.name} face à ${natures[i].name} : aptitude ${valeurs[i]}',
        () {
          expect(aptitude(voie, natures[i]), valeurs[i]);
        },
      );
    }
  }
}
