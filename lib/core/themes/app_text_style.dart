import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Base design-system typography tokens.
///
/// The design uses Google Sans Flex and defines 13 local styles: nine heading
/// styles, three body styles, and one all-caps label style.
final class AppTextStyle {
  static final AppTextStyle _instance = AppTextStyle._();

  AppTextStyle._();

  factory AppTextStyle() => _instance;

  // ---------------------------------------------------------------------------
  // Headings
  // ---------------------------------------------------------------------------

  /// Headings / Text 5XL — Bold 700 — 38/52.
  TextStyle get heading5XL =>
      _style(fontSize: 38.sp, lineHeight: 52.h, fontWeight: FontWeight.w700);

  /// Headings / Text 4XL — Bold 700 — 36/48 — 4% letter spacing.
  TextStyle get heading4XL => _style(
    fontSize: 36.sp,
    lineHeight: 48.h,
    fontWeight: FontWeight.w700,
    letterSpacingPercent: 0.04,
  );

  /// Headings / Text 3XL — SemiBold 600 — 30/42.
  TextStyle get heading3XL =>
      _style(fontSize: 30.sp, lineHeight: 42.h, fontWeight: FontWeight.w600);

  /// Headings / Text 2XL — Medium 500 — 24/34.
  TextStyle get heading2XL =>
      _style(fontSize: 24.sp, lineHeight: 34.h, fontWeight: FontWeight.w500);

  /// Headings / Text XL — SemiBold 600 — 20/28.
  TextStyle get headingXL =>
      _style(fontSize: 20.sp, lineHeight: 28.h, fontWeight: FontWeight.w600);

  /// Headings / Text LG — SemiBold 600 — 18/26.
  TextStyle get headingLG =>
      _style(fontSize: 18.sp, lineHeight: 26.h, fontWeight: FontWeight.w600);

  /// Headings / Text MD — SemiBold 600 — 15/18.
  TextStyle get headingMD =>
      _style(fontSize: 15.sp, lineHeight: 18.h, fontWeight: FontWeight.w600);

  /// Headings / Text SM — SemiBold 600 — 13/18.
  TextStyle get headingSM =>
      _style(fontSize: 13.sp, lineHeight: 18.h, fontWeight: FontWeight.w600);

  /// Headings / Text XS — SemiBold 600 — 11/15.
  TextStyle get headingXS =>
      _style(fontSize: 11.sp, lineHeight: 15.h, fontWeight: FontWeight.w600);

  // ---------------------------------------------------------------------------
  // Body
  // ---------------------------------------------------------------------------

  /// Body / Text Base — Regular 400 — 15/18.
  TextStyle get bodyBase =>
      _style(fontSize: 15.sp, lineHeight: 18.h, fontWeight: FontWeight.w400);
  TextStyle get bodySM400 =>
      _style(fontSize: 13.sp, lineHeight: 18.h, fontWeight: FontWeight.w400);

  /// Body / Text SM — Medium 500 — 13/18.
  TextStyle get bodySM =>
      _style(fontSize: 13.sp, lineHeight: 18.h, fontWeight: FontWeight.w500);
  TextStyle get bodySM600 =>
      _style(fontSize: 13.sp, lineHeight: 18.h, fontWeight: FontWeight.w600);

  /// Body / Text XS — Medium 500 — 11/15.
  TextStyle get bodyXS =>
      _style(fontSize: 11.sp, lineHeight: 15.h, fontWeight: FontWeight.w500);
  TextStyle get bodyXS400 =>
      _style(fontSize: 11.sp, lineHeight: 15.h, fontWeight: FontWeight.w400);

  // ---------------------------------------------------------------------------
  // Labels
  // ---------------------------------------------------------------------------

  /// All Cap — SemiBold 600 — 11/16.
  TextStyle get allCaps =>
      _style(fontSize: 11.sp, lineHeight: 16.h, fontWeight: FontWeight.w600);

  TextStyle _style({
    required double fontSize,
    required double lineHeight,
    required FontWeight fontWeight,
    double letterSpacingPercent = 0,
  }) {
    return GoogleFonts.googleSansFlex(
      color: AppColors.textPrimary,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: lineHeight / fontSize,
      letterSpacing: fontSize * letterSpacingPercent,
    );
  }
}
