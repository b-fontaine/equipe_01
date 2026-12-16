# language: fr
Fonctionnalité: Consulter la fiche d'un passeur
  Scénario: la fiche montre l'historique des traversées du passeur
    Soit l'écran des traversées est ouvert pour le veneur {'Brume-Fauve'} et la route de bête {'Gué des Saules'} de péril {17}
    Et mon rôle est {'Greffier'}
    Quand je juge la traversée avec un éclat de {10}
    Et j'ouvre la fiche du passeur {'Brume-Fauve'}
    Alors je vois le texte {'Historique des traversées'}
    Et je vois le texte {'Gué des Saules'}
    Et je vois le texte {'Éclat 10 · total 16 · péril 17 · Passage rompu'}
