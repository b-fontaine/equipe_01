// Définition drift de la table `passeurs` : noms de table et de colonnes en ASCII snake_case.
// Une contrainte CHECK cite sa propre colonne : c'est l'écriture prévue par drift.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

/// Une ligne de la table `passeurs` (nom distinct de l'entité `Passeur` du domaine).
@DataClassName('PasseurLigne')
class Passeurs extends Table {
  @override
  String get tableName => 'passeurs';

  IntColumn get id => integer().autoIncrement()();

  /// Nom du passeur (pseudonyme fictif), colonne `nom`, non vide.
  TextColumn get nom => text().check(nom.length.isBiggerOrEqualValue(1))();

  /// Code de la voie, colonne `voie_code` : `veneur`, `pisteur`, `lanternier` ou `heraut`.
  TextColumn get voieCode => text().check(
    voieCode.isIn(const ['veneur', 'pisteur', 'lanternier', 'heraut']),
  )();

  /// Rang, colonne `rang`, de 1 à 5.
  IntColumn get rang => integer().check(rang.isBetweenValues(1, 5))();

  /// Renom cumulé, colonne `renom`, au moins 0.
  IntColumn get renom => integer().check(renom.isBiggerOrEqualValue(0))();

  /// Souffle restant, colonne `souffle_actuel`, au moins 0.
  IntColumn get souffleActuel =>
      integer().check(souffleActuel.isBiggerOrEqualValue(0))();

  /// Pseudonyme de l'utilisateur propriétaire de la fiche, colonne `proprietaire`.
  TextColumn get proprietaire => text()();
}
