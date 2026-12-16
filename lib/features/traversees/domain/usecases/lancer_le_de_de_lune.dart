// Cas d'usage : lancer un dé à 20 faces pour proposer un éclat. Le hasard est injecté et reste
// hors de la règle : le greffier voit la valeur, peut la changer, puis juge.
import '../../../../core/domain/services/source_de_hasard.dart';

class LancerLeDeDeLune {
  LancerLeDeDeLune(this._hasard);

  final SourceDeHasard _hasard;

  /// Renvoie une valeur de 1 à 20. Rien n'est jugé ni enregistré.
  int call() => _hasard.entre(1, 20);
}
