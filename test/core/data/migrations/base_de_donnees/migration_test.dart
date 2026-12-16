// dart format width=80
// ignore_for_file: unused_local_variable, unused_import
import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated/schema.dart';

import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;
import 'generated/schema_v4.dart' as v4;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('simple database migrations', () {
    // These simple tests verify all possible schema updates with a simple (no
    // data) migration. This is a quick way to ensure that written database
    // migrations properly alter the schema.
    const versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      group('from $fromVersion', () {
        for (final toVersion in versions.skip(i + 1)) {
          test('to $toVersion', () async {
            final schema = await verifier.schemaAt(fromVersion);
            final db = BaseDeDonnees(schema.newConnection());
            await verifier.migrateAndValidate(db, toVersion);
            await db.close();
          });
        }
      });
    }
  });

  // La version 2 ajoute la table passeurs et garde la table jets :
  // les jets déjà enregistrés dans un navigateur doivent survivre à la migration.
  test('la migration de v1 à v2 garde les jets existants', () async {
    const ancienJet = v1.JetsData(
      id: 1,
      valeur: 14,
      dd: 10,
      reussi: 1,
      lanceLe: 1796371200,
    );
    const jetApresMigration = v2.JetsData(
      id: 1,
      valeur: 14,
      dd: 10,
      reussi: 1,
      lanceLe: 1796371200,
    );

    await verifier.testWithDataIntegrity(
      oldVersion: 1,
      newVersion: 2,
      createOld: v1.DatabaseAtV1.new,
      createNew: v2.DatabaseAtV2.new,
      openTestedDatabase: BaseDeDonnees.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.jets, [ancienJet]);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.jets).get(), [jetApresMigration]);
        expect(await newDb.select(newDb.passeurs).get(), isEmpty);
      },
    );
  });

  // La version 3 ajoute la table routes : les passeurs déjà inscrits doivent survivre.
  test('la migration de v2 à v3 garde les passeurs existants', () async {
    await verifier.testWithDataIntegrity(
      oldVersion: 2,
      newVersion: 3,
      createOld: v2.DatabaseAtV2.new,
      createNew: v3.DatabaseAtV3.new,
      openTestedDatabase: BaseDeDonnees.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.passeurs, [
          const v2.PasseursData(
            id: 1,
            nom: 'Brume-Fauve',
            voieCode: 'veneur',
            rang: 1,
            renom: 0,
            souffleActuel: 30,
            proprietaire: 'pseudo-demo-2',
          ),
        ]);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.passeurs).get(), [
          const v3.PasseursData(
            id: 1,
            nom: 'Brume-Fauve',
            voieCode: 'veneur',
            rang: 1,
            renom: 0,
            souffleActuel: 30,
            proprietaire: 'pseudo-demo-2',
          ),
        ]);
        expect(await newDb.select(newDb.routes).get(), isEmpty);
      },
    );
  });

  // La version 4 ajoute la table traversees : les routes déjà ouvertes doivent survivre.
  test('la migration de v3 à v4 garde les routes existantes', () async {
    await verifier.testWithDataIntegrity(
      oldVersion: 3,
      newVersion: 4,
      createOld: v3.DatabaseAtV3.new,
      createNew: v4.DatabaseAtV4.new,
      openTestedDatabase: BaseDeDonnees.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.routes, [
          const v3.RoutesData(
            id: 1,
            titre: 'Gué des Saules',
            nature: 'bete',
            peril: 17,
            usure: 6,
            renomPromis: 100,
            statut: 'ouverte',
          ),
        ]);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.routes).get(), [
          const v4.RoutesData(
            id: 1,
            titre: 'Gué des Saules',
            nature: 'bete',
            peril: 17,
            usure: 6,
            renomPromis: 100,
            statut: 'ouverte',
          ),
        ]);
        expect(await newDb.select(newDb.traversees).get(), isEmpty);
      },
    );
  });
}
