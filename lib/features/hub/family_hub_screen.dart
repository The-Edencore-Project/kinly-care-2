import 'package:flutter/material.dart';

import '../../app/palette_scope.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/dimensions.dart';
import '../../core/constants/interface_phrases.dart';
import '../../core/models/circle.dart';
import '../../core/models/member.dart';
import '../../core/models/task.dart';
import '../../core/services/local_db_service.dart';
import '../../core/services/task_service.dart';
import '../../shared/layouts/app_scaffold.dart';
import '../../shared/widgets/avatar_chip.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_card.dart';
import '../people/people_screen.dart';
import 'add_task_sheet.dart';
import 'history_sheet.dart';
import 'sync_sheet.dart';
import 'task_tile.dart';

enum HubView { today, thisWeek }

class FamilyHubScreen extends StatefulWidget {
  final String circleCode;
  final String? currentMemberId;

  const FamilyHubScreen({
    super.key,
    required this.circleCode,
    this.currentMemberId,
  });

  @override
  State<FamilyHubScreen> createState() => _FamilyHubScreenState();
}

class _FamilyHubScreenState extends State<FamilyHubScreen> {
  final _db = LocalDbService.instance;
  Circle? _circle;
  List<KinlyTask> _active = const [];
  List<KinlyTask> _doneThisWeek = const [];
  Member? _current;
  HubView _view = HubView.today;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final circle = await _db.getCircle(widget.circleCode);
    final members = await _db.getMembers(widget.circleCode);
    final active = await _db.getActiveTasks(widget.circleCode);
    final weekAgo = DateTime.now()
        .subtract(const Duration(days: 7))
        .millisecondsSinceEpoch;
    final done = await _db.getDoneTasksSince(widget.circleCode, weekAgo);

    Member? current;
    if (widget.currentMemberId != null) {
      for (final m in members) {
        if (m.id == widget.currentMemberId) {
          current = m;
          break;
        }
      }
    }
    current ??= members.isNotEmpty ? members.last : null;

    if (!mounted) return;
    setState(() {
      _circle = circle;
      _current = current;
      _active = active;
      _doneThisWeek = done;
    });
  }

  Future<void> _openAdd() async {
    final member = _current;
    if (member == null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddTaskSheet(creator: member),
    );
    await _load();
  }

  Future<void> _openHistory() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => HistorySheet(circleCode: widget.circleCode),
    );
  }

  Future<void> _openSync() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => SyncSheet(circleCode: widget.circleCode),
    );
    await _load();
  }

  Future<void> _claim(KinlyTask task) async {
    final member = _current;
    if (member == null) return;
    await TaskService.instance.claimTask(task: task, claimer: member);
    await _load();
  }

  Future<void> _done(KinlyTask task) async {
    final member = _current;
    if (member == null) return;
    await TaskService.instance.markDone(task: task, claimer: member);
    await _load();
  }

  Future<void> _delete(KinlyTask task) async {
    final member = _current;
    if (member == null) return;
    await TaskService.instance.deleteUnclaimed(task: task, creator: member);
    await _load();
  }

  String _dateLine() {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    const days = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday',
      'Saturday', 'Sunday',
    ];
    final now = DateTime.now();
    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final circleName = _circle?.name ?? widget.circleCode;
    final isWeek = _view == HubView.thisWeek;
    final palette = PaletteScope.paletteOf(context);

    return AppScaffold(
      body: ListView(
        padding: const EdgeInsets.only(
          top: KinlyDimensions.space4,
          bottom: KinlyDimensions.space8,
        ),
        children: [
          Row(
            children: [
              if (_current != null)
                AvatarChip(
                  avatarId: _current!.avatarId,
                  fallbackName: _current!.displayName,
                  size: 40,
                ),
              const SizedBox(width: KinlyDimensions.space3),
              Expanded(
                child: Text(
                  circleName,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: KinlyDimensions.space2),
          Text(_dateLine(), style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: KinlyDimensions.space1),
          Text(
            InterfacePhrases.hubGentleLine,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: KinlyDimensions.space4),
          Row(
            children: [
              _ViewPill(
                label: 'Today',
                selected: !isWeek,
                onTap: () => setState(() => _view = HubView.today),
              ),
              const SizedBox(width: KinlyDimensions.space2),
              _ViewPill(
                label: 'This Week',
                selected: isWeek,
                onTap: () => setState(() => _view = HubView.thisWeek),
              ),
              const Spacer(),
              TextButton(
                onPressed: _openSync,
                style: TextButton.styleFrom(
                  foregroundColor: palette.textMuted,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  minimumSize: const Size(0, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Share Update'),
              ),
              TextButton(
                onPressed: _openHistory,
                style: TextButton.styleFrom(
                  foregroundColor: palette.textMuted,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  minimumSize: const Size(0, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('History'),
              ),
            ],
          ),
          const SizedBox(height: KinlyDimensions.space4),
          KinlyCard(
            onTap: _openAdd,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    KinlyStrings.addTaskPrompt,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Icon(Icons.add, color: palette.textMuted),
              ],
            ),
          ),
          const SizedBox(height: KinlyDimensions.space4),
          if (_active.isEmpty)
            const EmptyState(message: KinlyStrings.emptyHub)
          else
            ..._active.map(
              (task) => Padding(
                padding: const EdgeInsets.only(
                  bottom: KinlyDimensions.space3,
                ),
                child: TaskTile(
                  task: task,
                  currentMemberId: _current?.id,
                  onClaim: () => _claim(task),
                  onDone: () => _done(task),
                  onDelete: () => _delete(task),
                ),
              ),
            ),
          if (isWeek && _doneThisWeek.isNotEmpty) ...[
            const SizedBox(height: KinlyDimensions.space4),
            Text(
              'Done this week',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: KinlyDimensions.space2),
            ..._doneThisWeek.map(
              (task) => Padding(
                padding: const EdgeInsets.only(
                  bottom: KinlyDimensions.space2,
                ),
                child: Text(
                  '${task.text} — Done by ${task.claimedByName ?? 'someone'}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            KinlyDimensions.horizontalPadding,
            0,
            KinlyDimensions.horizontalPadding,
            KinlyDimensions.space4,
          ),
          child: KinlyButton(
            label: KinlyStrings.people,
            variant: KinlyButtonVariant.secondary,
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PeopleScreen(
                    circleCode: widget.circleCode,
                    currentMemberId: _current?.id,
                  ),
                ),
              );
              await _load();
            },
          ),
        ),
      ),
    );
  }
}

class _ViewPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ViewPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = PaletteScope.paletteOf(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? palette.softAccent : palette.surface,
          borderRadius: BorderRadius.circular(KinlyDimensions.radiusPill),
          border: Border.all(
            color: selected ? palette.primary : palette.outline,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
        ),
      ),
    );
  }
}