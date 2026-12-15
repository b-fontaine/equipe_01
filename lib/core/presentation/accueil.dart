// Page d'accueil : une barre de navigation entre l'exemple des jets et le registre des passeurs.
import 'package:material_ui/material_ui.dart';

import '../../features/jets/presentation/jets_page.dart';
import '../../features/passeurs/presentation/passeurs_page.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  int _onglet = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _onglet,
        children: const [JetsPage(), PasseursPage()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _onglet,
        onDestinationSelected: (i) => setState(() => _onglet = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.casino), label: 'Jets de dé'),
          NavigationDestination(icon: Icon(Icons.groups), label: 'Passeurs'),
        ],
      ),
    );
  }
}
