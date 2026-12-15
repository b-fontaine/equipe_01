// Cubit de l'écran du registre : reçoit les actions de l'utilisateur et produit les états.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/domain/roles/require_role.dart';
import '../../traversees/domain/entities/voie.dart';
import '../domain/usecases/inscrire_passeur.dart';
import '../domain/usecases/lire_registre.dart';
import 'passeurs_state.dart';

class PasseursCubit extends Cubit<PasseursState> {
  PasseursCubit({required this._inscrirePasseur, required this._lireRegistre})
    : super(const PasseursChargement());

  final InscrirePasseur _inscrirePasseur;
  final LireRegistre _lireRegistre;

  Future<void> charger() async {
    emit(const PasseursChargement());
    try {
      emit(PasseursPret(passeurs: await _lireRegistre()));
    } on Exception catch (e) {
      emit(PasseursErreur('Lecture du registre impossible : $e'));
    }
  }

  Future<void> inscrire({
    required String nom,
    required Voie voie,
    required String proprietaire,
  }) async {
    try {
      final inscrit = await _inscrirePasseur(
        nom: nom,
        voie: voie,
        proprietaire: proprietaire,
      );
      emit(
        PasseursPret(
          passeurs: await _lireRegistre(),
          alerte: '${inscrit.nom} est inscrit au registre.',
        ),
      );
    } on AccesRefuse catch (refus) {
      _alerter(refus.toString());
    } on NomDePasseurVide catch (refus) {
      _alerter(refus.toString());
    } on ProprietaireVide catch (refus) {
      _alerter(refus.toString());
    } on Exception catch (e) {
      emit(PasseursErreur('Inscription impossible : $e'));
    }
  }

  /// Affiche [message] sans changer la liste. Un état égal au précédent est ignoré :
  /// on efface d'abord l'alerte pour qu'un second refus identique s'affiche de nouveau.
  void _alerter(String message) {
    final actuel = state;
    final passeurs = actuel is PasseursPret ? actuel.passeurs : const <Never>[];
    if (actuel is PasseursPret && actuel.alerte == message) {
      emit(PasseursPret(passeurs: passeurs));
    }
    emit(PasseursPret(passeurs: passeurs, alerte: message));
  }
}
