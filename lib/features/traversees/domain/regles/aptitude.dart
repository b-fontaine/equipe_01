// Règle métier pure : l'aptitude d'une voie face à une nature de péril (valeurs figées de l'énoncé).
import '../../../../core/domain/entities/nature_de_peril.dart';
import '../../../../core/domain/entities/voie.dart';

/// Bonus qu'apporte la [voie] d'un passeur face à une route de [nature] donnée.
int aptitude(Voie voie, NatureDePeril nature) => switch ((voie, nature)) {
  (Voie.veneur, NatureDePeril.bete) => 5,
  (Voie.veneur, NatureDePeril.terrain) => 1,
  (Voie.veneur, _) => 0,
  (Voie.pisteur, NatureDePeril.bete) => 1,
  (Voie.pisteur, NatureDePeril.terrain) => 5,
  (Voie.pisteur, _) => 0,
  (Voie.lanternier, NatureDePeril.bete) => 0,
  (Voie.lanternier, NatureDePeril.mirage) => 5,
  (Voie.lanternier, _) => 1,
  (Voie.heraut, NatureDePeril.terrain) => 0,
  (Voie.heraut, NatureDePeril.faction) => 5,
  (Voie.heraut, _) => 1,
};
