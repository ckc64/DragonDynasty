import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get displayTitle => GoogleFonts.pressStart2p(
        fontSize: 28,
        color: AppColors.goldPrimary,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get screenTitle => GoogleFonts.pressStart2p(
        fontSize: 18,
        color: AppColors.goldPrimary,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get sectionTitle => GoogleFonts.pressStart2p(
        fontSize: 14,
        color: AppColors.goldPrimary,
      );

  static TextStyle get buttonLabel => GoogleFonts.pressStart2p(
        fontSize: 12,
        color: AppColors.goldPrimary,
      );

  static TextStyle get statLabel => GoogleFonts.pressStart2p(
        fontSize: 9,
        color: Colors.white,
      );

  static TextStyle get statValue => GoogleFonts.pressStart2p(
        fontSize: 9,
        color: Colors.white,
      );

  static TextStyle get badgeText => GoogleFonts.pressStart2p(
        fontSize: 10,
        color: Colors.white,
      );

  static TextStyle get eventBody => GoogleFonts.cinzelDecorative(
        fontSize: 15,
        color: const Color(0xFF2C1A00),
      );

  static TextStyle get narrativeBody => GoogleFonts.cinzelDecorative(
        fontSize: 14,
        color: Colors.white,
      );
}
