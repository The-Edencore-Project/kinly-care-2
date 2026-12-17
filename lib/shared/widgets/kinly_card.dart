import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';
import '../../core/constants/dimensions.dart';

class KinlyCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const KinlyCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: KinlyColours.surface,
        borderRadius: BorderRadius.circular(KinlyDimensions.radiusLg),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14421A0B),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) return content;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: content,
    );
  }
}