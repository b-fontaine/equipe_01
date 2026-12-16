// Décor peint derrière le dé : un paysage différent pour chaque nature de péril.
// Tout est dessiné par le code, sans image ni hasard.
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/domain/entities/nature_de_peril.dart';

class DecorDeRoute extends StatelessWidget {
  const DecorDeRoute({super.key, required this.nature, required this.child});

  /// Nature de la route choisie ; nulle tant qu'aucune route n'est choisie.
  final NatureDePeril? nature;
  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: .circular(12),
    child: Stack(
      fit: .expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: CustomPaint(
            key: ValueKey(nature),
            size: .infinite,
            painter: _PeintreDeDecor(nature),
          ),
        ),
        child,
      ],
    ),
  );
}

class _PeintreDeDecor extends CustomPainter {
  const _PeintreDeDecor(this.nature);

  final NatureDePeril? nature;

  @override
  void paint(Canvas canvas, Size size) {
    final (haut, bas) = switch (nature) {
      null => (const Color(0xFF1B2333), const Color(0xFF5C6678)),
      NatureDePeril.bete => (const Color(0xFF0B1A14), const Color(0xFF2F5238)),
      NatureDePeril.terrain => (
        const Color(0xFF33202A),
        const Color(0xFFC77B4A),
      ),
      NatureDePeril.mirage => (
        const Color(0xFF20164A),
        const Color(0xFF8A6FC0),
      ),
      NatureDePeril.faction => (
        const Color(0xFF10213D),
        const Color(0xFF6C7FA3),
      ),
    };
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: .topCenter,
          end: .bottomCenter,
          colors: [haut, bas],
        ).createShader(Offset.zero & size),
    );
    _lune(canvas, Offset(size.width * .74, size.height * .14), size);
    switch (nature) {
      case null:
        break;
      case NatureDePeril.bete:
        _foret(canvas, size);
      case NatureDePeril.terrain:
        _montagnes(canvas, size);
      case NatureDePeril.mirage:
        _mirages(canvas, size);
      case NatureDePeril.faction:
        _pont(canvas, size);
    }
    _brume(canvas, size);
  }

  void _lune(Canvas canvas, Offset centre, Size size, {double opacite = 1}) {
    final rayon = size.shortestSide * .1;
    canvas
      ..drawCircle(
        centre,
        rayon * 1.7,
        Paint()
          ..color = const Color(0xFFF3E9CF).withValues(alpha: .25 * opacite)
          ..maskFilter = const MaskFilter.blur(.normal, 16),
      )
      ..drawCircle(
        centre,
        rayon,
        Paint()
          ..color = const Color(0xFFF3E9CF).withValues(alpha: .9 * opacite),
      );
  }

  void _foret(Canvas canvas, Size size) {
    for (final (fond, teinte) in [
      (.62, const Color(0xFF1C3A28)),
      (.8, const Color(0xFF0A1711)),
    ]) {
      final nombre = fond < .7 ? 9 : 6;
      for (var i = 0; i <= nombre; i++) {
        final x = size.width * i / nombre;
        final h = size.height * (.3 + .08 * sin(i * 2.3 + fond * 9));
        final l = size.width * (fond < .7 ? .09 : .14);
        final pied = size.height * (fond + .2);
        for (var e = 0; e < 3; e++) {
          final sommet = pied - h + e * h * .22;
          canvas.drawPath(
            Path()..addPolygon([
              Offset(x, sommet),
              Offset(x - l * (.6 + e * .25), sommet + h * .42),
              Offset(x + l * (.6 + e * .25), sommet + h * .42),
            ], true),
            Paint()..color = teinte,
          );
        }
      }
    }
    // Des paires d'yeux jaunes entre les troncs.
    for (final (x, y, t) in [(.2, .76, 1.0), (.63, .72, .7), (.84, .82, 1.2)]) {
      for (final cote in [-1, 1]) {
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width * x + cote * 6 * t, size.height * y),
            width: 7 * t,
            height: 4 * t,
          ),
          Paint()..color = const Color(0xFFFFD84A),
        );
      }
    }
  }

  void _montagnes(Canvas canvas, Size size) {
    for (final (base, hauteur, teinte, decalage) in [
      (.75, .38, const Color(0xFF7A4A45), 0.0),
      (.9, .34, const Color(0xFF4A2C30), 1.4),
      (1.05, .3, const Color(0xFF22151B), 2.9),
    ]) {
      final points = [
        Offset(0, size.height),
        for (var i = 0; i <= 8; i++)
          Offset(
            size.width * i / 8,
            size.height *
                (base -
                    hauteur * (i.isEven ? .35 : .85) -
                    .06 * sin(i * 1.7 + decalage)),
          ),
        Offset(size.width, size.height),
      ];
      canvas.drawPath(
        Path()..addPolygon(points, true),
        Paint()..color = teinte,
      );
    }
  }

  void _mirages(Canvas canvas, Size size) {
    // De fausses lunes et une cité renversée qui tremble dans la brume.
    _lune(
      canvas,
      Offset(size.width * .25, size.height * .22),
      size,
      opacite: .5,
    );
    _lune(
      canvas,
      Offset(size.width * .5, size.height * .08),
      size,
      opacite: .3,
    );
    for (var i = 0; i < 7; i++) {
      final x = size.width * (.08 + i * .14);
      final h = size.height * (.12 + .07 * sin(i * 2.1).abs());
      final l = size.width * .07;
      for (final (sens, force) in [(-1, .55), (1, .25)]) {
        canvas.drawPath(
          Path()..addPolygon([
            Offset(x - l / 2, size.height * .72),
            Offset(x - l / 2, size.height * .72 + sens * h),
            Offset(x, size.height * .72 + sens * h * 1.4),
            Offset(x + l / 2, size.height * .72 + sens * h),
            Offset(x + l / 2, size.height * .72),
          ], true),
          Paint()..color = const Color(0xFFE6DAFF).withValues(alpha: force),
        );
      }
    }
  }

  void _pont(Canvas canvas, Size size) {
    const pierre = Color(0xFF1A2233);
    final tablier = size.height * .74;
    canvas.drawRect(
      Rect.fromLTWH(0, tablier, size.width, size.height * .06),
      Paint()..color = pierre,
    );
    for (final x in [.02, .37, .72]) {
      final arche = Rect.fromLTWH(
        size.width * x,
        tablier + size.height * .06,
        size.width * .26,
        size.height * .3,
      );
      canvas.drawPath(
        Path.combine(
          .difference,
          Path()..addRect(
            Rect.fromLTWH(
              arche.left - size.width * .05,
              arche.top - 1,
              size.width * .36,
              size.height * .3,
            ),
          ),
          Path()..addOval(arche),
        ),
        Paint()..color = pierre,
      );
    }
    for (final (x, banniere) in [
      (.08, const Color(0xFFB3261E)),
      (.78, const Color(0xFFD9A72B)),
    ]) {
      final g = size.width * x;
      final l = size.width * .15;
      final sommet = size.height * .44;
      canvas.drawRect(
        Rect.fromLTRB(g, sommet, g + l, tablier),
        Paint()..color = pierre,
      );
      for (var c = 0; c < 3; c++) {
        canvas.drawRect(
          Rect.fromLTWH(g + c * l * .38, sommet - 8, l * .24, 9),
          Paint()..color = pierre,
        );
      }
      canvas.drawPath(
        Path()..addPolygon([
          Offset(g + l * .25, sommet + 12),
          Offset(g + l * .75, sommet + 12),
          Offset(g + l * .75, sommet + size.height * .15),
          Offset(g + l * .5, sommet + size.height * .12),
          Offset(g + l * .25, sommet + size.height * .15),
        ], true),
        Paint()..color = banniere,
      );
    }
  }

  void _brume(Canvas canvas, Size size) {
    for (final (y, force) in [(.7, .12), (.84, .2), (.97, .3)]) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * (.35 + force), size.height * y),
          width: size.width * 1.5,
          height: size.height * .12,
        ),
        Paint()
          ..color = Colors.white.withValues(alpha: force)
          ..maskFilter = const MaskFilter.blur(.normal, 18),
      );
    }
  }

  @override
  bool shouldRepaint(_PeintreDeDecor ancien) => ancien.nature != nature;
}
