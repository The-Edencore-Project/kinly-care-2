import 'package:sqflite/sqflite.dart';

import '../models/peer.dart';
import '../models/task.dart';
import 'local_db_service.dart';

extension KinlyDbExt on LocalDbService {
  Future<void> upsertPeer(Peer peer) async {
    final d = await db;
    await d.insert(
      'peers',
      peer.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Peer>> getPeers(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'peers',
      where: 'circle_code = ?',
      whereArgs: [circleCode],
      orderBy: 'last_seen_at DESC',
    );
    return rows.map(Peer.fromMap).toList();
  }

  Future<KinlyTask?> getTaskById(String id) async {
    final d = await db;
    final rows = await d.query('tasks', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return KinlyTask.fromMap(rows.first);
  }

  Future<List<KinlyTask>> getAllTasks(String circleCode) async {
    final d = await db;
    final rows = await d.query(
      'tasks',
      where: 'circle_code = ?',
      whereArgs: [circleCode],
      orderBy: 'created_at DESC',
    );
    return rows.map(KinlyTask.fromMap).toList();
  }
}