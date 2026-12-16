// Règle métier pure : le souffle d'un passeur au rang 1, selon sa voie (valeurs figées de l'énoncé).
import '../entities/voie.dart';

/// Souffle d'un passeur de [voie] à son inscription (rang 1).
int souffleAuRang1(Voie voie) => switch (voie) {
  Voie.veneur => 30,
  Voie.pisteur => 22,
  Voie.lanternier => 16,
  Voie.heraut => 24,
};
