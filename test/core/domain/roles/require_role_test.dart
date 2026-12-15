// Tests de la garde RequireRole, dont le test de refus exigé pour chaque action protégée.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';

void main() {
  const reserveAuGreffier = RequireRole({Role.greffier});

  test('refuse l’accès à un passeur', () {
    final passeur = UtilisateurCourantSimule(role: Role.passeur);

    expect(reserveAuGreffier.autorise(passeur), isFalse);
    expect(
      () => reserveAuGreffier.verifier(passeur),
      throwsA(
        isA<AccesRefuse>().having((e) => e.role, 'rôle refusé', Role.passeur),
      ),
    );
  });

  test('autorise l’accès au greffier', () {
    final greffier = UtilisateurCourantSimule(role: Role.greffier);

    expect(reserveAuGreffier.autorise(greffier), isTrue);
    expect(() => reserveAuGreffier.verifier(greffier), returnsNormally);
  });
}
