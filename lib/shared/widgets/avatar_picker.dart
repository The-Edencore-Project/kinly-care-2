import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';
import 'avatar_chip.dart';

class AvatarPicker extends StatelessWidget {
  final String selectedAvatarId;
  final ValueChanged<String> onSelected;

  const AvatarPicker({
    super.key,
    required this.selectedAvatarId,
    required this.onSelected,
  });

  static List<String> get avatarIds => List.generate(
        20,
        (i) => 'avatar_${(i + 1).toString().padLeft(2, '0')}',
      );

  @override
  Widget build(BuildContext context) {
    final ids = avatarIds;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: ids.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final id = ids[index];
        final selected = id == selectedAvatarId;

        return Semantics(
          button: true,
          selected: selected,
          label: 'Avatar ${index + 1}',
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => onSelected(id),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? KinlyColours.orangeSoft
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: AvatarChip(avatarId: id, size: 56),
              ),
            ),
          ),
        );
      },
    );
  }
}