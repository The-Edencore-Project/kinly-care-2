import 'package:flutter/material.dart';

import '../core/theme/kinly_palette.dart';

class PaletteController extends ChangeNotifier {
  KinlyPalette _palette = KinlyPalette.classic;

  KinlyPalette get palette => _palette;

  Future<void> load() async {
    // Classic only — palette switching retired.
    if (_palette.id != KinlyPalette.classic.id) {
      _palette = KinlyPalette.classic;
      notifyListeners();
    }
  }

  Future<void> select(String paletteId) async {
    // No-op: Classic only.
  }
}

class PaletteScope extends InheritedNotifier<PaletteController> {
  const PaletteScope({
    super.key,
    required PaletteController controller,
    required super.child,
  }) : super(notifier: controller);

  static PaletteController controllerOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<PaletteScope>();
    return scope!.notifier!;
  }

  static KinlyPalette paletteOf(BuildContext context) {
    return controllerOf(context).palette;
  }
}