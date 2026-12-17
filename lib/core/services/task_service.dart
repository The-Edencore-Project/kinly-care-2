import 'package:uuid/uuid.dart';

import '../models/activity.dart';
import '../models/member.dart';
import '../models/sync_op.dart';
import '../models/task.dart';
import 'local_db_service.dart';

class TaskService {
  TaskService._();
  static final TaskService instance = TaskService._();

  final _uuid = const Uuid();
  final _db = LocalDbService.instance;

  Future<void> _logAndQueue({
    required String circleCode,
    required Member member,
    required String action,
    KinlyTask? task,
    required String entityType,
    required String entityId,
    required String opAction,
    required Map<String, dynamic> payload,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final opId = _uuid.v4();

    await _db.insertActivity(
      KinlyActivity(
        id: _uuid.v4(),
        opId: opId,
        circleCode: circleCode,
        memberId: member.id,
        memberName: member.displayName,
        memberAvatar: member.avatarId,
        action: action,
        taskId: task?.id,
        taskText: task?.text,
        timestamp: now,
      ),
    );

    await _db.enqueueOp(
      SyncOp(
        opId: opId,
        circleCode: circleCode,
        entityType: entityType,
        entityId: entityId,
        action: opAction,
        payloadJson: _encode(payload),
        createdAt: now,
      ),
    );
  }

  String _encode(Map<String, dynamic> payload) {
    final entries = payload.entries
        .map((e) => '"${e.key}":${_jsonValue(e.value)}')
        .join(',');
    return '{$entries}';
  }

  String _jsonValue(Object? v) {
    if (v == null) return 'null';
    if (v is num || v is bool) return '$v';
    final s = v.toString().replaceAll('\\', '\\\\').replaceAll('"', '\\"');
    return '"$s"';
  }

  Future<KinlyTask> addTask({
    required String circleCode,
    required String text,
    required Member creator,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final task = KinlyTask(
      id: _uuid.v4(),
      circleCode: circleCode,
      text: text.trim(),
      createdByMemberId: creator.id,
      createdByName: creator.displayName,
      createdByAvatar: creator.avatarId,
      createdAt: now,
    );
    await _db.insertTask(task);
    await _logAndQueue(
      circleCode: circleCode,
      member: creator,
      action: 'task_created',
      task: task,
      entityType: 'task',
      entityId: task.id,
      opAction: 'create',
      payload: task.toMap(),
    );
    return task;
  }

  Future<KinlyTask> claimTask({
    required KinlyTask task,
    required Member claimer,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final updated = task.copyWith(
      claimedByMemberId: claimer.id,
      claimedByName: claimer.displayName,
      claimedByAvatar: claimer.avatarId,
      claimedAt: now,
    );
    await _db.updateTask(updated);
    await _logAndQueue(
      circleCode: task.circleCode,
      member: claimer,
      action: 'task_claimed',
      task: updated,
      entityType: 'task',
      entityId: updated.id,
      opAction: 'update',
      payload: updated.toMap(),
    );
    return updated;
  }

  Future<KinlyTask> markDone({
    required KinlyTask task,
    required Member claimer,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final updated = task.copyWith(doneAt: now);
    await _db.updateTask(updated);
    await _logAndQueue(
      circleCode: task.circleCode,
      member: claimer,
      action: 'task_done',
      task: updated,
      entityType: 'task',
      entityId: updated.id,
      opAction: 'update',
      payload: updated.toMap(),
    );
    return updated;
  }

  Future<void> deleteUnclaimed({
    required KinlyTask task,
    required Member creator,
  }) async {
    if (task.isClaimed || task.isDone) return;
    if (task.createdByMemberId != creator.id) return;
    await _db.deleteTask(task.id);
    await _logAndQueue(
      circleCode: task.circleCode,
      member: creator,
      action: 'task_deleted',
      task: task,
      entityType: 'task',
      entityId: task.id,
      opAction: 'delete',
      payload: task.toMap(),
    );
  }
}