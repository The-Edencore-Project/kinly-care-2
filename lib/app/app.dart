import 'package:flutter/material.dart';

import '../core/services/local_db_service.dart';
import '../core/theme/kinly_palette.dart';
import '../features/hub/family_hub_screen.dart';
import '../features/welcome/welcome_screen.dart';
import 'palette_scope.dart';
import 'theme.dart';

class KinlyApp extends StatefulWidget {
  const KinlyApp({super.key});

  @override
  State<KinlyApp> createState() => _KinlyAppState();
}

class _KinlyAppState extends State<KinlyApp> {
  final _paletteController = PaletteController();

  @override
  void initState() {
    super.initState();
    _paletteController.load();
  }

  @override
  void dispose() {
    _paletteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _paletteController,
      builder: (context, _) {
        final palette = _paletteController.palette;
        return PaletteScope(
          controller: _paletteController,
          child: MaterialApp(
            title: 'Kinly Care',
            debugShowCheckedModeBanner: false,
            theme: buildKinlyTheme(palette),
            home: const _RootDecider(),
          ),
        );
      },
    );
  }
}

class _RootDecider extends StatelessWidget {
  const _RootDecider();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: LocalDbService.instance.getActiveCircleCode(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: KinlyPalette.classic.background,
            body: const SizedBox.shrink(),
          );
        }
        if (snapshot.hasError) {
          return const WelcomeScreen();
        }
        final code = snapshot.data;
        if (code == null || code.isEmpty) {
          return const WelcomeScreen();
        }
        return FamilyHubScreen(circleCode: code);
      },
    );
  }
}
