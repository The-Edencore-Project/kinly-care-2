import 'package:flutter/material.dart';

import '../core/services/palette_service.dart';
import '../core/theme/kinly_palette.dart';

class PaletteController extends ChangeNotifier {
  KinlyPalette _palette = KinlyPalette.classic;

  KinlyPalette get palette => _palette;

  Future<void> load() async {
    final loaded = await PaletteService.instance.load();
    if (loaded.id != _palette.id) {
      _palette = loaded;
      notifyListeners();
    }
  }

  Future<void> select(String paletteId) async {
    final next = KinlyPalette.byId(paletteId);
    if (next.id == _palette.id) return;
    _palette = next;
    notifyListeners();
    await PaletteService.instance.save(next.id);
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