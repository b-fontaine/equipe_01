// États de la fiche d'un passeur : son historique en cours de lecture, prêt ou en erreur.
import 'package:equatable/equatable.dart';

import '../../traversees/domain/entities/traversee.dart';

sealed class FichePasseurState extends Equatable {
  const FichePasseurState();

  @override
  List<Object?> get props => [];
}

/// L'historique est en cours de lecture.
final class FichePasseurChargement extends FichePasseurState {
  const FichePasseurChargement();
}

/// L'historique du passeur est prêt.
final class FichePasseurPret extends FichePasseurState {
  const FichePasseurPret(this.historique);

  final List<Traversee> historique;

  @override
  List<Object?> get props => [historique];
}

/// Une erreur inattendue empêche de lire l'historique.
final class FichePasseurErreur extends FichePasseurState {
  const FichePasseurErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
