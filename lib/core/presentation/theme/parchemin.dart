// Feuille de parchemin aux bords usés : le fond de toutes les fiches et de tous les formulaires.
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'theme_du_comptoir.dart';

class Parchemin extends StatelessWidget {
  const Parchemin({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .all(12),
    child: CustomPaint(
      painter: const _PeintreDeParchemin(),
      // Material transparent : les listes et les boutons y dessinent leurs effets.
      child: Material(
        type: .transparency,
        child: Padding(
          padding: const .symmetric(horizontal: 24, vertical: 20),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    ),
  );
}

class _PeintreDeParchemin extends CustomPainter {
  const _PeintreDeParchemin();

  @override
  void paint(Canvas canvas, Size size) {
    final feuille = _contour(size);
    final cadre = Offset.zero & size;
    canvas
      ..drawShadow(feuille, Colors.black, 8, false)
      ..drawPath(
        feuille,
        Paint()
          ..shader = const RadialGradient(
            radius: 1.1,
            colors: [
              CouleursDuComptoir.parchemin,
              CouleursDuComptoir.parchemin,
              CouleursDuComptoir.parcheminUse,
            ],
            stops: [0, .65, 1],
          ).createShader(cadre),
      )
      ..drawPath(
        feuille,
        Paint()
          ..style = .stroke
          ..strokeWidth = 2
          ..color = const Color(0xFFA57F4B),
      );
  }

  /// Un rectangle dont les bords ondulent, toujours de la même façon (aucun hasard).
  Path _contour(Size size) {
    const pas = 14.0;
    double creux(double x) => 2.2 * sin(x * .19) + 1.6 * sin(x * .47 + 1);
    final points = <Offset>[
      for (var x = 0.0; x < size.width; x += pas) Offset(x, creux(x)),
      for (var y = 0.0; y < size.height; y += pas)
        Offset(size.width + creux(y + 50), y),
      for (var x = size.width; x > 0; x -= pas)
        Offset(x, size.height + creux(x + 90)),
      for (var y = size.height; y > 0; y -= pas) Offset(creux(y + 130), y),
    ];
    return Path()..addPolygon(points, true);
  }

  @override
  bool shouldRepaint(_PeintreDeParchemin ancien) => false;
}
