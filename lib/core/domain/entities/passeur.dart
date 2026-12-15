// Entité métier : un passeur du registre. Le jugement d'une traversée n'utilise que sa voie et son rang.
import 'package:equatable/equatable.dart';

import 'voie.dart';

class Passeur extends Equatable {
  const Passeur({
    this.id,
    this.nom = '',
    required this.voie,
    required this.rang,
    this.renom = 0,
    required this.souffleActuel,
    this.proprietaire = '',
  });

  /// Identifiant attribué par la base ; nul tant que le passeur n'est pas inscrit.
  final int? id;

  /// Nom du passeur (pseudonyme fictif).
  final String nom;

  /// Spécialité du passeur.
  final Voie voie;

  /// Niveau du passeur, de 1 à 5.
  final int rang;

  /// Points de réputation cumulés.
  final int renom;

  /// Points d'endurance restants. Obligatoire : 0 veut dire « épuisé », jamais « non renseigné ».
  final int souffleActuel;

  /// Identifiant (pseudonyme) de l'utilisateur à qui appartient la fiche.
  final String proprietaire;

  /// Le même passeur, avec l'identifiant [nouvelId].
  Passeur copierAvecId(int nouvelId) => Passeur(
    id: nouvelId,
    nom: nom,
    voie: voie,
    rang: rang,
    renom: renom,
    souffleActuel: souffleActuel,
    proprietaire: proprietaire,
  );

  @override
  List<Object?> get props => [
    id,
    nom,
    voie,
    rang,
    renom,
    souffleActuel,
    proprietaire,
  ];
}
