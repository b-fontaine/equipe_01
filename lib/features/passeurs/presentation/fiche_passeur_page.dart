// Fiche d'un passeur (story 7) : ses valeurs et l'historique de ses traversées, en lecture seule.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection.dart';
import '../../../core/domain/entities/passeur.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/theme/parchemin.dart';
import '../../traversees/presentation/traversees_page.dart';
import 'fiche_passeur_cubit.dart';
import 'fiche_passeur_state.dart';

class FichePasseurPage extends StatelessWidget {
  const FichePasseurPage({super.key, required this.passeur});

  /// Ouvre la fiche de [passeur] par-dessus l'écran courant.
  static Route<void> route(Passeur passeur) => MaterialPageRoute(
    builder: (_) => BlocProvider(
      create: (_) => sl<FichePasseurCubit>()..charger(passeur.id!),
      child: FichePasseurPage(passeur: passeur),
    ),
  );

  final Passeur passeur;

  @override
  Widget build(BuildContext context) {
    final textes = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(passeur.nom)),
      body: Parchemin(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              '${libelleVoie(passeur.voie)} · rang ${passeur.rang} · '
              'souffle ${passeur.souffleActuel} · renom ${passeur.renom}',
              style: textes.titleLarge,
            ),
            const SizedBox(height: 24),
            Text('Historique des traversées', style: textes.titleMedium),
            Expanded(
              child: BlocBuilder<FichePasseurCubit, FichePasseurState>(
                builder: (context, state) => switch (state) {
                  FichePasseurChargement() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  FichePasseurErreur(:final message) => Text(message),
                  FichePasseurPret(historique: []) => const Text(
                    'Aucune traversée pour ce passeur.',
                  ),
                  FichePasseurPret(:final historique) => ListView(
                    children: [
                      for (final t in historique)
                        ListTile(
                          title: Text(t.route.titre),
                          subtitle: Text(resumeDeTraversee(t)),
                        ),
                    ],
                  ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
