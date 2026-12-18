import 'dart:convert';

import '../models/activity.dart';
import '../models/circle.dart';
import '../models/member.dart';
import '../models/task.dart';
import 'db_extensions.dart';
import 'local_db_service.dart';

class ExportImportService {
  ExportImportService._();
  static final ExportImportService instance = ExportImportService._();

  Future<String> exportBundle(String circleCode) async {
    final db = LocalDbService.instance;
    final circle = await db.getCircle(circleCode);
    final members = await db.getMembers(circleCode);
    final tasks = await db.getAllTasks(circleCode);
    final activity = await db.getActivity(circleCode);

    final deletedIds = activity
        .where((a) => a.action == 'task_deleted' && a.taskId != null)
        .map((a) => a.taskId!)
        .toSet()
        .toList();

    final map = <String, dynamic>{
      'type': 'kinly_bundle',
      'v': 1,
      'circle_code': circleCode,
      'exported_at': DateTime.now().millisecondsSinceEpoch,
      'circle': circle?.toMap(),
      'members': members.map((m) => m.toMap()).toList(),
      'tasks': tasks.map((t) => t.toMap()).toList(),
      'activity': activity.map((a) => a.toMap()).toList(),
      'deleted_task_ids': deletedIds,
    };
    return jsonEncode(map);
  }

  Future<int> importBundle(String text) async {
    final raw = text.trim();
    if (raw.isEmpty) return 0;
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Not a Kinly bundle');
    }
    if (decoded['type'] != 'kinly_bundle') {
      throw const FormatException('Not a Kinly bundle');
    }
    final code = decoded['circle_code'] as String?;
    if (code == null || code.isEmpty) {
      throw const FormatException('Missing circle code');
    }

    final db = LocalDbService.instance;
    final circleMap = decoded['circle'];
    if (circleMap is Map<String, dynamic>) {
      await db.upsertCircle(Circle.fromMap(circleMap));
    }

    final membersRaw = decoded['members'];
    if (membersRaw is List) {
      for (final item in membersRaw) {
        if (item is Map<String, dynamic>) {
          await db.insertMember(Member.fromMap(item));
        }
      }
    }

    final deletedRaw = decoded['deleted_task_ids'];
    if (deletedRaw is List) {
      for (final item in deletedRaw) {
        if (item is String && item.isNotEmpty) {
          final local = await db.getTaskById(item);
          if (local != null && !local.isClaimed) {
            await db.deleteTask(item);
          }
        }
      }
    }

    int merged = 0;
    final tasksRaw = decoded['tasks'];
    if (tasksRaw is List) {
      for (final item in tasksRaw) {
        if (item is! Map<String, dynamic>) continue;
        final remote = KinlyTask.fromMap(item);
        final local = await db.getTaskById(remote.id);

        if (local == null) {
          await db.insertTask(remote);
          merged++;
          continue;
        }

        if (local.isDone) continue;

        if (remote.isDone) {
          if (remote.claimedByMemberId != null &&
              remote.claimedByMemberId == local.claimedByMemberId) {
            await db.updateTask(remote);
            merged++;
          }
          continue;
        }

        if (!local.isClaimed && remote.isClaimed) {
          await db.updateTask(remote);
          merged++;
        } else if (local.isClaimed && remote.isClaimed) {
          final localAt = local.claimedAt ?? 0;
          final remoteAt = remote.claimedAt ?? 0;
          if (remoteAt > 0 && (localAt == 0 || remoteAt < localAt)) {
            await db.updateTask(remote);
            merged++;
          }
        }
      }
    }

    final activityRaw = decoded['activity'];
    if (activityRaw is List) {
      for (final item in activityRaw) {
        if (item is Map<String, dynamic>) {
          await db.insertActivity(KinlyActivity.fromMap(item));
        }
      }
    }

    return merged;
  }
}