import 'package:flutter/material.dart';

import '../core/constants/colours.dart';
import '../core/constants/dimensions.dart';

ThemeData buildKinlyTheme() {
  final base = ColorScheme.fromSeed(
    seedColor: KinlyColours.orangeSoft,
    brightness: Brightness.light,
  );

  final scheme = base.copyWith(
    primary: KinlyColours.orangeSoft,
    onPrimary: KinlyColours.white,
    secondary: KinlyColours.sage,
    onSecondary: KinlyColours.white,
    surface: KinlyColours.surface,
    onSurface: KinlyColours.brownWarm,
    outline: KinlyColours.outlineWarm,
    error: KinlyColours.orangeSoft,
    onError: KinlyColours.brownWarm,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: KinlyColours.creamBase,
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w700,
        color: KinlyColours.brownWarm,
        height: 1.1,
      ),
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: KinlyColours.brownWarm,
        height: 1.2,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: KinlyColours.brownWarm,
        height: 1.3,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: KinlyColours.brownWarm,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: KinlyColours.brownWarm,
        height: 1.4,
      ),
      bodyMedium: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: KinlyColours.brownWarm,
        height: 1.4,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: KinlyColours.brownMuted,
        height: 1.4,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: KinlyColours.brownMuted,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: KinlyColours.surface,
      hintStyle: const TextStyle(color: KinlyColours.brownMuted),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KinlyDimensions.radiusMd),
        borderSide: const BorderSide(color: KinlyColours.outlineWarm),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KinlyDimensions.radiusMd),
        borderSide: const BorderSide(color: KinlyColours.outlineWarm),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KinlyDimensions.radiusMd),
        borderSide: const BorderSide(
          color: KinlyColours.orangeSoft,
          width: 1.5,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: const StadiumBorder(),
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        foregroundColor: KinlyColours.brownWarm,
        side: const BorderSide(color: KinlyColours.outlineWarm),
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: KinlyColours.surface,
      showDragHandle: true,
      dragHandleColor: KinlyColours.outlineWarm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(KinlyDimensions.radiusSheet),
        ),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: KinlyColours.outlineWarm.withOpacity(0.4),
      thickness: 1,
    ),
  );
}