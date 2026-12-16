# Journal de l'équipe

Ce fichier garde la mémoire du projet : où l'on en est, ce que l'on a décidé et ce que l'on a appris. Il est écrit pour quelqu'un qui aurait tout oublié : vous dans quelques semaines, ou un coéquipier absent. Le gardien du harnais le tient à jour. Aucun nom complet, aucune adresse, aucune donnée réelle : le dépôt est public.

## État courant (16/12/2026, jour de la séance 4)
- Où on en est : équipe n° 01, thème A (registre d'un comptoir de Passeurs). Stories 1 et 2 fusionnées dans `main`. Stories 3 et 4 (jugement à l'écran, registre des traversées) et 7 (fiche et historique d'un passeur) codées, en relecture, avec 226 tests.
- Prochaine étape : séance 4 (cas d'acceptation, CI complète, GitHub Pages, passage devant le RSSI, audit de l'équipe 03), puis stories 5 et 6, une fois les cas d'acceptation écrits.
- Commandes clés : flutter pub get · dart run build_runner build --delete-conflicting-outputs · flutter test · flutter run -d chrome.
- Décisions : stories 1, 2, 3, 4 et 7 pour commencer.
- Fiche de conformité : rubriques 1 à 12 remplies, à relire ensemble. La rubrique 13 attend le RSSI.
- Reste à faire : règles du souffle, du renom et du rang ; liste des passeurs épuisés ou proches d'un nouveau rang (fin de la story 7) ; saisons et fermeture d'une route ; mention d'information et suppression d'un utilisateur ; import CSV ; jeu de démonstration ; nom du comptoir ; date d'archivage à demander à l'enseignant.

## Qui fait quoi

Nous sommes trois. J'ai proposé cette répartition le 15/12/2026, les deux autres membres doivent encore la confirmer. Le détail est dans `PROJET.md`.

- @Strahmonstre, gardien produit et conformité : `PROJET.md`, cas d'acceptation, fiche de conformité, contact avec le RSSI, lexique, scénario de démonstration.
- @maxdems-hub (moi), gardien des données : modèle, migrations, import CSV, jeu de démonstration.
- @Cheick-BAMBA, gardien du harnais et de la CI : `AGENTS.md`, garde-fous de l'agent, GitHub Actions, ce journal, README.

Chacun relit au moins une PR d'un autre.

## Décisions et apprentissages

Une entrée par décision ou par apprentissage : date, ce qui a été décidé ou appris, pourquoi.

- 04/12/2026 : la table `passeurs` fait passer la base en version 2, avec une migration. L'exemple `jets` est gardé pour l'instant.
- 15/12/2026 : deux corrections faites avec la story 2. `Passeur`, `Voie` et les routes servent à plusieurs fonctionnalités : je les ai rangés dans `lib/core/`. Le souffle d'un passeur est maintenant obligatoire, parce que 0 voulait dire à la fois « épuisé » et « oublié ».
- 15/12/2026 : la table `routes` fait passer la base en version 3. Une migration ajoute la table et garde les passeurs déjà inscrits, un test le vérifie.
- 15/12/2026 : une route n'est pas encore reliée à une saison. Ce lien viendra avec la table des saisons, dans une nouvelle version de la base.
- 15/12/2026 : le jugement est une règle fixe, pas une IA. Nous classons donc l'outil « hors champ » de l'AI Act, à valider en séance.
- 16/12/2026 : la table `traversees` fait passer la base en version 4. Elle garde l'éclat, le total, l'issue et le rang au moment du jugement. Le souffle perdu et le renom gagné seront ajoutés avec les stories 5 et 6 : leurs cas d'acceptation doivent être écrits avant le code.
