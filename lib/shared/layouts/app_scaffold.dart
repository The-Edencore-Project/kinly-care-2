import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';
import '../../core/constants/dimensions.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;
  final bool padded;

  const AppScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.padded = true,
  });

  @override
  Widget build(BuildContext context) {
    final content = padded
        ? Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: KinlyDimensions.horizontalPadding,
            ),
            child: body,
          )
        : body;

    return Scaffold(
      backgroundColor: KinlyColours.creamBase,
      body: SafeArea(child: content),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}