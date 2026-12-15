// Test du repository drift des passeurs sur une base en mémoire : inscrire, puis relire.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_repository_drift.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/voie.dart';

void main() {
  late BaseDeDonnees base;
  late PasseursRepositoryDrift repository;

  setUp(() {
    base = BaseDeDonnees(NativeDatabase.memory());
    repository = PasseursRepositoryDrift(base);
  });
  tearDown(() => base.close());

  test('relit les passeurs inscrits, par ordre alphabétique', () async {
    await repository.inscrire(
      const Passeur(
        nom: 'Fanal-Gris',
        voie: Voie.lanternier,
        rang: 1,
        souffleActuel: 16,
        proprietaire: 'pseudo-demo-3',
      ),
    );
    await repository.inscrire(
      const Passeur(
        nom: 'Brume-Fauve',
        voie: Voie.veneur,
        rang: 1,
        souffleActuel: 30,
        proprietaire: 'pseudo-demo-2',
      ),
    );

    expect(await repository.tous(), const [
      Passeur(
        id: 2,
        nom: 'Brume-Fauve',
        voie: Voie.veneur,
        rang: 1,
        souffleActuel: 30,
        proprietaire: 'pseudo-demo-2',
      ),
      Passeur(
        id: 1,
        nom: 'Fanal-Gris',
        voie: Voie.lanternier,
        rang: 1,
        souffleActuel: 16,
        proprietaire: 'pseudo-demo-3',
      ),
    ]);
  });

  test('stocke la voie par son code (colonne voie_code)', () async {
    await repository.inscrire(
      const Passeur(
        nom: 'Voix-Claire',
        voie: Voie.heraut,
        rang: 1,
        souffleActuel: 24,
        proprietaire: 'pseudo-demo-4',
      ),
    );

    final ligne = await base
        .customSelect('SELECT voie_code FROM passeurs')
        .getSingle();
    expect(ligne.read<String>('voie_code'), 'heraut');
  });
}
