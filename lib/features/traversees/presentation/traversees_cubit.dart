// Cubit de l'écran des traversées : reçoit les actions de l'utilisateur et produit les états.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/domain/entities/passeur.dart';
import '../../../core/domain/entities/route_de_traversee.dart';
import '../../../core/domain/roles/require_role.dart';
import '../domain/regles/juger_traversee.dart';
import '../domain/usecases/juger_une_traversee.dart';
import '../domain/usecases/lancer_le_de_de_lune.dart';
import '../domain/usecases/lire_traversees.dart';
import 'traversees_state.dart';

class TraverseesCubit extends Cubit<TraverseesState> {
  TraverseesCubit({
    required this._jugerUneTraversee,
    required this._lireTraversees,
    required this._lancerLeDeDeLune,
  }) : super(const TraverseesChargement());

  final JugerUneTraversee _jugerUneTraversee;
  final LireTraversees _lireTraversees;
  final LancerLeDeDeLune _lancerLeDeDeLune;

  Future<void> charger() async {
    emit(const TraverseesChargement());
    try {
      emit(TraverseesPret(traversees: await _lireTraversees()));
    } on Exception catch (e) {
      emit(TraverseesErreur('Lecture du registre impossible : $e'));
    }
  }

  /// Lance le dé et renvoie sa valeur ; rien n'est jugé.
  int lancerLeDe() => _lancerLeDeDeLune();

  /// Juge une traversée. Un [eclat] nul veut dire que la saisie n'était pas un nombre :
  /// il est remplacé par 0, que la règle refuse.
  Future<void> juger({
    required Passeur passeur,
    required RouteDeTraversee route,
    required int? eclat,
  }) async {
    try {
      final jugee = await _jugerUneTraversee(
        passeur: passeur,
        route: route,
        eclat: eclat ?? 0,
      );
      emit(
        TraverseesPret(traversees: await _lireTraversees(), derniere: jugee),
      );
    } on AccesRefuse catch (refus) {
      _alerter(refus.toString());
    } on RouteFermee catch (refus) {
      _alerter(refus.toString());
    } on EclatInvalide {
      _alerter('L’éclat doit être un nombre entier de 1 à 20.');
    } on Exception catch (e) {
      emit(TraverseesErreur('Jugement impossible : $e'));
    }
  }

  /// Affiche [message] sans changer le registre. Un état égal au précédent est ignoré :
  /// on efface d'abord l'alerte pour qu'un second refus identique s'affiche de nouveau.
  void _alerter(String message) {
    final pret = switch (state) {
      final TraverseesPret p => p,
      _ => const TraverseesPret(traversees: []),
    };
    if (pret.alerte == message) {
      emit(
        TraverseesPret(traversees: pret.traversees, derniere: pret.derniere),
      );
    }
    emit(
      TraverseesPret(
        traversees: pret.traversees,
        derniere: pret.derniere,
        alerte: message,
      ),
    );
  }
}
