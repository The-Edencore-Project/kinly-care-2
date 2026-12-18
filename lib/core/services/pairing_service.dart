import 'dart:convert';
import 'dart:io';

import '../models/circle.dart';
import '../models/member.dart';
import '../models/peer.dart';
import 'db_extensions.dart';
import 'local_db_service.dart';

class PairingService {
  PairingService._();
  static final PairingService instance = PairingService._();

  static const _qrPrefix = 'KQR1:';

  String buildPayload({
    required Circle circle,
    required Member member,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final map = <String, dynamic>{
      'type': 'kinly_pair',
      'v': 1,
      'circle_code': circle.code,
      'circle_name': circle.name,
      'member_id': member.id,
      'display_name': member.displayName,
      'avatar_id': member.avatarId,
      'peer_id': member.id,
      'ts': now,
    };
    return jsonEncode(map);
  }

  String encodeForQr(String jsonPayload) {
    final compressed = gzip.encode(utf8.encode(jsonPayload));
    return '$_qrPrefix${base64Encode(compressed)}';
  }

  String decodeFromQr(String text) {
    final raw = text.trim();
    if (!raw.startsWith(_qrPrefix)) return raw;
    final b64 = raw.substring(_qrPrefix.length);
    final bytes = base64Decode(b64);
    return utf8.decode(gzip.decode(bytes));
  }

  Future<bool> savePayload(String text) async {
    try {
      final raw = decodeFromQr(text);
      if (raw.isEmpty) return false;
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return false;

      final type = decoded['type'] as String?;
      if (type == null) return false;
      final okType = type == 'kinly_pair' ||
          type == 'kinly_offer' ||
          type == 'kinly_answer';
      if (!okType) return false;

      final code = decoded['circle_code'] as String?;
      if (code == null || code.isEmpty) return false;

      final db = LocalDbService.instance;
      final now = DateTime.now().millisecondsSinceEpoch;

      final existingCircle = await db.getCircle(code);
      if (existingCircle == null) {
        final name = (decoded['circle_name'] as String?)?.trim();
        await db.upsertCircle(
          Circle(
            code: code,
            name: (name == null || name.isEmpty) ? 'Circle $code' : name,
            createdAt: now,
          ),
        );
      }

      final peerId = (decoded['peer_id'] as String?) ??
          (decoded['member_id'] as String?) ??
          '';
      if (peerId.isEmpty) return false;

      await db.upsertPeer(
        Peer(
          peerId: peerId,
          circleCode: code,
          displayName: decoded['display_name'] as String?,
          payloadJson: raw,
          lastSeenAt: now,
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}