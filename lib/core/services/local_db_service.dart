import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../models/activity.dart';
import '../models/circle.dart';
import '../models/member.dart';
import '../models/sync_op.dart';
import '../models/task.dart';

class LocalDbService {
  LocalDbService._();
  static final LocalDbService instance = LocalDbService._();

  static const _dbName = 'kinly_care.db';
  static const _dbVersion = 1;
  static const _activeCircleKey = 'active_circle_code';

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, _dbName);
    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
    return _db!;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE circles (
        code TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE members (
        id TEXT PRIMARY KEY,
        circle_code TEXT NOT NULL,
        display_name TEXT NOT NULL,
        avatar_id TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE tasks (
        id TEXT PRIMARY KEY,
        circle_code TEXT NOT NULL,
        text TEXT NOT NULL,
        created_by_member_id TEXT NOT NULL,
        created_by_name TEXT NOT NULL,
        created_by_avatar TEXT NOT NULL,
        claimed_by_member_id TEXT,
        claimed_by_name TEXT,
        claimed_by_avatar TEXT,
        created_at INTEGER NOT NULL,
        claimed_at INTEGER,
        done_at INTEGER
      )
    ''');
    await db.execute('''
      CREATE TABLE activity (
        id TEXT PRIMARY KEY,
        op_id TEXT UNIQUE NOT NULL,
        circle_code TEXT NOT NULL,
        member_id TEXT NOT NULL,
        member_name TEXT NOT NULL,
        member_avatar TEXT NOT NULL,
        action TEXT NOT NULL,
        task_id TEXT,
        task_text TEXT,
        timestamp INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE sync_ops (
        op_id TEXT PRIMARY KEY,
        circle_code TEXT NOT NULL,
        entity_type TEXT NOT NULL,
        entity_id TEXT NOT NULL,
        action TEXT NOT NULL,
        payload_json TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        acknowledged INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE peers (
        peer_id TEXT PRIMARY KEY,
        circle_code TEXT NOT NULL,
        display_name TEXT,
        payload_json TEXT NOT NULL,
        last_seen_at INTEGER
      )
    ''');
  }

  Future<void> setActiveCircleCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_activeCircleKey, code);
  }

  Future<String?> getActiveCircleCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_activeCircleKey);
  }

  Future<void> clearActiveCircleCode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_activeCircleKey);
  }

  Future<void> upsertCircle(Circle circle) async {
    final d = await db;
    await d.insert(
      'circles',
      circle.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Circle?> getCircle(String code) async {
    final d = await db;
    final rows = await d.query('circles', where: 'code = ?', whereArgs: [code]);
    if (rows.isEmpty) return null;
    return Circle.fromMap(rows.first);
  }

  Future<List<Circle>> getAllCircles() async {
    final d = await db;
    final rows = await d.query('circles', orderBy: 'created_at DESC');
    return rows.map(Circle.fromMap).toList();
  }

  Future<void> insertMember(Member member) async {
    final d = await db;
    await d.insert(
      'members',
      member.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateMember(Member member) async {
    final d = await db;
    await d.update(
      'members',
      member.toMap(),
      where: 'id = ?',
      whereArgs: [member.id],
    );
  }

  Future<List<Member>> getMembers(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'members',
      where: 'circle_code = ?',
      whereArgs: [circleCode],
      orderBy: 'created_at ASC',
    );
    return rows.map(Member.fromMap).toList();
  }

  Future<void> deleteMember(String memberId) async {
    final d = await db;
    await d.delete('members', where: 'id = ?', whereArgs: [memberId]);
  }

  Future<void> insertTask(KinlyTask task) async {
    final d = await db;
    await d.insert(
      'tasks',
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateTask(KinlyTask task) async {
    final d = await db;
    await d.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<List<KinlyTask>> getActiveTasks(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'tasks',
      where: 'circle_code = ? AND done_at IS NULL',
      whereArgs: [circleCode],
      orderBy: 'created_at DESC',
    );
    return rows.map(KinlyTask.fromMap).toList();
  }

  Future<List<KinlyTask>> getDoneTasksSince(
    String circleCode,
    int sinceMillis,
  ) async {
    final d = await db;
    final rows = await d.query(
      'tasks',
      where: 'circle_code = ? AND done_at IS NOT NULL AND done_at >= ?',
      whereArgs: [circleCode, sinceMillis],
      orderBy: 'done_at DESC',
    );
    return rows.map(KinlyTask.fromMap).toList();
  }

  Future<List<KinlyTask>> getAllDoneTasks(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'tasks',
      where: 'circle_code = ? AND done_at IS NOT NULL',
      whereArgs: [circleCode],
      orderBy: 'done_at DESC',
    );
    return rows.map(KinlyTask.fromMap).toList();
  }

  Future<void> deleteTask(String taskId) async {
    final d = await db;
    await d.delete('tasks', where: 'id = ?', whereArgs: [taskId]);
  }

  Future<void> insertActivity(KinlyActivity activity) async {
    final d = await db;
    await d.insert(
      'activity',
      activity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<List<KinlyActivity>> getActivity(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'activity',
      where: 'circle_code = ?',
      whereArgs: [circleCode],
      orderBy: 'timestamp DESC',
    );
    return rows.map(KinlyActivity.fromMap).toList();
  }

  Future<void> enqueueOp(SyncOp op) async {
    final d = await db;
    await d.insert(
      'sync_ops',
      op.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<List<SyncOp>> getPendingOps(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'sync_ops',
      where: 'circle_code = ? AND acknowledged = 0',
      whereArgs: [circleCode],
      orderBy: 'created_at ASC',
    );
    return rows.map(SyncOp.fromMap).toList();
  }

  Future<void> markOpsAcknowledged(List<String> opIds) async {
    if (opIds.isEmpty) return;
    final d = await db;
    final placeholders = List.filled(opIds.length, '?').join(',');
    await d.update(
      'sync_ops',
      {'acknowledged': 1},
      where: 'op_id IN ($placeholders)',
      whereArgs: opIds,
    );
  }
}