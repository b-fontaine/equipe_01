// Test du cas d'usage LancerLeDeDeLune : un dé à 20 faces, dont le hasard est injecté.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/services/source_de_hasard.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/lancer_le_de_de_lune.dart';

/// Retient les bornes demandées pour vérifier que le dé a bien 20 faces.
class _HasardEspion implements SourceDeHasard {
  (int, int)? bornes;

  @override
  int entre(int min, int max) {
    bornes = (min, max);
    return 14;
  }
}

void main() {
  test('lance un dé de 1 à 20 et renvoie sa valeur', () {
    final hasard = _HasardEspion();

    expect(LancerLeDeDeLune(hasard)(), 14);
    expect(hasard.bornes, (1, 20));
  });
}
