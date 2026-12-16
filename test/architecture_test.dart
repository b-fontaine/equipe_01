// Test d'architecture : garantit la pureté de la couche domain (aucun aléa,
// aucune horloge système, aucune dépendance vers Flutter, data ou presentation).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Supprime les commentaires `//` et `/* ... */` pour éviter les faux positifs.
String _sansCommentaires(String source) {
  final sansBlocs = source.replaceAll(RegExp(r'/\*[\s\S]*?\*/'), '');
  return sansBlocs.replaceAll(RegExp(r'//.*'), '');
}

/// Retourne les cibles des directives `import` et `export` du fichier.
Iterable<String> _directivesImportExport(String codeSansCommentaires) {
  final motif = RegExp(
    r'''^\s*(?:import|export)\s+['"]([^'"]+)['"]''',
    multiLine: true,
  );
  return motif.allMatches(codeSansCommentaires).map((m) => m.group(1)!);
}

/// Liste tous les fichiers `.dart` situés dans un dossier `domain` sous `lib/`.
List<File> _fichiersDomaine() {
  final dossierLib = Directory('lib');
  return dossierLib.listSync(recursive: true).whereType<File>().where((f) {
    final normalise = f.path.replaceAll('\\', '/');
    return normalise.endsWith('.dart') && normalise.contains('/domain/');
  }).toList()..sort((a, b) => a.path.compareTo(b.path));
}

void main() {
  final fichiersDomaine = _fichiersDomaine();

  test('au moins un fichier domain est analysé', () {
    expect(fichiersDomaine, isNotEmpty);
  });

  group('Pureté de la couche domain (aléa, horloge et dépendances)', () {
    for (final fichier in fichiersDomaine) {
      final chemin = fichier.path.replaceAll('\\', '/');
      final code = _sansCommentaires(fichier.readAsStringSync());
      final directives = _directivesImportExport(code).toList();

      test('$chemin ne tire jamais d’aléa (dart:math / Random)', () {
        expect(
          directives,
          isNot(contains('dart:math')),
          reason: 'Le domaine ne doit pas importer dart:math : l’aléa arrive en paramètre ou via un contrat.',
        );
        expect(
          RegExp(r'\bRandom(?:\.secure)?\s*\(').hasMatch(code),
          isFalse,
          reason: 'Le domaine ne doit jamais instancier Random : l’éclat de la lune ou le dé arrive en paramètre.',
        );
      });

      test('$chemin ne lit pas directement l’horloge (DateTime.now)', () {
        expect(
          RegExp(r'\bDateTime\.now\s*\(').hasMatch(code),
          isFalse,
          reason: 'Le domaine doit recevoir l’horloge par injection (Horloge), sans appeler DateTime.now().',
        );
      });

      test('$chemin n’importe ni Flutter ni drift', () {
        final interdits = directives.where(
          (uri) =>
              uri.startsWith('package:flutter/') ||
              uri.startsWith('package:material_ui/') ||
              uri.startsWith('package:drift/'),
        );
        expect(interdits, isEmpty);
      });

      test('$chemin ne dépend ni de data ni de presentation', () {
        final interdits = directives.where(
          (uri) => uri.contains('/data/') || uri.contains('/presentation/'),
        );
        expect(interdits, isEmpty);
      });
    }
  });
}
