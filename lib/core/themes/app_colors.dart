import 'dart:ui';

/// Base design-system color tokens.
///
/// Primitive palettes mirror the design source of truth. Semantic tokens below
/// them are the only colors that theme code should normally consume.
final class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Primitive palettes
  // ---------------------------------------------------------------------------

  static const Color green50 = Color(0xFFF0FAEE);
  static const Color green100 = Color(0xFFDEF4D9);
  static const Color green200 = Color(0xFFBDEB94);
  static const Color green300 = Color(0xFF90D681);
  static const Color green400 = Color(0xFF5FBD4D);
  static const Color green500 = Color(0xFF35AA24);
  static const Color green600 = Color(0xFF10990B);
  static const Color green700 = Color(0xFF137A10);
  static const Color green800 = Color(0xFF145F12);
  static const Color green900 = Color(0xFF134B12);
  static const Color green950 = Color(0xFF072B07);

  static const Color blue50 = Color(0xFFEFF6FF);
  static const Color blue100 = Color(0xFFDBEAFE);
  static const Color blue200 = Color(0xFFBFDBFE);
  static const Color blue300 = Color(0xFF93C5FD);
  static const Color blue400 = Color(0xFF60A5FA);
  static const Color blue500 = Color(0xFF3B82F6);
  static const Color blue600 = Color(0xFF2563EB);
  static const Color blue700 = Color(0xFF1D4ED8);
  static const Color blue800 = Color(0xFF1E40AF);
  static const Color blue900 = Color(0xFF1E3A8A);
  static const Color blue950 = Color(0xFF172554);

  static const Color neutral3 = Color(0xFFF5F6F9);
  static const Color neutral10 = Color(0xFFF2F2F2);
  static const Color neutral50 = Color(0xFFF7F7F7);
  static const Color neutral100 = Color(0xFFEFEFEF);
  static const Color neutral200 = Color(0xFFE2E2E2);
  static const Color neutral300 = Color(0xFFCFCFCF);
  static const Color neutral400 = Color(0xFFB8B8B8);
  static const Color neutral500 = Color(0xFFA0A0A0);
  static const Color neutral600 = Color(0xFF7F7F7F);
  static const Color neutral700 = Color(0xFF5C5C5C);
  static const Color neutral800 = Color(0xFF404040);
  static const Color neutral900 = Color(0xFF171717);

  static const Color ochre50 = Color(0xFFFFFAEB);
  static const Color ochre100 = Color(0xFFFFF0CC);
  static const Color ochre200 = Color(0xFFFFE09A);
  static const Color ochre300 = Color(0xFFF8C75B);
  static const Color ochre400 = Color(0xFFE8A82B);
  static const Color ochre500 = Color(0xFFCF8E12);
  static const Color ochre600 = Color(0xFFB67809);
  static const Color ochre700 = Color(0xFF925B0B);
  static const Color ochre800 = Color(0xFF764811);
  static const Color ochre900 = Color(0xFF603B13);
  static const Color ochre950 = Color(0xFF371F08);

  static const Color terracotta50 = Color(0xFFFBF5F3);
  static const Color terracotta100 = Color(0xFFF3E5E1);
  static const Color terracotta200 = Color(0xFFE5C8C0);
  static const Color terracotta300 = Color(0xFFD2A298);
  static const Color terracotta400 = Color(0xFFBC8074);
  static const Color terracotta500 = Color(0xFFA6645A);
  static const Color terracotta600 = Color(0xFF8C5148);
  static const Color terracotta700 = Color(0xFF703F38);
  static const Color terracotta800 = Color(0xFF56312C);
  static const Color terracotta900 = Color(0xFF3C231F);
  static const Color terracotta950 = Color(0xFF251513);

  static const Color rose50 = Color(0xFFFFF5F4);
  static const Color rose100 = Color(0xFFFFE5E2);
  static const Color rose200 = Color(0xFFFFC7C1);
  static const Color rose300 = Color(0xFFF99B92);
  static const Color rose400 = Color(0xFFEC685E);
  static const Color rose500 = Color(0xFFD63C33);
  static const Color rose600 = Color(0xFFB51F18);
  static const Color rose700 = Color(0xFF8D100B);
  static const Color rose800 = Color(0xFF620404);
  static const Color rose900 = Color(0xFF450303);
  static const Color rose950 = Color(0xFF280202);

  static const Color purple50 = Color(0xFFEEEBFF);
  static const Color purple600 = Color(0xFF5034DD);
  static const Color teal50 = Color(0xFFE0F6F2);
  static const Color teal600 = Color(0xFF007C78);

  // ---------------------------------------------------------------------------
  // Semantic tokens
  // ---------------------------------------------------------------------------

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  static const Color primary = terracotta500;
  static const Color primaryLight = terracotta300;
  static const Color primaryDark = green950;
  static const Color onPrimary = white;

  static const Color secondary = terracotta500;
  static const Color secondaryLight = terracotta100;
  static const Color secondaryDark = terracotta950;
  static const Color onSecondary = white;

  static const Color surface = white;
  static const Color surfaceMuted = neutral50;
  static const Color textPrimary = neutral900;
  static const Color textSecondary = neutral600;
  static const Color border = neutral200;
  static const Color error = terracotta500;
  static const Color warning = ochre600;
  static const Color success = green600;
  static const Color transparent = Color(0x00000000);
  // ---------------------------------------------------------------------------
  // Existing app-level semantic colors
  // ---------------------------------------------------------------------------

  static const Color colorSnackbar = green50;
  static const Color colorSnackbarError = terracotta50;
  static const Color expired = terracotta400;
  static const Color currentlyHolding = green400;
  static const Color deadlineIsApproaching = ochre400;

  static const Color chartGreen = green400;
  static const Color chartGreenBorder = green600;
  static const Color chartRed = terracotta300;
  static const Color chartRedBorder = terracotta500;
  static const Color yellowStar = ochre300;

  // Splash screen semantic colors.
  static const Color splashBackground = rose800;
  static const Color splashTagline = terracotta100;

  static const Color switchColor = Color(0xFF5FAA37);

  static const Color revenue = Color(0xFF25A9EC);
  static const Color expenses = Color(0xFFF79115);
  static const Color contribution = Color(0xFF6FBF07);

  static const Color odd = Color(0xFF7174F1);
  static const Color even = Color(0xFF35BC8A);

  static const Color labelStatusCreated = Color(0xFFD27949);
  static const Color labelStatusExported = Color(0xFF0764C2);
  static const Color labelStatusCompleted = green600;
  static const Color labelStatusSuspended = ochre600;
  static const Color labelStatusCanceled = neutral700;

  static const Color backgroundStatusCreated = Color(0xFFFFF4EB);
  static const Color backgroundStatusExported = Color(0xFFE5F2FF);
  static const Color backgroundStatusCompleted = green50;
  static const Color backgroundStatusSuspended = ochre50;
  static const Color backgroundStatusCanceled = neutral100;

  static const Color borderStatusCreated = Color(0xFFFEBA96);
  static const Color borderStatusExported = Color(0xFF81C0FF);
  static const Color borderStatusCompleted = green200;
  static const Color borderStatusSuspended = ochre200;
  static const Color borderStatusCanceled = neutral500;

  static const Color transactionSaleLabel = Color(0xFF5034DD);
  static const Color transactionSaleBackground = Color(0xFFEEEBFF);
  static const Color transactionSaleBorder = Color(0xFFC4B8FF);

  static const Color transactionSaleSupplierLabel = Color(0xFFC00065);
  static const Color transactionSaleSupplierBackground = Color(0xFFFDEBF5);
  static const Color transactionSaleSupplierBorder = Color(0xFFFFB3D1);

  static const Color transactionImportSupplierLabel = Color(0xFF885600);
  static const Color transactionImportSupplierBackground = Color(0xFFF8F0DE);
  static const Color transactionImportSupplierBorder = Color(0xFFF8D98A);

  static const Color transactionPurchaseLabel = Color(0xFF007C78);
  static const Color transactionPurchaseBackground = Color(0xFFE0F6F2);
  static const Color transactionPurchaseBorder = Color(0xFF7EE4CF);
}
