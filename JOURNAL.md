# Journal de l'équipe

Ce fichier garde la mémoire du projet : où l'on en est, ce que l'on a décidé et ce que l'on a appris. Il est écrit pour quelqu'un qui aurait tout oublié : vous dans quelques semaines, ou un coéquipier absent. Le gardien du harnais le tient à jour. Aucun nom complet, aucune adresse, aucune donnée réelle : le dépôt est public.

## État courant (16/12/2026, séance 4)
- Où on en est : équipe n° 01, thème A (registre d'un comptoir de Passeurs). Stories 3 (jugement), 4 (lunes franches), 1 (inscrire un passeur) et 2 (ouvrir une route, PR 9) fusionnées dans `main`, ainsi que la fiche de conformité et les rôles à trois (PR 10). CI complète de séance 4 (`docs/seance-4/ci.yml`) et test d'architecture sur l'aléa préparés.
- Prochaine étape : finaliser les cas d'acceptation (`test/acceptance/`), passer devant le RSSI (rubrique 13 de la fiche de conformité) et auditer l'équipe 03, puis coder la story 7 (fiche et historique d'un passeur).
- Commandes clés : flutter pub get · dart run build_runner build --delete-conflicting-outputs · flutter test · flutter run -d chrome.
- Décisions : stories 1, 2, 3, 4 et 7 pour commencer.
- Fiche de conformité : rubriques 1 à 12 remplies, à relire ensemble. La rubrique 13 attend le RSSI.
- Reste à faire : story 7 ; règles du souffle, du renom et du rang ; table des traversées avec son test d'insertion orpheline ; saisons et fermeture d'une route ; mention d'information et suppression d'un utilisateur ; import CSV ; jeu de démonstration ; nom du comptoir ; date d'archivage à demander à l'enseignant.

## Qui fait quoi

Nous sommes trois (`@Strahmonstre`, `@maxdems-hub`, `@Cheick-BAMBA`). Le détail est dans `PROJET.md`.

- @Strahmonstre, gardien produit et conformité : `PROJET.md`, cas d'acceptation, fiche de conformité, contact avec le RSSI, lexique, scénario de démonstration.
- @maxdems-hub, gardien des données : modèle, migrations, import CSV, jeu de démonstration.
- @Cheick-BAMBA, gardien du harnais et de la CI : `AGENTS.md`, garde-fous de l'agent, GitHub Actions, test d'architecture sur l'aléa, ce journal, README.

Chacun relit au moins une PR d'un autre.

## Décisions et apprentissages

Une entrée par décision ou par apprentissage : date, ce qui a été décidé ou appris, pourquoi.

- 04/12/2026 : la table `passeurs` fait passer la base en version 2, avec une migration. L'exemple `jets` est gardé pour l'instant.
- 15/12/2026 : deux corrections faites avec la story 2. `Passeur`, `Voie` et les routes servent à plusieurs fonctionnalités : je les ai rangés dans `lib/core/`. Le souffle d'un passeur est maintenant obligatoire, parce que 0 voulait dire à la fois « épuisé » et « oublié ».
- 15/12/2026 : la table `routes` fait passer la base en version 3. Une migration ajoute la table et garde les passeurs déjà inscrits, un test le vérifie.
- 15/12/2026 : une route n'est pas encore reliée à une saison. Ce lien viendra avec la table des saisons, dans une nouvelle version de la base.
- 15/12/2026 : le jugement est une règle fixe, pas une IA. Nous classons donc l'outil « hors champ » de l'AI Act, à valider en séance.
- 16/12/2026 : `@Cheick-BAMBA` confirme son rôle de gardien du harnais et de la CI. Remplacement de `.github/workflows/ci.yml` par `docs/seance-4/ci.yml` (couverture, `osv-scanner`, `gitleaks`, build web et GitHub Pages) et ajout de `test/architecture_test.dart` (aucun aléa, `DateTime.now`, Flutter, `drift`, `data` ou `presentation` dans `domain/`).
