// Les deux rôles du thème A : le greffier tient le registre, le passeur consulte.

enum Role {
  greffier('Greffier'),
  passeur('Passeur');

  const Role(this.libelle);

  /// Nom affiché à l'écran.
  final String libelle;
}
