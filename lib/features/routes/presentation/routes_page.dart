// Écran des routes (story 2) : le greffier ouvre une route, tout le monde consulte la liste.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/entities/nature_de_peril.dart';
import '../../../core/domain/entities/route_de_traversee.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../../core/presentation/theme/parchemin.dart';
import 'routes_cubit.dart';
import 'routes_state.dart';

class RoutesPage extends StatelessWidget {
  const RoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Routes du comptoir'),
        actions: const [
          Padding(padding: .symmetric(horizontal: 8), child: SelecteurDeRole()),
        ],
      ),
      body: BlocConsumer<RoutesCubit, RoutesState>(
        listenWhen: (avant, apres) =>
            apres is RoutesPret && apres.alerte != null,
        listener: (context, state) {
          if (state case RoutesPret(alerte: final message?)) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) => switch (state) {
          RoutesChargement() => const Center(
            child: CircularProgressIndicator(),
          ),
          RoutesErreur(:final message) => Parchemin(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(message),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: context.read<RoutesCubit>().charger,
                  child: const Text('Réessayer'),
                ),
              ],
            ),
          ),
          RoutesPret(:final routes) => Parchemin(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const _FormulaireDOuverture(),
                const SizedBox(height: 24),
                Text(
                  'Liste des routes',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Expanded(
                  child: routes.isEmpty
                      ? const Text('Aucune route ouverte.')
                      : ListView(
                          children: [
                            for (final r in routes)
                              ListTile(
                                title: Text(r.titre),
                                subtitle: Text(_details(r)),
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

  String _details(RouteDeTraversee r) =>
      '${libelleNature(r.nature)} · péril ${r.peril} · usure ${r.usure} · '
      'renom promis ${r.renomPromis} · ${libelleStatut(r.statut)}';
}

class _FormulaireDOuverture extends StatefulWidget {
  const _FormulaireDOuverture();

  @override
  State<_FormulaireDOuverture> createState() => _FormulaireDOuvertureState();
}

class _FormulaireDOuvertureState extends State<_FormulaireDOuverture> {
  final _titre = TextEditingController();
  final _peril = TextEditingController();
  final _usure = TextEditingController();
  final _renomPromis = TextEditingController();
  NatureDePeril _nature = NatureDePeril.bete;

  List<TextEditingController> get _champs => [
    _titre,
    _peril,
    _usure,
    _renomPromis,
  ];

  @override
  void dispose() {
    for (final champ in _champs) {
      champ.dispose();
    }
    super.dispose();
  }

  Future<void> _ouvrir() async {
    final ouverte = await context.read<RoutesCubit>().ouvrir(
      titre: _titre.text,
      nature: _nature,
      peril: int.tryParse(_peril.text.trim()),
      usure: int.tryParse(_usure.text.trim()),
      renomPromis: int.tryParse(_renomPromis.text.trim()),
    );
    if (!mounted || !ouverte) return;
    for (final champ in _champs) {
      champ.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: .center,
      children: [
        _champ(_titre, 'Titre de la route', largeur: 240),
        DropdownMenu<NatureDePeril>(
          label: const Text('Nature du péril'),
          initialSelection: _nature,
          onSelected: (nature) => setState(() => _nature = nature ?? _nature),
          dropdownMenuEntries: [
            for (final n in NatureDePeril.values)
              DropdownMenuEntry(value: n, label: libelleNature(n)),
          ],
        ),
        _champ(_peril, 'Péril', nombre: true),
        _champ(_usure, 'Usure', nombre: true),
        _champ(_renomPromis, 'Renom promis', nombre: true),
        FilledButton(onPressed: _ouvrir, child: const Text('Ouvrir la route')),
      ],
    );
  }

  Widget _champ(
    TextEditingController controleur,
    String libelle, {
    double largeur = 120,
    bool nombre = false,
  }) => SizedBox(
    width: largeur,
    child: TextField(
      controller: controleur,
      keyboardType: nombre ? TextInputType.number : null,
      decoration: InputDecoration(labelText: libelle),
      onSubmitted: (_) => _ouvrir(),
    ),
  );
}
