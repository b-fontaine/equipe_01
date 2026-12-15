# language: fr
Fonctionnalité: Ouvrir une route
  Scénario: le greffier ouvre une route, elle apparaît dans la liste
    Soit l'écran des routes est ouvert avec le rôle {'Greffier'}
    Quand j'ouvre la route {'Gué des Saules'} de péril {17} avec une usure de {6} et un renom promis de {100}
    Alors je vois le texte {'Gué des Saules'}
    Et je vois le texte {'Bête · péril 17 · usure 6 · renom promis 100 · ouverte'}

  Scénario: le passeur ne peut pas ouvrir une route
    Soit l'écran des routes est ouvert avec le rôle {'Passeur'}
    Quand j'ouvre la route {'Gué des Saules'} de péril {17} avec une usure de {6} et un renom promis de {100}
    Alors je vois le texte {'Accès refusé : action réservée au rôle Greffier.'}
    Et je vois le texte {'Aucune route ouverte.'}
