import 'dart:math';

import 'package:uuid/uuid.dart';

import '../models/circle.dart';
import '../models/member.dart';
import 'local_db_service.dart';

class InviteCodeService {
  InviteCodeService._();
  static final InviteCodeService instance = InviteCodeService._();

  final _rng = Random.secure();
  final _uuid = const Uuid();

  String _randomSixDigits() {
    final n = 100000 + _rng.nextInt(900000);
    return n.toString();
  }

  Future<Circle> createCircle({
    required String circleName,
    required String displayName,
    required String avatarId,
  }) async {
    final db = LocalDbService.instance;
    final now = DateTime.now().millisecondsSinceEpoch;
    final code = _randomSixDigits();

    final circle = Circle(
      code: code,
      name: circleName.trim(),
      createdAt: now,
    );
    await db.upsertCircle(circle);

    final member = Member(
      id: _uuid.v4(),
      circleCode: code,
      displayName: displayName.trim(),
      avatarId: avatarId,
      createdAt: now,
    );
    await db.insertMember(member);
    await db.setActiveCircleCode(code);

    return circle;
  }

  Future<Member> joinCircle({
    required String code,
    required String displayName,
    required String avatarId,
  }) async {
    final db = LocalDbService.instance;
    final now = DateTime.now().millisecondsSinceEpoch;
    final cleanCode = code.trim();

    var circle = await db.getCircle(cleanCode);
    if (circle == null) {
      circle = Circle(
        code: cleanCode,
        name: 'Circle $cleanCode',
        createdAt: now,
      );
      await db.upsertCircle(circle);
    }

    final member = Member(
      id: _uuid.v4(),
      circleCode: cleanCode,
      displayName: displayName.trim(),
      avatarId: avatarId,
      createdAt: now,
    );
    await db.insertMember(member);
    await db.setActiveCircleCode(cleanCode);

    return member;
  }

  Future<void> leaveCircle({
    required String circleCode,
    required String memberId,
  }) async {
    final db = LocalDbService.instance;
    await db.deleteMember(memberId);
    await db.clearActiveCircleCode();
  }
}