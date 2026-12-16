// Entité métier : une traversée jugée, telle qu'elle est inscrite au registre.
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/issue.dart';
import '../../../../core/domain/entities/passeur.dart';
import '../../../../core/domain/entities/route_de_traversee.dart';

class Traversee extends Equatable {
  const Traversee({
    this.id,
    required this.passeur,
    required this.route,
    required this.eclat,
    required this.total,
    required this.issue,
    required this.rangAvant,
  });

  /// Identifiant attribué par la base ; nul tant que la traversée n'est pas enregistrée.
  final int? id;

  /// Le passeur, avec sa fiche d'aujourd'hui (son rang a pu changer depuis).
  final Passeur passeur;
  final RouteDeTraversee route;

  /// Éclat de la lune saisi par le greffier, de 1 à 20.
  final int eclat;

  /// Total calculé par la règle au moment du jugement.
  final int total;
  final Issue issue;

  /// Rang du passeur au moment du jugement.
  final int rangAvant;

  /// La même traversée, avec l'identifiant [nouvelId].
  Traversee copierAvecId(int nouvelId) => Traversee(
    id: nouvelId,
    passeur: passeur,
    route: route,
    eclat: eclat,
    total: total,
    issue: issue,
    rangAvant: rangAvant,
  );

  @override
  List<Object?> get props => [
    id,
    passeur,
    route,
    eclat,
    total,
    issue,
    rangAvant,
  ];
}
