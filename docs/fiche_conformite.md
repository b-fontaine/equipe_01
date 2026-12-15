# Fiche de conformité : le registre d'un comptoir de Passeurs
Équipe n° 01 (identifiants GitHub : @Strahmonstre, @maxdems-hub, @Cheick-BAMBA) · Thème : A · Version : 0.2 (rubriques 1 à 12 remplies, à relire par l'équipe ; rubrique 13 réservée au RSSI) · Date : 15/12/2026
(Dépôt public : aucun nom civil, aucune adresse de courriel dans cette fiche.)

1. Finalité (une phrase) :
   Tenir la fiche et l'historique des passeurs (personnages fictifs) pendant une saison et juger chaque traversée avec la même règle, sans jamais évaluer, classer ni profiler les utilisateurs de l'outil.
2. Données traitées (liste ; réelles ou fictives ; sensibles oui/non) :
   - Déjà dans l'outil : fiche de passeur (nom de personnage, voie, rang, renom, souffle) ; `proprietaire`, le pseudonyme de l'utilisateur à qui appartient la fiche ; rôle de l'utilisateur courant simulé (`greffier` ou `passeur`), sans compte ni mot de passe ; jets de dé de l'exemple fourni (valeur, résultat, date).
   - En relecture (story 2) : routes (titre, nature du péril, péril, usure, renom promis, statut). Aucune donnée personnelle.
   - Prévues : saisons et traversées jugées (éclat, total, issue, souffle perdu, renom gagné).
   - Donnée personnelle : le champ `proprietaire`. Le passeur est un personnage inventé, mais en usage réel la fiche appartiendrait au compte d'une personne : même sous pseudonyme, cette donnée reste personnelle, et l'historique rattaché à la fiche aussi.
   - Toutes fictives dans la formation (exemple : `pseudo-demo-1`). Sensibles : non. Vigilance : le nom du passeur et le propriétaire sont des champs libres, il ne faut y saisir aucun vrai nom ni aucune adresse.
3. Personnes concernées (qui ? combien ?) :
   - Dans la formation : aucune personne réelle, l'utilisateur courant est simulé.
   - En usage réel : les utilisateurs de l'outil, c'est-à-dire les personnes ayant un compte `greffier` ou `passeur`. Nombre à estimer par l'équipe (repère : 60 fiches de passeur prévues dans le jeu de démonstration, et une personne peut en posséder plusieurs).
4. Base légale ou justification (art. 6 RGPD) / justification « données fictives » :
   - Dans la formation : données fictives. Les passeurs, les pseudonymes et le monde sont inventés ; aucun fichier réel n'est importé ; chaque PR contient une case « Aucun secret, aucune donnée réelle ou personnelle » à vérifier. Le jeu de démonstration à graine fixe reste à écrire.
   - En usage réel : base légale à déterminer avec le DPO avant toute mise en service, avec une nouvelle fiche et une nouvelle validation du RSSI.
5. Durée de conservation et date de suppression :
   - En usage réel (proposition) : la durée de la saison. Les pseudonymes sont supprimés ou anonymisés au plus tard 30 jours après la dernière traversée jugée ; le registre anonymisé est exporté en CSV, le dépôt est archivé en lecture seule et le service est arrêté.
   - Dans la formation : les données restent dans le navigateur de chaque poste et s'effacent en vidant les données du site. Date d'archivage du dépôt : à fixer avec l'enseignant.
   - État au 15/12/2026 : la suppression d'un utilisateur et de ses données, ainsi que l'export CSV, ne sont pas encore codés (prévus pendant le sprint).
6. Hébergement et sous-traitants (ex. : build web publié sur GitHub Pages, public, données fictives uniquement ; stockage local drift/SQLite non chiffré dans l'application ; dont le fournisseur de modèle d'IA ; pays) :
   - Code et documents : dépôt public sur GitHub (États-Unis). Site web : publication sur GitHub Pages prévue, pas encore faite ; il sera public et ne contiendra que des données fictives.
   - Données saisies dans l'outil : base drift/SQLite locale, dans le navigateur de chaque poste, non chiffrée. Elles ne sont envoyées à aucun serveur de l'équipe et ne sont pas partagées entre les postes.
   - Fournisseur du modèle d'IA, utilisé seulement pour écrire le code : Anthropic (Claude Code, États-Unis). L'outil lui-même n'appelle aucun modèle d'IA. Outils des autres membres : à confirmer par chacun.
   - En usage réel : contrats de sous-traitance (art. 28 du RGPD) et transferts hors de l'Union européenne à examiner avec le DPO.
7. Ce qui part dans les prompts (rien de personnel : confirmer) :
   - Le code du dépôt, les consignes du projet, les messages d'erreur et des exemples fictifs (`Brume-Fauve`, `pseudo-demo-1`).
   - Règle de l'équipe : aucune donnée réelle sur une personne, aucun mot de passe, aucune clé d'accès. Chaque membre confirme pour ses propres prompts : à confirmer avant le passage devant le RSSI.
8. Décision automatisée (art. 22) ? Humain dans la boucle (qui ?) :
   - Non, pas au sens de l'art. 22 : le jugement porte sur un personnage de jeu et n'a aucun effet juridique ni effet important sur une personne réelle.
   - Humain dans la boucle : le greffier saisit l'éclat de la lune et lance le jugement. Le calcul est une règle écrite et testée, qui donne toujours le même résultat avec les mêmes valeurs. La correction d'un jugement par le greffier est prévue, pas encore codée.
   - Limite : si le rang ou le renom servait à évaluer une vraie personne, cette réponse ne serait plus valable.
9. Rôle AI Act : fournisseur ou déployeur ? (justification) :
   Ni l'un ni l'autre pour le registre, qui ne contient pas de système d'IA. L'équipe utilise un assistant d'IA pour écrire le code, mais il n'est pas intégré à l'outil. Réponse provisoire, à valider en séance.
   Classement AI Act, une case : [x] hors champ  [ ] minimal  [ ] obligations de transparence (art. 50)  [ ] haut risque  [ ] interdit
   Justification (commencer par : est-ce un système d'IA au sens de l'art. 3, point 1 ?) :
   Non. Le jugement applique des règles fixes écrites par des humains (une addition, une comparaison, deux cas particuliers). Il n'apprend pas et ne déduit rien à partir de données. Si l'équipe ajoute un jour un texte généré par une IA dans l'outil, ce classement est à refaire, en commençant par l'art. 50.
10. Droits : comment une personne accède, corrige, efface ses données :
   - Accès : le registre des passeurs est lisible par tous les rôles. La fiche détaillée avec l'historique est prévue (story 7).
   - Correction : pas encore codée. Prévu : le greffier corrige toutes les fiches, un passeur seulement la sienne.
   - Effacement (art. 17) : pas encore codé. Prévu : supprimer un utilisateur supprime ou anonymise ses données. En attendant, vider les données du site dans le navigateur efface toute la base du poste.
   - Information (art. 13) : la mention visible dans l'outil n'est pas encore codée.
   - Contact : dans la formation, les membres de l'équipe, par leur identifiant GitHub. En usage réel : adresse de contact et DPO à désigner.
11. Mesures (minimisation, pseudonymes, accès par rôle, journaux sans données personnelles, tests d'autorisation ; contrôles de l'import CSV via file_picker : taille max, rejet motivé, pas de donnée réelle) :
   - En place : pseudonymes uniquement, ni adresse ni date de naissance demandées ; inscription d'un passeur réservée au greffier par la garde `RequireRole`, avec un test de refus ; valeurs interdites refusées par la base ; relecture de chaque PR par un autre membre ; vérifications automatiques de la CI ; règles de l'agent interdisant données réelles et secrets.
   - En relecture (story 2) : ouverture d'une route réservée au greffier, avec un test de refus.
   - À faire : mention d'information, suppression d'un utilisateur, règle « un passeur ne modifie que sa fiche » avec son test, journal technique avec des identifiants numériques seulement.
   - À faire, import CSV : un seul fichier, 200 Ko au maximum, chaque ligne rejetée avec son motif, aucune donnée réelle.
12. Risques résiduels et limites d'usage (« n'utilisez pas cet outil pour... ») :
   - Le rôle se choisit à l'écran, sans mot de passe : toute personne devant le poste peut se dire greffier. La garde évite les erreurs, elle ne protège pas contre une personne malveillante.
   - La base locale n'est pas chiffrée : toute personne qui a accès au navigateur du poste peut la lire.
   - Les champs libres peuvent recevoir un vrai nom par erreur. Le dépôt est public et garde tout son historique : une donnée publiée par erreur est difficile à retirer.
   - Les données peuvent être perdues si le navigateur est vidé : il n'y a ni sauvegarde ni export pour l'instant.
   - N'utilisez pas cet outil pour enregistrer des personnes réelles, pour évaluer, classer ou récompenser des élèves, des joueurs ou des salariés, ni pour conserver des données confidentielles.
13. Validation RSSI (rôle : enseignant simulant le RSSI, ou RSSI de l'établissement ; pas de nom) : date, décision (go / go sous conditions / no-go), conditions :
   En attente du passage devant le RSSI. Cette rubrique n'est pas remplie par l'équipe.
