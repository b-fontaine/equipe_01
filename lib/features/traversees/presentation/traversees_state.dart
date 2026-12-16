// États de l'écran des traversées : ce que la page doit afficher à chaque instant.
import 'package:equatable/equatable.dart';

import '../domain/entities/traversee.dart';

sealed class TraverseesState extends Equatable {
  const TraverseesState();

  @override
  List<Object?> get props => [];
}

/// Le registre est en cours de lecture.
final class TraverseesChargement extends TraverseesState {
  const TraverseesChargement();
}

/// L'écran est prêt : registre, dernière traversée jugée et éventuel message à afficher.
final class TraverseesPret extends TraverseesState {
  const TraverseesPret({required this.traversees, this.derniere, this.alerte});

  final List<Traversee> traversees;

  /// Traversée jugée depuis l'ouverture de l'écran ; nulle au départ.
  final Traversee? derniere;
  final String? alerte;

  @override
  List<Object?> get props => [traversees, derniere, alerte];
}

/// Une erreur inattendue empêche d'afficher l'écran.
final class TraverseesErreur extends TraverseesState {
  const TraverseesErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
