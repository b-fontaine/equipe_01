// Entité métier : une route, réduite ici à ce qu'il faut pour juger une traversée (story 3).
// Nommée RouteDeTraversee pour ne pas se confondre avec la classe Route de Flutter.
import 'package:equatable/equatable.dart';

import 'nature_de_peril.dart';

class RouteDeTraversee extends Equatable {
  const RouteDeTraversee({required this.nature, required this.peril});

  /// Nature du danger de la route.
  final NatureDePeril nature;

  /// Total à atteindre pour tenir le passage.
  final int peril;

  @override
  List<Object?> get props => [nature, peril];
}
