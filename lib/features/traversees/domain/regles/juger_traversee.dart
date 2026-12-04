// Règle métier pure : juger une traversée (règle 3 de l'énoncé, total et passage).
// Pas d'aléa ni d'horloge ici : l'éclat de la lune arrive en paramètre.
// Les autres sous-règles (lunes franches, souffle, usure, renom, rang) viendront dans les stories suivantes.
import 'package:equatable/equatable.dart';

import '../entities/passeur.dart';
import '../entities/route_de_traversee.dart';
import 'aptitude.dart';

/// Issue d'une traversée (codes du domaine).
enum Issue { tenue, rompue }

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
Jugement jugerTraversee(Passeur passeur, RouteDeTraversee route, int eclat) {
  final total = eclat + aptitude(passeur.voie, route.nature) + passeur.rang;
  return Jugement(
    total: total,
    issue: total >= route.peril ? Issue.tenue : Issue.rompue,
  );
}
