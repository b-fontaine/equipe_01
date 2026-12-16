# language: fr
Fonctionnalité: Juger une traversée et l'enregistrer
  Scénario: le greffier juge une traversée, elle entre au registre
    Soit l'écran des traversées est ouvert pour le veneur {'Brume-Fauve'} et la route de bête {'Gué des Saules'} de péril {17}
    Et mon rôle est {'Greffier'}
    Quand je juge la traversée avec un éclat de {11}
    Alors je vois le texte {'Passage tenu · total 17 contre un péril de 17'}
    Et je vois le texte {'Brume-Fauve · Gué des Saules'}

  Scénario: une lune noire rompt toujours le passage
    Soit l'écran des traversées est ouvert pour le veneur {'Brume-Fauve'} et la route de bête {'Gué des Saules'} de péril {5}
    Et mon rôle est {'Greffier'}
    Quand je juge la traversée avec un éclat de {1}
    Alors je vois le texte {'Lune noire, passage rompu · total 7 contre un péril de 5'}

  Scénario: le passeur ne peut pas juger une traversée
    Soit l'écran des traversées est ouvert pour le veneur {'Brume-Fauve'} et la route de bête {'Gué des Saules'} de péril {17}
    Et mon rôle est {'Passeur'}
    Quand je juge la traversée avec un éclat de {11}
    Alors je vois le texte {'Accès refusé : action réservée au rôle Greffier.'}
    Et je vois le texte {'Aucune traversée jugée.'}
