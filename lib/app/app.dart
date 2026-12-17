import 'package:flutter/material.dart';

import '../core/constants/colours.dart';
import '../core/services/local_db_service.dart';
import '../features/hub/family_hub_screen.dart';
import '../features/welcome/welcome_screen.dart';
import 'theme.dart';

class KinlyApp extends StatelessWidget {
  const KinlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kinly Care',
      debugShowCheckedModeBanner: false,
      theme: buildKinlyTheme(),
      home: const _RootDecider(),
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
          return const Scaffold(
            backgroundColor: KinlyColours.creamBase,
            body: SizedBox.shrink(),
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