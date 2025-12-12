import 'package:flutter/material.dart';

/// Palet warna NusantaraLife
/// Menggunakan warna pastel dan neon lembut yang modern
class AppColors {
  // Warna Utama
  static const Color primary = Color(0xFF6C63FF); // Ungu lembut
  static const Color primaryDark = Color(0xFF5548E6);
  static const Color primaryLight = Color(0xFF9990FF);
  
  static const Color secondary = Color(0xFFFF6584); // Pink coral
  static const Color secondaryDark = Color(0xFFE64567);
  static const Color secondaryLight = Color(0xFFFF8FA3);
  
  static const Color accent = Color(0xFF4ECDC4); // Tosca mint
  static const Color accentDark = Color(0xFF3BB5AD);
  static const Color accentLight = Color(0xFF7FE0D8);
  
  // Warna Background
  static const Color backgroundLight = Color(0xFFF8F9FE);
  static const Color backgroundDark = Color(0xFF1A1B2E);
  
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF252641);
  
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF2D2F48);
  
  // Warna Teks
  static const Color textPrimaryLight = Color(0xFF1A1B2E);
  static const Color textSecondaryLight = Color(0xFF6E7191);
  static const Color textHintLight = Color(0xFFA0A3BD);
  
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFD9DBE9);
  static const Color textHintDark = Color(0xFF8B8FA8);
  
  // Warna Kategori Notes
  static const Color noteRed = Color(0xFFFFADAD);
  static const Color noteOrange = Color(0xFFFFD6A5);
  static const Color noteYellow = Color(0xFFFDFFB6);
  static const Color noteGreen = Color(0xFFCAFFBF);
  static const Color noteBlue = Color(0xFFA0C4FF);
  static const Color notePurple = Color(0xFFBDB2FF);
  static const Color notePink = Color(0xFFFFC6FF);
  
  // Warna Status
  static const Color success = Color(0xFF00D9A5);
  static const Color warning = Color(0xFFFFB800);
  static const Color error = Color(0xFFFF4757);
  static const Color info = Color(0xFF5F75EE);
  
  // Warna Netral
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey100 = Color(0xFFF8F9FA);
  static const Color grey200 = Color(0xFFE9ECEF);
  static const Color grey300 = Color(0xFFDEE2E6);
  static const Color grey400 = Color(0xFFCED4DA);
  static const Color grey500 = Color(0xFFADB5BD);
  static const Color grey600 = Color(0xFF6C757D);
  static const Color grey700 = Color(0xFF495057);
  static const Color grey800 = Color(0xFF343A40);
  static const Color grey900 = Color(0xFF212529);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFFD93D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient oceanGradient = LinearGradient(
    colors: [Color(0xFF4E65FF), Color(0xFF92EFFD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Shadow Colors
  static Color shadowLight = const Color(0xFF000000).withOpacity(0.08);
  static Color shadowDark = const Color(0xFF000000).withOpacity(0.20);
  
  // Daftar warna kategori untuk notes
  static const List<Color> noteColors = [
    noteRed,
    noteOrange,
    noteYellow,
    noteGreen,
    noteBlue,
    notePurple,
    notePink,
  ];
  
  // Method helper untuk mendapatkan warna berdasarkan index
  static Color getNoteColor(int index) {
    return noteColors[index % noteColors.length];
  }
}