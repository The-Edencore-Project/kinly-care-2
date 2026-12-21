import 'package:flutter/material.dart';

import '../../app/palette_scope.dart';
import '../../core/constants/dimensions.dart';
import '../../core/models/task.dart';
import '../../shared/widgets/avatar_chip.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_card.dart';

class TaskTile extends StatelessWidget {
  final KinlyTask task;
  final String? currentMemberId;
  final VoidCallback onClaim;
  final VoidCallback? onDone;
  final VoidCallback? onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.currentMemberId,
    required this.onClaim,
    this.onDone,
    this.onDelete,
  });

  bool get _isMine =>
      currentMemberId != null && task.claimedByMemberId == currentMemberId;

  bool get _canDelete =>
      !task.isClaimed &&
      currentMemberId != null &&
      task.createdByMemberId == currentMemberId;

  @override
  Widget build(BuildContext context) {
    final palette = PaletteScope.paletteOf(context);

    return KinlyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  task.text,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (_canDelete)
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline),
                  color: palette.textMuted,
                  tooltip: 'Delete',
                ),
            ],
          ),
          const SizedBox(height: KinlyDimensions.space2),
          if (!task.isClaimed)
            Row(
              children: [
                AvatarChip(
                  avatarId: task.createdByAvatar,
                  fallbackName: task.createdByName,
                  size: 20,
                ),
                const SizedBox(width: KinlyDimensions.space2),
                Expanded(
                  child: Text(
                    '${task.createdByName} added',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                KinlyButton(
                  label: 'I\'ll do this',
                  variant: KinlyButtonVariant.smallAction,
                  fullWidth: false,
                  onPressed: onClaim,
                ),
              ],
            )
          else
            Row(
              children: [
                AvatarChip(
                  avatarId: task.claimedByAvatar ?? task.createdByAvatar,
                  fallbackName: task.claimedByName,
                  size: 20,
                ),
                const SizedBox(width: KinlyDimensions.space2),
                Expanded(
                  child: Text(
                    'Taken by ${task.claimedByName ?? 'someone'}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                if (_isMine && onDone != null)
                  TextButton(
                    onPressed: onDone,
                    style: TextButton.styleFrom(
                      foregroundColor: palette.textMuted,
                    ),
                    child: const Text('Done'),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}