// Test du repository drift des routes sur une base en mémoire : enregistrer, puis relire.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/features/routes/data/routes_repository_drift.dart';

void main() {
  late BaseDeDonnees base;
  late RoutesRepositoryDrift repository;

  setUp(() {
    base = BaseDeDonnees(NativeDatabase.memory());
    repository = RoutesRepositoryDrift(base);
  });
  tearDown(() => base.close());

  const gue = RouteDeTraversee(
    titre: 'Gué des Saules',
    nature: NatureDePeril.bete,
    peril: 17,
    usure: 6,
    renomPromis: 100,
  );
  const col = RouteDeTraversee(
    titre: 'Col du Fanal',
    nature: NatureDePeril.mirage,
    peril: 10,
    usure: 4,
    renomPromis: 400,
    statut: StatutDeRoute.fermee,
  );

  test('relit les routes avec toutes leurs valeurs, par titre', () async {
    final gueEnregistre = await repository.enregistrer(gue);
    final colEnregistre = await repository.enregistrer(col);

    expect(gueEnregistre, gue.copierAvecId(1));
    expect(await repository.toutes(), [colEnregistre, gueEnregistre]);
  });

  test('stocke la nature et le statut par leur code', () async {
    await repository.enregistrer(col);

    final ligne = await base
        .customSelect('SELECT nature, statut FROM routes')
        .getSingle();
    expect(ligne.read<String>('nature'), 'mirage');
    expect(ligne.read<String>('statut'), 'fermee');
  });
}
