import 'local_db_service.dart';

class SyncService {
  SyncService._();
  static final SyncService instance = SyncService._();

  Future<int> pendingCount(String circleCode) async {
    final ops = await LocalDbService.instance.getPendingOps(circleCode);
    return ops.length;
  }

  Future<void> acknowledgeAll(String circleCode) async {
    final ops = await LocalDbService.instance.getPendingOps(circleCode);
    if (ops.isEmpty) return;
    await LocalDbService.instance.markOpsAcknowledged(
      ops.map((e) => e.opId).toList(),
    );
  }
}