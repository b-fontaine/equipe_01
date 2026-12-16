// Fausses pièces partagées par les tests : elles remplacent le hasard, l'heure et les repositories.
import 'package:mocktail/mocktail.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/services/horloge.dart';
import 'package:projet_fil_rouge/features/jets/domain/repositories/jets_repository.dart';
import 'package:projet_fil_rouge/features/jets/domain/services/source_de_hasard.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/repositories/passeurs_repository.dart';
import 'package:projet_fil_rouge/features/routes/domain/repositories/routes_repository.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/repositories/traversees_repository.dart';

/// Source de hasard qui renvoie toujours la même valeur.
class FausseSourceDeHasard implements SourceDeHasard {
  FausseSourceDeHasard(this.valeur);

  int valeur;

  @override
  int entre(int min, int max) => valeur;
}

/// Horloge arrêtée sur un instant fixe.
class FausseHorloge implements Horloge {
  FausseHorloge(this.instant);

  DateTime instant;

  @override
  DateTime maintenant() => instant;
}

/// Repository simulé avec mocktail : on lui dicte ses réponses dans chaque test.
class MockJetsRepository extends Mock implements JetsRepository {}

/// Registre des passeurs en mémoire : attribue les identifiants 1, 2, 3…
class FauxPasseursRepository implements PasseursRepository {
  final passeurs = <Passeur>[];

  @override
  Future<Passeur> inscrire(Passeur passeur) async {
    final inscrit = passeur.copierAvecId(passeurs.length + 1);
    passeurs.add(inscrit);
    return inscrit;
  }

  @override
  Future<List<Passeur>> tous() async => List.of(passeurs);
}

/// Routes en mémoire : attribue les identifiants 1, 2, 3… ; [enPanne] simule une base indisponible.
class FauxRoutesRepository implements RoutesRepository {
  final routes = <RouteDeTraversee>[];
  bool enPanne = false;

  @override
  Future<RouteDeTraversee> enregistrer(RouteDeTraversee route) async {
    final enregistree = route.copierAvecId(routes.length + 1);
    routes.add(enregistree);
    return enregistree;
  }

  @override
  Future<List<RouteDeTraversee>> toutes() async {
    if (enPanne) throw Exception('base indisponible');
    return List.of(routes);
  }
}

/// Registre des traversées en mémoire ; [enPanne] simule une base indisponible.
class FauxTraverseesRepository implements TraverseesRepository {
  final traversees = <Traversee>[];
  bool enPanne = false;

  @override
  Future<Traversee> enregistrer(Traversee traversee) async {
    final enregistree = traversee.copierAvecId(traversees.length + 1);
    traversees.add(enregistree);
    return enregistree;
  }

  @override
  Future<List<Traversee>> toutes() async {
    if (enPanne) throw Exception('base indisponible');
    return traversees.reversed.toList();
  }

  @override
  Future<List<Traversee>> duPasseur(int passeurId) async => [
    for (final t in await toutes())
      if (t.passeur.id == passeurId) t,
  ];
}
