import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF1A237E);
  static const Color secondary = Color(0xFF0288D1);
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFE65100);
  static const Color danger = Color(0xFFC62828);
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color froid = Color(0xFF0288D1);
  static const Color ambiante = Color(0xFF757575);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: background,
    textTheme: GoogleFonts.poppinsTextTheme(),
    appBarTheme: AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: surface,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
  );
}

Color getStatutColor(String statut) {
  switch (statut) {
    case 'conforme': return AppTheme.success;
    case 'perime_bientot': return AppTheme.warning;
    case 'perime':
    case 'rupture': return AppTheme.danger;
    default: return AppTheme.ambiante;
  }
}

String getStatutLabel(String statut) {
  switch (statut) {
    case 'conforme': return ' Conforme';
    case 'perime_bientot': return ' Périme bientôt';
    case 'perime': return 'Périmé';
    case 'rupture': return ' Rupture de stock';
    default: return ' Conforme';
  }
}