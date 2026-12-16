// Gestes communs aux tests de l'écran des traversées : choisir un passeur, une route, juger.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projet_fil_rouge/core/domain/entities/nature_de_peril.dart';
import 'package:projet_fil_rouge/core/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/core/domain/entities/route_de_traversee.dart';
import 'package:projet_fil_rouge/core/domain/entities/voie.dart';

import 'ouvrir_application.dart';

/// Un veneur de rang 1, au souffle complet.
Passeur veneurDeRang1(String nom) => Passeur(
  nom: nom,
  voie: Voie.veneur,
  rang: 1,
  souffleActuel: 30,
  proprietaire: 'pseudo-demo-1',
);

/// Une route ouverte dont le danger est une bête.
RouteDeTraversee routeDeBete(String titre, {int peril = 17}) =>
    RouteDeTraversee(
      titre: titre,
      nature: NatureDePeril.bete,
      peril: peril,
      usure: 6,
      renomPromis: 100,
    );

/// Ouvre l'application avec [passeur] et [route] en base, sur l'écran des traversées.
Future<void> ouvrirEcranDesTraversees(
  WidgetTester tester, {
  required Passeur passeur,
  required RouteDeTraversee route,
}) async {
  await ouvrirApplication(tester, passeurs: [passeur], routes: [route]);
  await tester.tap(find.text('Traversées'));
  await tester.pumpAndSettle();
}

/// Choisit [choix] dans la liste déroulante nommée [liste].
Future<void> choisir(WidgetTester tester, String liste, String choix) async {
  await tester.tap(find.widgetWithText(TextField, liste));
  await tester.pumpAndSettle();
  // Le menu ouvert est dessiné en dernier, au-dessus du reste de l'écran.
  await tester.tap(find.widgetWithText(MenuItemButton, choix).last);
  await tester.pumpAndSettle();
}

/// Saisit [eclat] et juge ; le passeur et la route sont déjà choisis.
Future<void> jugerAvecEclat(WidgetTester tester, String eclat) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'Éclat (1 à 20)'),
    eclat,
  );
  await tester.tap(find.text('Juger la traversée'));
  await tester.pumpAndSettle();
}
