// Règle métier pure : juger une traversée (règles 2 et 3 de l'énoncé : lunes franches, total et passage).
// Pas d'aléa ni d'horloge ici : l'éclat de la lune arrive en paramètre.
// Les autres sous-règles (souffle, usure, renom, rang) viendront dans les stories suivantes.
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/passeur.dart';
import '../../../../core/domain/entities/route_de_traversee.dart';
import 'aptitude.dart';

/// Issue d'une traversée ; [code] est le code du domaine, enregistré tel quel.
enum Issue {
  tenue('tenue'),
  rompue('rompue'),
  tenuePleineLune('tenue_pleine_lune'),
  rompueLuneNoire('rompue_lune_noire');

  const Issue(this.code);

  final String code;
}

/// Erreur levée quand l'éclat n'est pas un entier de 1 à 20 ; rien n'est jugé.
class EclatInvalide implements Exception {
  const EclatInvalide(this.eclat);

  /// Éclat refusé.
  final int eclat;

  /// Code d'erreur du domaine.
  String get code => 'eclat_invalide';

  @override
  String toString() => 'EclatInvalide($code : $eclat)';
}

/// Résultat du jugement d'une traversée.
class Jugement extends Equatable {
  const Jugement({required this.total, required this.issue});

  /// Éclat + aptitude de la voie face à la nature de la route + rang.
  final int total;

  /// Passage tenu ou rompu.
  final Issue issue;

  @override
  List<Object?> get props => [total, issue];
}

/// Juge la traversée de [route] par [passeur] avec l'éclat de la lune [eclat].
///
/// Lève [EclatInvalide] si l'éclat n'est pas entre 1 et 20 inclus.
/// Un éclat de 20 tient toujours, un éclat de 1 rompt toujours, quel que soit
/// le total (qui reste calculé) ; ce test précède la comparaison au péril.
Jugement jugerTraversee(Passeur passeur, RouteDeTraversee route, int eclat) {
  if (eclat < 1 || eclat > 20) throw EclatInvalide(eclat);

  final total = eclat + aptitude(passeur.voie, route.nature) + passeur.rang;
  final issue = switch (eclat) {
    20 => Issue.tenuePleineLune,
    1 => Issue.rompueLuneNoire,
    _ => total >= route.peril ? Issue.tenue : Issue.rompue,
  };
  return Jugement(total: total, issue: issue);
}
