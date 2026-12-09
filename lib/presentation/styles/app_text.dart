import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Custom text styles for the app
class AppTextStyles {
  static const double height = 1.2;

  static TextStyle base = GoogleFonts.getFont('Nunito');

  static TextStyle display = base;

  static TextStyle h1 = display.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: AppColors.textColor,
    height: 1.15,
  );

  static TextStyle h2 = display.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.textColor,
    height: 1.2,
  );

  static TextStyle h3 = display.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textColor,
    height: 1.25,
  );

  static TextStyle label = base.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.accentColor,
    letterSpacing: 1,
  );

  static TextStyle p1 = base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textColor);

  static TextStyle p2 = base.copyWith(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textColor);

  static TextStyle p3 = base.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textColor);

  static TextStyle p4 = base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textColor);

  static TextStyle p5 = base.copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textColor);

  static TextStyle p6 = base.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textColor);
}

extension TextStyleExtension on TextStyle {
  TextStyle boldWeight(FontWeight fontWeight) => copyWith(fontWeight: fontWeight);

  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);

  TextStyle colored(Color color) => copyWith(color: color);

  TextStyle fontS(double font) => copyWith(fontSize: font);

  TextStyle wordSp(double wordSpace) => copyWith(wordSpacing: wordSpace);
}
