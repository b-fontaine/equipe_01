// Thème visuel du comptoir : bois sombre autour, parchemin et encre au centre.
import 'package:material_ui/material_ui.dart';

/// Couleurs du comptoir, nommées une seule fois.
abstract final class CouleursDuComptoir {
  static const bois = Color(0xFF2A1B12);
  static const boisClair = Color(0xFF3D2819);
  static const or = Color(0xFFE8C877);
  static const parchemin = Color(0xFFF1E3C3);
  static const parcheminUse = Color(0xFFDEC795);
  static const encre = Color(0xFF38220F);
  static const cire = Color(0xFF7E1D1A);
}

ThemeData themeDuComptoir() {
  const c = CouleursDuComptoir.encre;
  final couleurs = ColorScheme.fromSeed(
    seedColor: CouleursDuComptoir.cire,
    primary: CouleursDuComptoir.cire,
    onPrimary: CouleursDuComptoir.parchemin,
    secondaryContainer: CouleursDuComptoir.or,
    onSecondaryContainer: c,
    surface: CouleursDuComptoir.parchemin,
    onSurface: c,
    onSurfaceVariant: c,
    outline: const Color(0xFF7A5A36),
  );
  return ThemeData(
    fontFamily: 'Almendra',
    colorScheme: couleurs,
    scaffoldBackgroundColor: CouleursDuComptoir.bois,
    appBarTheme: const AppBarTheme(
      backgroundColor: CouleursDuComptoir.bois,
      foregroundColor: CouleursDuComptoir.or,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: CouleursDuComptoir.boisClair,
      indicatorColor: CouleursDuComptoir.or,
      iconTheme: WidgetStateProperty.resolveWith(
        (etats) => IconThemeData(
          color: etats.contains(WidgetState.selected)
              ? c
              : CouleursDuComptoir.parchemin,
        ),
      ),
      labelTextStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 13, color: CouleursDuComptoir.parchemin),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (etats) => etats.contains(WidgetState.selected)
              ? CouleursDuComptoir.or
              : CouleursDuComptoir.boisClair,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (etats) => etats.contains(WidgetState.selected)
              ? c
              : CouleursDuComptoir.parchemin,
        ),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: CouleursDuComptoir.cire,
      contentTextStyle: TextStyle(color: CouleursDuComptoir.parchemin),
    ),
  );
}
