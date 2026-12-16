// Écran des traversées (stories 3 et 4) : le greffier juge, tout le monde consulte le registre.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/entities/passeur.dart';
import '../../../core/domain/entities/route_de_traversee.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../../core/presentation/theme/parchemin.dart';
import '../../../core/presentation/theme/theme_du_comptoir.dart';
import '../../passeurs/presentation/passeurs_cubit.dart';
import '../../passeurs/presentation/passeurs_state.dart';
import '../../routes/presentation/routes_cubit.dart';
import '../../routes/presentation/routes_state.dart';
import '../domain/entities/traversee.dart';
import 'de_a_vingt_faces.dart';
import 'decor_de_route.dart';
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
          TraverseesErreur(:final message) => Parchemin(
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
          final TraverseesPret pret => _TableDeJeu(pret),
        },
      ),
    );
  }
}

/// Le détail d'une traversée sur une ligne ; sert aussi à la fiche d'un passeur.
String resumeDeTraversee(Traversee t) =>
    'Éclat ${t.eclat} · total ${t.total} · péril ${t.route.peril} · '
    '${libelleIssue(t.issue)}';

/// Le dé et son décor à gauche, le parchemin à droite ; l'un sous l'autre sur un petit écran.
class _TableDeJeu extends StatefulWidget {
  const _TableDeJeu(this.etat);

  final TraverseesPret etat;

  @override
  State<_TableDeJeu> createState() => _TableDeJeuState();
}

class _TableDeJeuState extends State<_TableDeJeu> {
  final _eclat = TextEditingController();
  int? _passeurId;
  int? _routeId;
  int _lancers = 0;

  @override
  void dispose() {
    _eclat.dispose();
    super.dispose();
  }

  void _lancerLeDe() => setState(() {
    _eclat.text = '${context.read<TraverseesCubit>().lancerLeDe()}';
    _lancers++;
  });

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

    final scene = Padding(
      padding: const .all(12),
      child: DecorDeRoute(
        nature: route?.nature,
        child: _PlateauDuDe(
          eclat: _eclat,
          lancers: _lancers,
          legende: libelleDecor(route?.nature),
          lancer: _lancerLeDe,
        ),
      ),
    );
    final formulaire = _formulaire(
      passeurs,
      routes,
      passeur == null || route == null ? null : () => _juger(passeur, route),
    );

    return LayoutBuilder(
      builder: (context, contraintes) => contraintes.maxWidth >= 700
          ? Row(
              crossAxisAlignment: .stretch,
              children: [
                SizedBox(width: 250, child: scene),
                Expanded(
                  child: Parchemin(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        ...formulaire,
                        Expanded(child: ListView(children: _registre())),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 320, child: scene),
                  Parchemin(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [...formulaire, ..._registre()],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  List<Widget> _formulaire(
    List<Passeur> passeurs,
    List<RouteDeTraversee> routes,
    VoidCallback? juger,
  ) {
    final textes = Theme.of(context).textTheme;
    return [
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
            width: 220,
            label: const Text('Qui traverse ?'),
            onSelected: (id) => setState(() => _passeurId = id),
            dropdownMenuEntries: [
              for (final p in passeurs)
                DropdownMenuEntry(value: p.id!, label: p.nom),
            ],
          ),
          DropdownMenu<int>(
            width: 220,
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
      const SizedBox(height: 16),
      if (widget.etat.derniere case final t?)
        Padding(
          padding: const .only(bottom: 16),
          child: Text(
            '${libelleIssue(t.issue)} · total ${t.total} '
            'contre un péril de ${t.route.peril}',
            style: textes.headlineSmall,
          ),
        ),
      Text('Traversées jugées', style: textes.titleMedium),
    ];
  }

  List<Widget> _registre() => [
    if (widget.etat.traversees.isEmpty) const Text('Aucune traversée jugée.'),
    for (final t in widget.etat.traversees)
      ListTile(
        contentPadding: .zero,
        title: Text('${t.passeur.nom} · ${t.route.titre}'),
        subtitle: Text(resumeDeTraversee(t)),
      ),
  ];
}

/// Le dé posé sur le décor, le nom du lieu et le bouton pour lancer.
class _PlateauDuDe extends StatelessWidget {
  const _PlateauDuDe({
    required this.eclat,
    required this.lancers,
    required this.legende,
    required this.lancer,
  });

  final TextEditingController eclat;
  final int lancers;
  final String legende;
  final VoidCallback lancer;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .all(12),
    child: Column(
      mainAxisAlignment: .spaceBetween,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: CouleursDuComptoir.bois,
            borderRadius: .circular(6),
          ),
          child: Padding(
            padding: const .symmetric(horizontal: 12, vertical: 6),
            child: Text(
              legende,
              style: const TextStyle(color: CouleursDuComptoir.or),
            ),
          ),
        ),
        // Le dé montre l'éclat du formulaire, qu'il soit lancé ou saisi à la main.
        ValueListenableBuilder(
          valueListenable: eclat,
          builder: (context, saisie, _) {
            final valeur = int.tryParse(saisie.text.trim());
            return DeAVingtFaces(
              valeur: valeur != null && valeur >= 1 && valeur <= 20
                  ? valeur
                  : null,
              lancers: lancers,
            );
          },
        ),
        FilledButton(
          onPressed: lancer,
          child: const Text('Lancer le dé de lune'),
        ),
      ],
    ),
  );
}
