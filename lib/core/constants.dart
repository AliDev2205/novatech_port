import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────
//  BRAND & STATUS COLORS
// ─────────────────────────────────────────────
class AppColors {
  static const Color navy = Color(0xFF002855);
  static const Color navyDeep = Color(0xFF001A3A);
  static const Color navyLight = Color(0xFF003D7A);
  static const Color blue = Color(0xFF0096D6);
  static const Color blueLight = Color(0xFF33B5E8);
  static const Color blueDark = Color(0xFF0078AB);

  static const Color success = Color(0xFF12B76A);
  static const Color successLight = Color(0xFFD1FADF);
  static const Color successMuted = Color(0xFFECFDF3);

  static const Color warning = Color(0xFFF79009);
  static const Color warningLight = Color(0xFFFEF0C7);
  static const Color warningMuted = Color(0xFFFFFAEB);

  static const Color danger = Color(0xFFF04438);
  static const Color dangerLight = Color(0xFFFEE4E2);
  static const Color dangerMuted = Color(0xFFFEF3F2);

  // Light surfaces
  static const Color background = Color(0xFFF4F7FB);
  static const Color card = Color(0xFFFFFFFF);
  static const Color cardMuted = Color(0xFFF8FAFC);
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderLight = Color(0xFFF1F5F9);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  // Dark surfaces
  static const Color darkBackground = Color(0xFF0B1220);
  static const Color darkCard = Color(0xFF111827);
  static const Color darkCardMuted = Color(0xFF1A2332);
  static const Color darkBorder = Color(0xFF1E293B);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkTextMuted = Color(0xFF64748B);

  // Legacy aliases (business / notifications)
  static const Color available = success;
  static const Color availableLight = successLight;
  static const Color availableBg = successMuted;
  static const Color maintenance = warning;
  static const Color maintenanceLight = warningLight;
  static const Color maintenanceBg = warningMuted;
  static const Color breakdown = danger;
  static const Color breakdownLight = dangerLight;
  static const Color breakdownBg = dangerMuted;

  static const Color surface = darkBackground;
  static const Color surfaceCard = darkCard;
  static const Color surfaceElevated = darkCardMuted;
}

// ─────────────────────────────────────────────
//  THEME EXTENSION
// ─────────────────────────────────────────────
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.scaffold,
    required this.card,
    required this.cardMuted,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.headerGradientStart,
    required this.headerGradientEnd,
    required this.shadow,
  });

  final Color scaffold;
  final Color card;
  final Color cardMuted;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color headerGradientStart;
  final Color headerGradientEnd;
  final Color shadow;

  static const light = AppThemeColors(
    scaffold: AppColors.background,
    card: AppColors.card,
    cardMuted: AppColors.cardMuted,
    border: AppColors.border,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textMuted: AppColors.textMuted,
    headerGradientStart: AppColors.navy,
    headerGradientEnd: Color(0xFF003D7A),
    shadow: Color(0x1A0F172A),
  );

  static const dark = AppThemeColors(
    scaffold: AppColors.darkBackground,
    card: AppColors.darkCard,
    cardMuted: AppColors.darkCardMuted,
    border: AppColors.darkBorder,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkTextSecondary,
    textMuted: AppColors.darkTextMuted,
    headerGradientStart: AppColors.navyDeep,
    headerGradientEnd: AppColors.navy,
    shadow: Color(0x40000000),
  );

  @override
  AppThemeColors copyWith({
    Color? scaffold,
    Color? card,
    Color? cardMuted,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? headerGradientStart,
    Color? headerGradientEnd,
    Color? shadow,
  }) {
    return AppThemeColors(
      scaffold: scaffold ?? this.scaffold,
      card: card ?? this.card,
      cardMuted: cardMuted ?? this.cardMuted,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      headerGradientStart: headerGradientStart ?? this.headerGradientStart,
      headerGradientEnd: headerGradientEnd ?? this.headerGradientEnd,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      scaffold: Color.lerp(scaffold, other.scaffold, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardMuted: Color.lerp(cardMuted, other.cardMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      headerGradientStart:
          Color.lerp(headerGradientStart, other.headerGradientStart, t)!,
      headerGradientEnd:
          Color.lerp(headerGradientEnd, other.headerGradientEnd, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppThemeColors get appTheme => Theme.of(this).extension<AppThemeColors>()!;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

// ─────────────────────────────────────────────
//  SPACING & RADIUS
// ─────────────────────────────────────────────
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double screen = 20;
}

class AppRadius {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 22;
  static const double pill = 100;
}

class AppShadows {
  static List<BoxShadow> card(BuildContext context, {double opacity = 0.06}) {
    final shadow = context.appTheme.shadow;
    return [
      BoxShadow(
        color: shadow.withValues(alpha: opacity),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
      BoxShadow(
        color: shadow.withValues(alpha: opacity * 0.5),
        blurRadius: 6,
        offset: const Offset(0, 2),
      ),
    ];
  }

  static List<BoxShadow> soft(Color color) => [
        BoxShadow(
          color: color.withValues(alpha: 0.12),
          blurRadius: 20,
          offset: const Offset(0, 6),
        ),
      ];
}

// ─────────────────────────────────────────────
//  TYPOGRAPHY (Sora)
// ─────────────────────────────────────────────
class AppTypography {
  static TextStyle sora({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.sora(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle displayLarge(BuildContext context) => sora(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: context.appTheme.textPrimary,
        height: 1.2,
        letterSpacing: -0.5,
      );

  static TextStyle sectionTitle(BuildContext context) => sora(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: context.appTheme.textPrimary,
        height: 1.3,
      );

  static TextStyle cardTitle(BuildContext context) => sora(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: context.appTheme.textPrimary,
        height: 1.35,
      );

  static TextStyle body(BuildContext context) => sora(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: context.appTheme.textSecondary,
        height: 1.5,
      );

  static TextStyle label(BuildContext context) => sora(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: context.appTheme.textSecondary,
        height: 1.4,
      );

  static TextStyle caption(BuildContext context) => sora(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: context.appTheme.textMuted,
        height: 1.4,
      );
}

// ─────────────────────────────────────────────
//  APP THEME
// ─────────────────────────────────────────────
class AppTheme {
  static ThemeData _base({
    required Brightness brightness,
    required AppThemeColors appColors,
    required ColorScheme colorScheme,
  }) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: appColors.scaffold,
      colorScheme: colorScheme,
      extensions: [appColors],
      textTheme: GoogleFonts.soraTextTheme(
        isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
      ).apply(
        bodyColor: appColors.textPrimary,
        displayColor: appColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: appColors.textPrimary,
        titleTextStyle: AppTypography.sora(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: appColors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: appColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      dividerColor: appColors.border,
      iconTheme: IconThemeData(color: appColors.textSecondary),
    );
  }

  static ThemeData get lightTheme => _base(
        brightness: Brightness.light,
        appColors: AppThemeColors.light,
        colorScheme: const ColorScheme.light(
          primary: AppColors.navy,
          secondary: AppColors.blue,
          surface: AppColors.card,
          error: AppColors.danger,
          onPrimary: Colors.white,
          onSurface: AppColors.textPrimary,
        ),
      );

  static ThemeData get darkTheme => _base(
        brightness: Brightness.dark,
        appColors: AppThemeColors.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.blue,
          secondary: AppColors.blueLight,
          surface: AppColors.darkCard,
          error: AppColors.danger,
          onPrimary: Colors.white,
          onSurface: AppColors.darkTextPrimary,
        ),
      );

  @Deprecated('Use lightTheme')
  static ThemeData get darkThemeLegacy => darkTheme;
}

// ─────────────────────────────────────────────
//  APP CONSTANTS
// ─────────────────────────────────────────────
class AppConstants {
  static const String appName = 'NovaTech Port';
  static const String appSubtitle = 'Suivi des équipements portuaires';
  static const String dashboardSubtitle =
      'Vue d\'ensemble du statut opérationnel en temps réel';
  static const String splashTagline = 'SUIVI DES ÉQUIPEMENTS PORTUAIRES';
  static const String hiveBoxName = 'equipment_box';
  static const String notificationChannelId = 'novatech_alerts';
  static const String notificationChannelName = 'Equipment Alerts';
  static const String notificationChannelDesc =
      'Notifications for critical equipment status changes';
}
