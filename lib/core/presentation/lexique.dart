// Libellés affichés du monde, écrits une seule fois. Le domaine ne connaît que les codes.
import '../../features/traversees/domain/entities/voie.dart';

/// Nom affiché d'une voie.
String libelleVoie(Voie voie) => switch (voie) {
  Voie.veneur => 'Veneur',
  Voie.pisteur => 'Pisteur',
  Voie.lanternier => 'Lanternier',
  Voie.heraut => 'Héraut',
};
