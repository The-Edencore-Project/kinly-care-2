import 'package:shared_preferences/shared_preferences.dart';

import '../theme/kinly_palette.dart';

class PaletteService {
  PaletteService._();
  static final PaletteService instance = PaletteService._();

  static const _key = 'kinly_palette_id';

  Future<KinlyPalette> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    return KinlyPalette.byId(saved);
  }

  Future<void> save(String paletteId) async {
    final prefs = await SharedPreferences.getInstance();
    final safe = KinlyPalette.byId(paletteId).id;
    await prefs.setString(_key, safe);
  }
}