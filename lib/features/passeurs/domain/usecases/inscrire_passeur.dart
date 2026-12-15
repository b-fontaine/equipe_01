// Cas d'usage protégé (story 1) : seul le greffier inscrit un passeur, au rang 1,
// avec le souffle de départ de sa voie.
import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../../../traversees/domain/entities/passeur.dart';
import '../../../traversees/domain/entities/voie.dart';
import '../../../traversees/domain/regles/souffle.dart';
import '../repositories/passeurs_repository.dart';

/// Erreur levée quand le nom du passeur est vide.
class NomDePasseurVide implements Exception {
  const NomDePasseurVide();

  @override
  String toString() => 'Le nom du passeur est obligatoire.';
}

/// Erreur levée quand le propriétaire de la fiche est vide.
class ProprietaireVide implements Exception {
  const ProprietaireVide();

  @override
  String toString() => 'Le propriétaire de la fiche est obligatoire.';
}

class InscrirePasseur {
  InscrirePasseur(this._repository, this._utilisateur);

  static const garde = RequireRole({Role.greffier});

  final PasseursRepository _repository;
  final UtilisateurCourant _utilisateur;

  /// Inscrit un passeur et le renvoie avec son identifiant.
  ///
  /// Lève [AccesRefuse] si le rôle courant n'est pas greffier, [NomDePasseurVide]
  /// ou [ProprietaireVide] si un champ est vide ; rien n'est alors enregistré.
  Future<Passeur> call({
    required String nom,
    required Voie voie,
    required String proprietaire,
  }) async {
    garde.verifier(_utilisateur);
    final nomPropre = nom.trim();
    final proprietairePropre = proprietaire.trim();
    if (nomPropre.isEmpty) throw const NomDePasseurVide();
    if (proprietairePropre.isEmpty) throw const ProprietaireVide();

    return _repository.inscrire(
      Passeur(
        nom: nomPropre,
        voie: voie,
        rang: 1,
        renom: 0,
        souffleActuel: souffleAuRang1(voie),
        proprietaire: proprietairePropre,
      ),
    );
  }
}
