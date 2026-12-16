// Base SQLite de l'application (drift) : liste des tables, version du schéma et migrations.
import 'package:drift/drift.dart';

import '../../features/jets/data/table_jets.dart';
import '../../features/passeurs/data/table_passeurs.dart';
import '../../features/routes/data/table_routes.dart';
import '../../features/traversees/data/table_traversees.dart';
import 'base_de_donnees.steps.dart';
import 'connexion.dart';

part 'base_de_donnees.g.dart';

@DriftDatabase(tables: [Jets, Passeurs, Routes, Traversees])
class BaseDeDonnees extends _$BaseDeDonnees {
  /// Ouvre la base persistante de l'application, ou celle fournie (base en mémoire des tests).
  BaseDeDonnees([QueryExecutor? executor])
    : super(executor ?? ouvrirConnexion());

  /// À augmenter de 1 à chaque changement du schéma (voir docs/ARCHITECTURE.md, section 7).
  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: stepByStep(
      // Version 2 : table des passeurs (story 1). La fonctionnalité d'exemple jets est gardée.
      from1To2: (m, schema) async {
        await m.createTable(schema.passeurs);
      },
      // Version 3 : table des routes (story 2).
      from2To3: (m, schema) async {
        await m.createTable(schema.routes);
      },
      // Version 4 : table des traversées jugées (stories 3, 4 et 7).
      from3To4: (m, schema) async {
        await m.createTable(schema.traversees);
      },
    ),
    beforeOpen: (details) async {
      // SQLite n'applique les clés étrangères que si on le lui demande, à chaque ouverture.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
