// Entité métier : un passeur, réduit ici à ce qu'il faut pour juger une traversée (story 3).
import 'package:equatable/equatable.dart';

import 'voie.dart';

class Passeur extends Equatable {
  const Passeur({required this.voie, required this.rang});

  /// Spécialité du passeur.
  final Voie voie;

  /// Niveau du passeur, de 1 à 5.
  final int rang;

  @override
  List<Object?> get props => [voie, rang];
}
