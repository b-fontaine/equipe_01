// Définition drift de la table `routes` : noms de table et de colonnes en ASCII snake_case.
// Une contrainte CHECK cite sa propre colonne : c'est l'écriture prévue par drift.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

/// Une ligne de la table `routes` (nom distinct de l'entité `RouteDeTraversee` du domaine).
@DataClassName('RouteLigne')
class Routes extends Table {
  @override
  String get tableName => 'routes';

  IntColumn get id => integer().autoIncrement()();

  /// Titre de la route, colonne `titre`, non vide.
  TextColumn get titre => text().check(titre.length.isBiggerOrEqualValue(1))();

  /// Code de la nature du péril, colonne `nature`.
  TextColumn get nature => text().check(
    nature.isIn(const ['bete', 'terrain', 'mirage', 'faction']),
  )();

  /// Total à atteindre, colonne `peril`, au moins 1.
  IntColumn get peril => integer().check(peril.isBiggerOrEqualValue(1))();

  /// Souffle perdu en cas d'échec, colonne `usure`, au moins 0.
  IntColumn get usure => integer().check(usure.isBiggerOrEqualValue(0))();

  /// Renom gagné en cas de réussite, colonne `renom_promis`, au moins 0.
  IntColumn get renomPromis =>
      integer().check(renomPromis.isBiggerOrEqualValue(0))();

  /// Code du statut, colonne `statut` : `ouverte` ou `fermee`.
  TextColumn get statut =>
      text().check(statut.isIn(const ['ouverte', 'fermee']))();
}
