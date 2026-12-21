import 'package:flutter/material.dart';

import '../../app/palette_scope.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = PaletteScope.paletteOf(context);

    return Center(
      child: SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 3,
          color: palette.primary,
        ),
      ),
    );
  }
}