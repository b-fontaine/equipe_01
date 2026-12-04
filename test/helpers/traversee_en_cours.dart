// État partagé par les étapes du scénario « Jugement d'une traversée » :
// chaque étape remplit une pièce, puis « l'éclat de la lune est » lance le jugement.
import 'package:projet_fil_rouge/features/traversees/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

class TraverseeEnCours {
  static Passeur? passeur;
  static RouteDeTraversee? route;
  static Jugement? jugement;

  static void vider() {
    passeur = null;
    route = null;
    jugement = null;
  }
}
