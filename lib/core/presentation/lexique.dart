// Libellés affichés du monde, écrits une seule fois. Le domaine ne connaît que les codes.
import '../domain/entities/nature_de_peril.dart';
import '../domain/entities/route_de_traversee.dart';
import '../domain/entities/voie.dart';

/// Nom affiché d'une voie.
String libelleVoie(Voie voie) => switch (voie) {
  Voie.veneur => 'Veneur',
  Voie.pisteur => 'Pisteur',
  Voie.lanternier => 'Lanternier',
  Voie.heraut => 'Héraut',
};

/// Nom affiché d'une nature de péril.
String libelleNature(NatureDePeril nature) => switch (nature) {
  NatureDePeril.bete => 'Bête',
  NatureDePeril.terrain => 'Terrain',
  NatureDePeril.mirage => 'Mirage',
  NatureDePeril.faction => 'Faction',
};

/// Nom affiché du statut d'une route.
String libelleStatut(StatutDeRoute statut) => switch (statut) {
  StatutDeRoute.ouverte => 'ouverte',
  StatutDeRoute.fermee => 'fermée',
};
