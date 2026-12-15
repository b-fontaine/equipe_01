// Entité métier : une route de brume, ouverte par le greffier, contre laquelle on juge une traversée.
// Nommée RouteDeTraversee pour ne pas se confondre avec la classe Route de Flutter.
import 'package:equatable/equatable.dart';

import 'nature_de_peril.dart';

/// Une route ouverte accepte des traversées ; une route fermée n'en accepte plus.
enum StatutDeRoute { ouverte, fermee }

class RouteDeTraversee extends Equatable {
  const RouteDeTraversee({
    this.id,
    this.titre = '',
    required this.nature,
    required this.peril,
    required this.usure,
    required this.renomPromis,
    this.statut = StatutDeRoute.ouverte,
  });

  /// Identifiant attribué par la base ; nul tant que la route n'est pas enregistrée.
  final int? id;

  /// Titre affiché de la route.
  final String titre;

  /// Nature du danger de la route.
  final NatureDePeril nature;

  /// Total à atteindre pour tenir le passage.
  final int peril;

  /// Souffle perdu quand le passage est rompu.
  final int usure;

  /// Renom gagné quand le passage est tenu.
  final int renomPromis;

  final StatutDeRoute statut;

  /// La même route, avec l'identifiant [nouvelId].
  RouteDeTraversee copierAvecId(int nouvelId) => RouteDeTraversee(
    id: nouvelId,
    titre: titre,
    nature: nature,
    peril: peril,
    usure: usure,
    renomPromis: renomPromis,
    statut: statut,
  );

  @override
  List<Object?> get props => [
    id,
    titre,
    nature,
    peril,
    usure,
    renomPromis,
    statut,
  ];
}
