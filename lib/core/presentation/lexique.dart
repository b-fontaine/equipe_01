// Libellés affichés du monde, écrits une seule fois. Le domaine ne connaît que les codes.
import '../domain/entities/issue.dart';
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

/// Nom affiché de l'issue d'une traversée.
String libelleIssue(Issue issue) => switch (issue) {
  Issue.tenue => 'Passage tenu',
  Issue.rompue => 'Passage rompu',
  Issue.tenuePleineLune => 'Pleine cendrelune, passage tenu',
  Issue.rompueLuneNoire => 'Lune noire, passage rompu',
};

/// Nom du décor affiché pour une nature de péril ; nul tant qu'aucune route n'est choisie.
String libelleDecor(NatureDePeril? nature) => switch (nature) {
  null => 'La brume attend',
  NatureDePeril.bete => 'La forêt aux yeux jaunes',
  NatureDePeril.terrain => 'Le col brisé',
  NatureDePeril.mirage => 'La brume qui ment',
  NatureDePeril.faction => 'Le pont des péages',
};
