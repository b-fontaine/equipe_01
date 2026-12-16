// Page d'accueil : une barre de navigation entre l'exemple des jets, le registre des passeurs,
// les routes et les traversées.
import 'package:material_ui/material_ui.dart';

import '../../features/jets/presentation/jets_page.dart';
import '../../features/passeurs/presentation/passeurs_page.dart';
import '../../features/routes/presentation/routes_page.dart';
import '../../features/traversees/presentation/traversees_page.dart';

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
        children: const [
          JetsPage(),
          PasseursPage(),
          RoutesPage(),
          TraverseesPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _onglet,
        onDestinationSelected: (i) => setState(() => _onglet = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.casino), label: 'Jets de dé'),
          NavigationDestination(icon: Icon(Icons.groups), label: 'Passeurs'),
          NavigationDestination(icon: Icon(Icons.route), label: 'Routes'),
          NavigationDestination(icon: Icon(Icons.gavel), label: 'Traversées'),
        ],
      ),
    );
  }
}
