import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography system untuk NusantaraLife
/// Menggunakan Google Fonts untuk tampilan modern
class AppTextStyles {
  // Font Family
  static const String fontFamily = 'Poppins'; // atau 'Inter', 'Manrope'
  
  // Heading Styles
  static TextStyle h1({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 32,
      fontWeight: fontWeight ?? FontWeight.w700,
      color: color,
      height: 1.2,
      letterSpacing: -0.5,
    );
  }
  
  static TextStyle h2({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: fontWeight ?? FontWeight.w700,
      color: color,
      height: 1.3,
      letterSpacing: -0.3,
    );
  }
  
  static TextStyle h3({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.3,
      letterSpacing: -0.2,
    );
  }
  
  static TextStyle h4({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 20,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.4,
      letterSpacing: 0,
    );
  }
  
  static TextStyle h5({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.4,
      letterSpacing: 0,
    );
  }
  
  static TextStyle h6({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.5,
      letterSpacing: 0,
    );
  }
  
  // Body Styles
  static TextStyle bodyLarge({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color,
      height: 1.6,
      letterSpacing: 0.15,
    );
  }
  
  static TextStyle bodyMedium({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color,
      height: 1.6,
      letterSpacing: 0.15,
    );
  }
  
  static TextStyle bodySmall({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color,
      height: 1.5,
      letterSpacing: 0.2,
    );
  }
  
  // Label Styles
  static TextStyle labelLarge({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.4,
      letterSpacing: 0.4,
    );
  }
  
  static TextStyle labelMedium({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color,
      height: 1.4,
      letterSpacing: 0.4,
    );
  }
  
  static TextStyle labelSmall({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 10,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color,
      height: 1.4,
      letterSpacing: 0.5,
    );
  }
  
  // Button Styles
  static TextStyle button({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.2,
      letterSpacing: 0.8,
    );
  }
  
  static TextStyle buttonLarge({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.2,
      letterSpacing: 0.8,
    );
  }
  
  // Caption & Overline
  static TextStyle caption({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color,
      height: 1.4,
      letterSpacing: 0.3,
    );
  }
  
  static TextStyle overline({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 10,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      height: 1.4,
      letterSpacing: 1.2,
    );
  }
  
  // Numeric Styles (untuk angka besar seperti statistik)
  static TextStyle numericLarge({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 48,
      fontWeight: fontWeight ?? FontWeight.w700,
      color: color,
      height: 1.2,
      letterSpacing: -1,
    );
  }
  
  static TextStyle numericMedium({Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.poppins(
      fontSize: 32,
      fontWeight: fontWeight ?? FontWeight.w700,
      color: color,
      height: 1.2,
      letterSpacing: -0.5,
    );
  }
}