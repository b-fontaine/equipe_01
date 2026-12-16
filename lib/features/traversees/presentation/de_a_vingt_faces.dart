// Dé à vingt faces dessiné en relief : il roule quand [lancers] change, puis montre [valeur].
// L'animation est un décor : la valeur est déjà connue avant que le dé ne roule.
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/theme/theme_du_comptoir.dart';

class DeAVingtFaces extends StatefulWidget {
  const DeAVingtFaces({
    super.key,
    required this.valeur,
    required this.lancers,
    this.taille = 160,
  });

  /// Valeur affichée, de 1 à 20 ; nulle tant que le dé n'est pas lancé.
  final int? valeur;

  /// Nombre de lancers : le dé roule à chaque fois qu'il augmente.
  final int lancers;
  final double taille;

  @override
  State<DeAVingtFaces> createState() => _DeAVingtFacesState();
}

class _DeAVingtFacesState extends State<DeAVingtFaces>
    with SingleTickerProviderStateMixin {
  late final _roulement = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
    value: 1,
  );

  @override
  void didUpdateWidget(DeAVingtFaces ancien) {
    super.didUpdateWidget(ancien);
    if (widget.lancers == ancien.lancers) return;
    // Respecte le réglage « réduire les animations » de l'appareil.
    if (MediaQuery.disableAnimationsOf(context)) {
      _roulement.value = 1;
    } else {
      _roulement.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _roulement.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final valeur = widget.valeur;
    return Semantics(
      label: valeur == null
          ? 'Dé à 20 faces, pas encore lancé'
          : 'Dé à 20 faces, valeur $valeur',
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _roulement,
          builder: (context, _) {
            final reste = 1 - Curves.easeOutCubic.transform(_roulement.value);
            final rebond = sin(_roulement.value * pi * 3).abs() * reste * 40;
            return Transform.translate(
              offset: Offset(0, -rebond),
              child: CustomPaint(
                size: .square(widget.taille),
                painter: _PeintreDuDe(reste),
                child: SizedBox.square(
                  dimension: widget.taille,
                  child: Center(
                    child: Opacity(
                      opacity: (1 - reste * 6).clamp(0, 1),
                      child: Text(
                        valeur == null ? '?' : '$valeur',
                        style: TextStyle(
                          fontSize: widget.taille * .22,
                          fontWeight: .bold,
                          color: CouleursDuComptoir.or,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

typedef _Point = ({double x, double y, double z});

class _PeintreDuDe extends CustomPainter {
  const _PeintreDuDe(this.reste);

  /// Part du roulement qu'il reste à faire : 1 au départ, 0 à l'arrêt.
  final double reste;

  static final double _phi = (1 + sqrt(5)) / 2;

  /// Les 12 sommets de l'icosaèdre.
  static final List<_Point> _sommets = [
    for (final a in [-1.0, 1.0])
      for (final b in [-_phi, _phi]) ...[
        (x: 0, y: a, z: b),
        (x: a, y: b, z: 0),
        (x: b, y: 0, z: a),
      ],
  ];

  /// Les 20 faces : trois sommets voisins deux à deux (distants de 2).
  static final List<List<int>> _faces = [
    for (var i = 0; i < 12; i++)
      for (var j = i + 1; j < 12; j++)
        for (var k = j + 1; k < 12; k++)
          if (_voisins(i, j) && _voisins(j, k) && _voisins(i, k)) [i, j, k],
  ];

  static bool _voisins(int i, int j) {
    final (a, b) = (_sommets[i], _sommets[j]);
    final d = pow(a.x - b.x, 2) + pow(a.y - b.y, 2) + pow(a.z - b.z, 2);
    return (d - 4).abs() < .01;
  }

  static double _scalaire(_Point a, _Point b) =>
      a.x * b.x + a.y * b.y + a.z * b.z;

  static _Point _unitaire(_Point p) {
    final n = sqrt(_scalaire(p, p));
    return (x: p.x / n, y: p.y / n, z: p.z / n);
  }

  static _Point _centre(List<_Point> f) => (
    x: (f[0].x + f[1].x + f[2].x) / 3,
    y: (f[0].y + f[1].y + f[2].y) / 3,
    z: (f[0].z + f[1].z + f[2].z) / 3,
  );

  /// À l'arrêt, une face regarde l'utilisateur, pointe en haut.
  static final List<_Point> _auRepos = () {
    final face = [for (final i in _faces.first) _sommets[i]];
    final z = _unitaire(_centre(face));
    final s = face.first;
    final hauteur = _scalaire(s, z);
    final y = _unitaire((
      x: s.x - hauteur * z.x,
      y: s.y - hauteur * z.y,
      z: s.z - hauteur * z.z,
    ));
    final _Point x = (
      x: y.y * z.z - y.z * z.y,
      y: y.z * z.x - y.x * z.z,
      z: y.x * z.y - y.y * z.x,
    );
    return [
      for (final p in _sommets)
        (x: _scalaire(p, x), y: _scalaire(p, y), z: _scalaire(p, z)),
    ];
  }();

  _Point _tourner(_Point p) {
    final a = reste * 4 * pi;
    final b = reste * 3 * pi;
    final y = p.y * cos(a) - p.z * sin(a);
    final z = p.y * sin(a) + p.z * cos(a);
    return (x: p.x * cos(b) + z * sin(b), y: y, z: -p.x * sin(b) + z * cos(b));
  }

  @override
  void paint(Canvas canvas, Size size) {
    final echelle = size.width / 2 / 1.95;
    final points = [for (final p in _auRepos) _tourner(p)];
    Offset plan(_Point p) =>
        Offset(size.width / 2 + p.x * echelle, size.height / 2 - p.y * echelle);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * .98),
        width: size.width * .7,
        height: size.height * .1,
      ),
      Paint()
        ..color = Colors.black54
        ..maskFilter = const MaskFilter.blur(.normal, 8),
    );

    for (final face in _faces) {
      final triangle = [for (final i in face) points[i]];
      final normale = _unitaire(_centre(triangle));
      if (normale.z <= 0) continue; // face cachée, derrière le dé
      final lumiere = _scalaire(
        normale,
        _unitaire((x: -.4, y: .6, z: 1)),
      ).clamp(0.0, 1.0);
      final contour = Path()
        ..addPolygon([for (final p in triangle) plan(p)], true);
      canvas
        ..drawPath(
          contour,
          Paint()
            ..color = Color.lerp(
              const Color(0xFF2B0908),
              const Color(0xFF8E2420),
              lumiere,
            )!,
        )
        ..drawPath(
          contour,
          Paint()
            ..style = .stroke
            ..strokeJoin = .round
            ..strokeWidth = 1.6
            ..color = CouleursDuComptoir.or,
        );
    }
  }

  @override
  bool shouldRepaint(_PeintreDuDe ancien) => ancien.reste != reste;
}
