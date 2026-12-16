// Écran du registre (story 1) : le greffier inscrit un passeur, tout le monde consulte la liste.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/entities/voie.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../../core/presentation/theme/parchemin.dart';
import 'fiche_passeur_page.dart';
import 'passeurs_cubit.dart';
import 'passeurs_state.dart';

class PasseursPage extends StatelessWidget {
  const PasseursPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registre des passeurs'),
        actions: const [
          Padding(padding: .symmetric(horizontal: 8), child: SelecteurDeRole()),
        ],
      ),
      body: BlocConsumer<PasseursCubit, PasseursState>(
        listenWhen: (avant, apres) =>
            apres is PasseursPret && apres.alerte != null,
        listener: (context, state) {
          if (state case PasseursPret(alerte: final message?)) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) => switch (state) {
          PasseursChargement() => const Center(
            child: CircularProgressIndicator(),
          ),
          PasseursErreur(:final message) => Parchemin(child: Text(message)),
          PasseursPret(:final passeurs) => Parchemin(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const _FormulaireDInscription(),
                const SizedBox(height: 24),
                Text(
                  'Passeurs inscrits',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Expanded(
                  child: passeurs.isEmpty
                      ? const Text('Aucun passeur inscrit.')
                      : ListView(
                          children: [
                            for (final p in passeurs)
                              ListTile(
                                title: Text(p.nom),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () =>
                                    Navigator.of(context)
                                        .push(FichePasseurPage.route(p)),
                                subtitle: Text(
                                  '${libelleVoie(p.voie)} · rang ${p.rang} · '
                                  'souffle ${p.souffleActuel}',
                                ),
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
}

class _FormulaireDInscription extends StatefulWidget {
  const _FormulaireDInscription();

  @override
  State<_FormulaireDInscription> createState() =>
      _FormulaireDInscriptionState();
}

class _FormulaireDInscriptionState extends State<_FormulaireDInscription> {
  final _nom = TextEditingController();
  final _proprietaire = TextEditingController(text: 'pseudo-demo-1');
  Voie _voie = Voie.veneur;

  @override
  void dispose() {
    _nom.dispose();
    _proprietaire.dispose();
    super.dispose();
  }

  Future<void> _inscrire() async {
    final cubit = context.read<PasseursCubit>();
    await cubit.inscrire(
      nom: _nom.text,
      voie: _voie,
      proprietaire: _proprietaire.text,
    );
    if (!mounted) return;
    if (cubit.state case PasseursPret(:final alerte?)
        when alerte.endsWith('est inscrit au registre.')) {
      _nom.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: .center,
      children: [
        SizedBox(
          width: 240,
          child: TextField(
            controller: _nom,
            decoration: const InputDecoration(labelText: 'Nom du passeur'),
            onSubmitted: (_) => _inscrire(),
          ),
        ),
        DropdownMenu<Voie>(
          label: const Text('Voie'),
          initialSelection: _voie,
          onSelected: (voie) => setState(() => _voie = voie ?? _voie),
          dropdownMenuEntries: [
            for (final v in Voie.values)
              DropdownMenuEntry(value: v, label: libelleVoie(v)),
          ],
        ),
        SizedBox(
          width: 200,
          child: TextField(
            controller: _proprietaire,
            decoration: const InputDecoration(
              labelText: 'Propriétaire (pseudonyme)',
            ),
          ),
        ),
        FilledButton(onPressed: _inscrire, child: const Text('Inscrire')),
      ],
    );
  }
}
