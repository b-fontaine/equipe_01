// Cubit de la fiche d'un passeur : lit l'historique de ses traversées.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../traversees/domain/usecases/lire_historique_du_passeur.dart';
import 'fiche_passeur_state.dart';

class FichePasseurCubit extends Cubit<FichePasseurState> {
  FichePasseurCubit({required this._lireHistoriqueDuPasseur})
    : super(const FichePasseurChargement());

  final LireHistoriqueDuPasseur _lireHistoriqueDuPasseur;

  Future<void> charger(int passeurId) async {
    emit(const FichePasseurChargement());
    try {
      emit(FichePasseurPret(await _lireHistoriqueDuPasseur(passeurId)));
    } on Exception catch (e) {
      emit(FichePasseurErreur('Lecture de l’historique impossible : $e'));
    }
  }
}
