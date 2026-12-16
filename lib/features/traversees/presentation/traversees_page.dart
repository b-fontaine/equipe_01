// Écran des traversées (stories 3 et 4) : le greffier juge, tout le monde consulte le registre.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/entities/passeur.dart';
import '../../../core/domain/entities/route_de_traversee.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../passeurs/presentation/passeurs_cubit.dart';
import '../../passeurs/presentation/passeurs_state.dart';
import '../../routes/presentation/routes_cubit.dart';
import '../../routes/presentation/routes_state.dart';
import '../domain/entities/traversee.dart';
import 'traversees_cubit.dart';
import 'traversees_state.dart';

class TraverseesPage extends StatelessWidget {
  const TraverseesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registre des traversées'),
        actions: const [
          Padding(padding: .symmetric(horizontal: 8), child: SelecteurDeRole()),
        ],
      ),
      body: BlocConsumer<TraverseesCubit, TraverseesState>(
        listenWhen: (avant, apres) =>
            apres is TraverseesPret && apres.alerte != null,
        listener: (context, state) {
          if (state case TraverseesPret(alerte: final message?)) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) => switch (state) {
          TraverseesChargement() => const Center(
            child: CircularProgressIndicator(),
          ),
          TraverseesErreur(:final message) => Center(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(message),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: context.read<TraverseesCubit>().charger,
                  child: const Text('Réessayer'),
                ),
              ],
            ),
          ),
          TraverseesPret(:final traversees, :final derniere) => Padding(
            padding: const .all(16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const _FormulaireDeJugement(),
                const SizedBox(height: 16),
                if (derniere != null)
                  Text(
                    _verdict(derniere),
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                const SizedBox(height: 16),
                Text(
                  'Traversées jugées',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Expanded(
                  child: traversees.isEmpty
                      ? const Text('Aucune traversée jugée.')
                      : ListView(
                          children: [
                            for (final t in traversees)
                              ListTile(
                                title: Text(
                                  '${t.passeur.nom} · ${t.route.titre}',
                                ),
                                subtitle: Text(resumeDeTraversee(t)),
                              ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        },
      ),
    );
  }

  String _verdict(Traversee t) =>
      '${libelleIssue(t.issue)} · total ${t.total} '
      'contre un péril de ${t.route.peril}';
}

/// Le détail d'une traversée sur une ligne ; sert aussi à la fiche d'un passeur.
String resumeDeTraversee(Traversee t) =>
    'Éclat ${t.eclat} · total ${t.total} · péril ${t.route.peril} · '
    '${libelleIssue(t.issue)}';

class _FormulaireDeJugement extends StatefulWidget {
  const _FormulaireDeJugement();

  @override
  State<_FormulaireDeJugement> createState() => _FormulaireDeJugementState();
}

class _FormulaireDeJugementState extends State<_FormulaireDeJugement> {
  final _eclat = TextEditingController();
  int? _passeurId;
  int? _routeId;

  @override
  void dispose() {
    _eclat.dispose();
    super.dispose();
  }

  void _juger(Passeur passeur, RouteDeTraversee route) =>
      context.read<TraverseesCubit>().juger(
        passeur: passeur,
        route: route,
        eclat: int.tryParse(_eclat.text.trim()),
      );

  @override
  Widget build(BuildContext context) {
    // Les choix viennent des deux autres écrans : un passeur inscrit ou une route
    // ouverte à l'instant apparaît aussitôt ici.
    final passeurs = switch (context.watch<PasseursCubit>().state) {
      PasseursPret(:final passeurs) => passeurs,
      _ => const <Passeur>[],
    };
    final routes = switch (context.watch<RoutesCubit>().state) {
      RoutesPret(:final routes) => [
        for (final r in routes)
          if (r.statut == StatutDeRoute.ouverte) r,
      ],
      _ => const <RouteDeTraversee>[],
    };
    final passeur = passeurs.where((p) => p.id == _passeurId).firstOrNull;
    final route = routes.where((r) => r.id == _routeId).firstOrNull;
    final juger = passeur == null || route == null
        ? null
        : () => _juger(passeur, route);

    return Column(
      crossAxisAlignment: .start,
      children: [
        if (passeurs.isEmpty || routes.isEmpty)
          const Padding(
            padding: .only(bottom: 12),
            child: Text(
              'Pour juger, il faut au moins un passeur inscrit et une route ouverte.',
            ),
          ),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: .center,
          children: [
            DropdownMenu<int>(
              width: 240,
              label: const Text('Qui traverse ?'),
              onSelected: (id) => setState(() => _passeurId = id),
              dropdownMenuEntries: [
                for (final p in passeurs)
                  DropdownMenuEntry(value: p.id!, label: p.nom),
              ],
            ),
            DropdownMenu<int>(
              width: 240,
              label: const Text('Quelle route ?'),
              onSelected: (id) => setState(() => _routeId = id),
              dropdownMenuEntries: [
                for (final r in routes)
                  DropdownMenuEntry(value: r.id!, label: r.titre),
              ],
            ),
            SizedBox(
              width: 140,
              child: TextField(
                controller: _eclat,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Éclat (1 à 20)'),
                onSubmitted: (_) => juger?.call(),
              ),
            ),
            FilledButton(
              onPressed: juger,
              child: const Text('Juger la traversée'),
            ),
          ],
        ),
      ],
    );
  }
}
