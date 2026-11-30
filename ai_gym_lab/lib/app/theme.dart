import 'package:material_ui/material_ui.dart';

/// 다크모드 기본 · 블랙/차콜 배경 · 선명한 라임 포인트 컬러
class GymColors {
  static const bg = Color(0xFF0E1013);
  static const surface = Color(0xFF181B20);
  static const surface2 = Color(0xFF23272E);
  static const line = Color(0xFF2C313A);
  static const accent = Color(0xFFC6FF3D);
  static const accentDim = Color(0xFF8DB82A);
  static const text = Color(0xFFF2F4F5);
  static const textDim = Color(0xFF9AA1A9);
  static const warn = Color(0xFFFFB547);
  static const danger = Color(0xFFFF5C5C);
  static const info = Color(0xFF5CC8FF);
  static const research = Color(0xFF7FA7FF);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: GymColors.accent, brightness: Brightness.dark).copyWith(
    primary: GymColors.accent,
    onPrimary: Colors.black,
    secondary: GymColors.info,
    surface: GymColors.surface,
    onSurface: GymColors.text,
    error: GymColors.danger,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: GymColors.bg,
    appBarTheme: const AppBarTheme(
      backgroundColor: GymColors.bg,
      foregroundColor: GymColors.text,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: GymColors.text),
    ),
    cardTheme: CardThemeData(
      color: GymColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: GymColors.surface,
      indicatorColor: GymColors.accent.withValues(alpha: 0.18),
      height: 66,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => TextStyle(
          fontSize: 12,
          fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
          color: s.contains(WidgetState.selected) ? GymColors.accent : GymColors.textDim,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(color: s.contains(WidgetState.selected) ? GymColors.accent : GymColors.textDim)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: GymColors.accent,
        foregroundColor: Colors.black,
        minimumSize: const Size(64, 52),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: GymColors.text,
        minimumSize: const Size(48, 48),
        side: const BorderSide(color: GymColors.line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: GymColors.surface2,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      labelStyle: const TextStyle(color: GymColors.textDim),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: GymColors.surface2,
      selectedColor: GymColors.accent.withValues(alpha: 0.22),
      side: BorderSide.none,
      labelStyle: const TextStyle(color: GymColors.text),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      showCheckmark: false,
    ),
    dividerTheme: const DividerThemeData(color: GymColors.line, space: 1, thickness: 0.6),
    listTileTheme: const ListTileThemeData(iconColor: GymColors.textDim),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: GymColors.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: Color(0xFF4A505A),
      dragHandleSize: Size(40, 5),
      modalBarrierColor: Color(0x99000000),
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xF2343A44),
      elevation: 8,
      insetPadding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      contentTextStyle: const TextStyle(color: GymColors.text, fontSize: 14.5, fontWeight: FontWeight.w600),
      actionTextColor: GymColors.accent,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: GymColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      titleTextStyle: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: GymColors.text, height: 1.3),
      contentTextStyle: const TextStyle(fontSize: 15, color: GymColors.textDim, height: 1.5),
      actionsPadding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: GymColors.textDim,
        minimumSize: const Size(48, 44),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {TargetPlatform.android: FadeForwardsPageTransitionsBuilder(), TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder()},
    ),
  );
}
