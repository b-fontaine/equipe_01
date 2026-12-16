// Issue d'une traversée : partagée par la règle, la base et les libellés affichés.

/// Issue d'une traversée ; [code] est le code du domaine, enregistré tel quel.
enum Issue {
  tenue('tenue'),
  rompue('rompue'),
  tenuePleineLune('tenue_pleine_lune'),
  rompueLuneNoire('rompue_lune_noire');

  const Issue(this.code);

  final String code;
}
