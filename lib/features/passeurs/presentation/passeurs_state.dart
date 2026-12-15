// États de l'écran du registre : ce que la page doit afficher à chaque instant.
import 'package:equatable/equatable.dart';

import '../../traversees/domain/entities/passeur.dart';

sealed class PasseursState extends Equatable {
  const PasseursState();

  @override
  List<Object?> get props => [];
}

/// Le registre est en cours de lecture.
final class PasseursChargement extends PasseursState {
  const PasseursChargement();
}

/// L'écran est prêt : liste des passeurs et éventuel message à afficher.
final class PasseursPret extends PasseursState {
  const PasseursPret({required this.passeurs, this.alerte});

  final List<Passeur> passeurs;
  final String? alerte;

  @override
  List<Object?> get props => [passeurs, alerte];
}

/// Une erreur inattendue empêche d'afficher l'écran.
final class PasseursErreur extends PasseursState {
  const PasseursErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
