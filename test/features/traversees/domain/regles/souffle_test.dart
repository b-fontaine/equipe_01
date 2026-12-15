// Tests du souffle au rang 1 de chaque voie (valeurs figées de l'énoncé).
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/souffle.dart';

void main() {
  const attendus = {
    Voie.veneur: 30,
    Voie.pisteur: 22,
    Voie.lanternier: 16,
    Voie.heraut: 24,
  };

  for (final MapEntry(key: voie, value: souffle) in attendus.entries) {
    test('un ${voie.name} commence avec $souffle de souffle', () {
      expect(souffleAuRang1(voie), souffle);
    });
  }
}
