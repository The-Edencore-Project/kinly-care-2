import 'package:flutter/material.dart';

import '../../app/palette_scope.dart';
import '../../core/constants/dimensions.dart';
import '../../core/theme/kinly_palette.dart';

class PalettePickerSheet extends StatelessWidget {
  const PalettePickerSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PaletteScope.controllerOf(context);
    final selected = controller.palette;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        KinlyDimensions.horizontalPadding,
        KinlyDimensions.space4,
        KinlyDimensions.horizontalPadding,
        KinlyDimensions.space6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Change Colours',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: KinlyDimensions.space4),
          ...KinlyPalette.all.map(
            (palette) => Padding(
              padding: const EdgeInsets.only(bottom: KinlyDimensions.space2),
              child: _PaletteTile(
                palette: palette,
                selected: palette.id == selected.id,
                onTap: () => controller.select(palette.id),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaletteTile extends StatelessWidget {
  final KinlyPalette palette;
  final bool selected;
  final VoidCallback onTap;

  const _PaletteTile({
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(KinlyDimensions.radiusLg),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(KinlyDimensions.radiusLg),
            border: Border.all(
              color: selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline.withOpacity(0.4),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              _Swatch(color: palette.swatch1),
              const SizedBox(width: 6),
              _Swatch(color: palette.swatch2),
              const SizedBox(width: 6),
              _Swatch(color: palette.swatch3),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  palette.name,
                  style: theme.textTheme.bodyLarge,
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle,
                  color: theme.colorScheme.primary,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  final Color color;

  const _Swatch({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
        ),
      ),
    );
  }
}