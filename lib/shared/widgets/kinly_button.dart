import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';

enum KinlyButtonVariant { primary, secondary, outlined, smallAction }

class KinlyButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final KinlyButtonVariant variant;
  final bool fullWidth;

  const KinlyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = KinlyButtonVariant.primary,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    final height = variant == KinlyButtonVariant.smallAction ? 36.0 : 56.0;
    final textStyle = TextStyle(
      fontSize: variant == KinlyButtonVariant.smallAction ? 14 : 16,
      fontWeight: FontWeight.w600,
    );

    late final Widget button;

    switch (variant) {
      case KinlyButtonVariant.primary:
        button = FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: KinlyColours.orangeSoft,
            foregroundColor: KinlyColours.white,
            minimumSize: Size(0, height),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shape: const StadiumBorder(),
            textStyle: textStyle,
          ),
          child: Text(label),
        );
        break;

      case KinlyButtonVariant.secondary:
        button = FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: KinlyColours.sage,
            foregroundColor: KinlyColours.white,
            minimumSize: Size(0, height),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shape: const StadiumBorder(),
            textStyle: textStyle,
          ),
          child: Text(label),
        );
        break;

      case KinlyButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: KinlyColours.brownWarm,
            side: const BorderSide(color: KinlyColours.outlineWarm),
            minimumSize: Size(0, height),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shape: const StadiumBorder(),
            textStyle: textStyle,
          ),
          child: Text(label),
        );
        break;

      case KinlyButtonVariant.smallAction:
        button = FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: KinlyColours.orangeSoft,
            foregroundColor: KinlyColours.white,
            minimumSize: Size(0, height),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shape: const StadiumBorder(),
            textStyle: textStyle,
          ),
          child: Text(label),
        );
        break;
    }

    if (!fullWidth) {
      return SizedBox(height: height, child: button);
    }

    return SizedBox(
      width: double.infinity,
      height: height,
      child: button,
    );
  }
}