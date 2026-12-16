// Définition drift de la table `traversees` : noms de table et de colonnes en ASCII snake_case.
// Une contrainte CHECK cite sa propre colonne : c'est l'écriture prévue par drift.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

import '../../passeurs/data/table_passeurs.dart';
import '../../routes/data/table_routes.dart';

/// Une ligne de la table `traversees` (nom distinct de l'entité `Traversee` du domaine).
@DataClassName('TraverseeLigne')
class Traversees extends Table {
  @override
  String get tableName => 'traversees';

  IntColumn get id => integer().autoIncrement()();

  /// Passeur jugé, colonne `passeur_id` : il doit exister.
  IntColumn get passeurId => integer().references(Passeurs, #id)();

  /// Route empruntée, colonne `route_id` : elle doit exister.
  IntColumn get routeId => integer().references(Routes, #id)();

  /// Éclat de la lune saisi, colonne `eclat`, de 1 à 20.
  IntColumn get eclat => integer().check(eclat.isBetweenValues(1, 20))();

  /// Total calculé, colonne `total`.
  IntColumn get total => integer()();

  /// Code de l'issue, colonne `issue`.
  TextColumn get issue => text().check(
    issue.isIn(const [
      'tenue',
      'rompue',
      'tenue_pleine_lune',
      'rompue_lune_noire',
    ]),
  )();

  /// Rang au moment du jugement, colonne `rang_avant`, de 1 à 5.
  IntColumn get rangAvant => integer().check(rangAvant.isBetweenValues(1, 5))();
}
