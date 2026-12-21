import 'package:flutter/material.dart';

import '../../app/palette_scope.dart';

class EmptyState extends StatelessWidget {
  final String message;

  const EmptyState({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final palette = PaletteScope.paletteOf(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: palette.textMuted,
                height: 1.4,
              ),
        ),
      ),
    );
  }
}