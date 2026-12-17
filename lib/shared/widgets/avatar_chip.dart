import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';

class AvatarChip extends StatelessWidget {
  final String avatarId;
  final double size;
  final String? fallbackName;

  const AvatarChip({
    super.key,
    required this.avatarId,
    this.size = 44,
    this.fallbackName,
  });

  @override
  Widget build(BuildContext context) {
    final id = avatarId.trim();
    if (id.isEmpty) return _fallback();

    return ClipOval(
      child: Image.asset(
        'assets/avatars/$id.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      ),
    );
  }

  Widget _fallback() {
    final name = (fallbackName ?? '').trim();
    final initial = name.isEmpty ? '?' : name.substring(0, 1).toUpperCase();

    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: KinlyColours.peachSoft,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: ExcludeSemantics(
        child: Text(
          initial,
          style: TextStyle(
            fontSize: size * 0.4,
            fontWeight: FontWeight.w600,
            color: KinlyColours.brownWarm,
          ),
        ),
      ),
    );
  }
}