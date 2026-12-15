// Cubit de l'écran des routes : reçoit les actions de l'utilisateur et produit les états.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/domain/entities/nature_de_peril.dart';
import '../../../core/domain/entities/route_de_traversee.dart';
import '../../../core/domain/roles/require_role.dart';
import '../domain/usecases/lire_routes.dart';
import '../domain/usecases/ouvrir_route.dart';
import 'routes_state.dart';

class RoutesCubit extends Cubit<RoutesState> {
  RoutesCubit({required this._ouvrirRoute, required this._lireRoutes})
    : super(const RoutesChargement());

  final OuvrirRoute _ouvrirRoute;
  final LireRoutes _lireRoutes;

  Future<void> charger() async {
    emit(const RoutesChargement());
    try {
      emit(RoutesPret(routes: await _lireRoutes()));
    } on Exception catch (e) {
      emit(RoutesErreur('Lecture des routes impossible : $e'));
    }
  }

  /// Ouvre une route. Renvoie vrai si elle est enregistrée, faux si elle est refusée.
  Future<bool> ouvrir({
    required String titre,
    required NatureDePeril nature,
    required int? peril,
    required int? usure,
    required int? renomPromis,
  }) async {
    try {
      final route = await _ouvrirRoute(
        titre: titre,
        nature: nature,
        peril: peril,
        usure: usure,
        renomPromis: renomPromis,
      );
      emit(
        RoutesPret(
          routes: await _lireRoutes(),
          alerte: 'La route « ${route.titre} » est ouverte.',
        ),
      );
      return true;
    } on AccesRefuse catch (refus) {
      _alerter(refus.toString());
    } on RouteInvalide catch (refus) {
      _alerter(refus.message);
    } on Exception catch (e) {
      emit(RoutesErreur('Ouverture de la route impossible : $e'));
    }
    return false;
  }

  /// Affiche [message] sans changer la liste. Un état égal au précédent est ignoré :
  /// on efface d'abord l'alerte pour qu'un second refus identique s'affiche de nouveau.
  void _alerter(String message) {
    final actuel = state;
    final routes = actuel is RoutesPret
        ? actuel.routes
        : const <RouteDeTraversee>[];
    if (actuel is RoutesPret && actuel.alerte == message) {
      emit(RoutesPret(routes: routes));
    }
    emit(RoutesPret(routes: routes, alerte: message));
  }
}
