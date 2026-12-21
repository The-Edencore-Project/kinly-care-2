import 'package:flutter/material.dart';

class KinlyPalette {
  final String id;
  final String name;
  final Color background;
  final Color surface;
  final Color primary;
  final Color onPrimary;
  final Color primaryPressed;
  final Color secondary;
  final Color onSecondary;
  final Color secondaryPressed;
  final Color text;
  final Color textMuted;
  final Color textSoft;
  final Color softAccent;
  final Color outline;
  final Color swatch1;
  final Color swatch2;
  final Color swatch3;
  final bool isDark;

  const KinlyPalette({
    required this.id,
    required this.name,
    required this.background,
    required this.surface,
    required this.primary,
    required this.onPrimary,
    required this.primaryPressed,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryPressed,
    required this.text,
    required this.textMuted,
    required this.textSoft,
    required this.softAccent,
    required this.outline,
    required this.swatch1,
    required this.swatch2,
    required this.swatch3,
    this.isDark = false,
  });

  static const classic = KinlyPalette(
    id: 'classic',
    name: 'Classic Kinly',
    background: Color(0xFFFDF4EA),
    surface: Color(0xFFFFFDF8),
    primary: Color(0xFFED8D5B),
    onPrimary: Color(0xFF421A0B),
    primaryPressed: Color(0xFFE07B48),
    secondary: Color(0xFFA8B897),
    onSecondary: Color(0xFF421A0B),
    secondaryPressed: Color(0xFF8FA07D),
    text: Color(0xFF421A0B),
    textMuted: Color(0xFF7A5A4A),
    textSoft: Color(0xFF5C3B2E),
    softAccent: Color(0xFFFADDC5),
    outline: Color(0xFFD59A6A),
    swatch1: Color(0xFFFDF4EA),
    swatch2: Color(0xFFED8D5B),
    swatch3: Color(0xFFA8B897),
  );

  static const coastal = KinlyPalette(
    id: 'coastal',
    name: 'Coastal',
    background: Color(0xFFF5F8F6),
    surface: Color(0xFFFFFFFF),
    primary: Color(0xFF3A7176),
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF2F5C60),
    secondary: Color(0xFFD5AE83),
    onSecondary: Color(0xFF30474B),
    secondaryPressed: Color(0xFFC49A6C),
    text: Color(0xFF30474B),
    textMuted: Color(0xFF5A6E72),
    textSoft: Color(0xFF40595E),
    softAccent: Color(0xFFDCEEE9),
    outline: Color(0xFFB8CCC9),
    swatch1: Color(0xFFF5F8F6),
    swatch2: Color(0xFF3A7176),
    swatch3: Color(0xFFD5AE83),
  );

  static const sunshine = KinlyPalette(
    id: 'sunshine',
    name: 'Sunshine',
    background: Color(0xFFFFF9EC),
    surface: Color(0xFFFFFFFF),
    primary: Color(0xFFA55D30),
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF8B4D26),
    secondary: Color(0xFFE9C76E),
    onSecondary: Color(0xFF493C32),
    secondaryPressed: Color(0xFFD8B558),
    text: Color(0xFF493C32),
    textMuted: Color(0xFF7A6656),
    textSoft: Color(0xFF5E4D40),
    softAccent: Color(0xFFFBE7BD),
    outline: Color(0xFFD8B98A),
    swatch1: Color(0xFFFFF9EC),
    swatch2: Color(0xFFA55D30),
    swatch3: Color(0xFFE9C76E),
  );

  static const woodland = KinlyPalette(
    id: 'woodland',
    name: 'Woodland',
    background: Color(0xFFF6F7F0),
    surface: Color(0xFFFFFFFF),
    primary: Color(0xFF617C58),
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF4E6447),
    secondary: Color(0xFFB58C69),
    onSecondary: Color(0xFF1F291D),
    secondaryPressed: Color(0xFFA37B58),
    text: Color(0xFF354332),
    textMuted: Color(0xFF5D6B59),
    textSoft: Color(0xFF445340),
    softAccent: Color(0xFFDDE5D3),
    outline: Color(0xFFB7C2AD),
    swatch1: Color(0xFFF6F7F0),
    swatch2: Color(0xFF617C58),
    swatch3: Color(0xFFB58C69),
  );

  static const evening = KinlyPalette(
    id: 'evening',
    name: 'Evening',
    background: Color(0xFF303B4D),
    surface: Color(0xFF414D60),
    primary: Color(0xFF6B5A8C),
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF594A75),
    secondary: Color(0xFFD4B783),
    onSecondary: Color(0xFF303B4D),
    secondaryPressed: Color(0xFFC1A36F),
    text: Color(0xFFF6F2EC),
    textMuted: Color(0xFFC3CBD6),
    textSoft: Color(0xFFDDE2EA),
    softAccent: Color(0xFF4B435F),
    outline: Color(0xFF7D899C),
    swatch1: Color(0xFF303B4D),
    swatch2: Color(0xFF6B5A8C),
    swatch3: Color(0xFFD4B783),
    isDark: true,
  );

  static const all = <KinlyPalette>[
    classic,
    coastal,
    sunshine,
    woodland,
    evening,
  ];

  static KinlyPalette byId(String? id) {
    if (id == null || id.isEmpty) return classic;
    for (final p in all) {
      if (p.id == id) return p;
    }
    return classic;
  }
}