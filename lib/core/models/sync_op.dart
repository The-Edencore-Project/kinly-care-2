class SyncOp {
  final String opId;
  final String circleCode;
  final String entityType;
  final String entityId;
  final String action;
  final String payloadJson;
  final int createdAt;
  final int acknowledged;

  const SyncOp({
    required this.opId,
    required this.circleCode,
    required this.entityType,
    required this.entityId,
    required this.action,
    required this.payloadJson,
    required this.createdAt,
    this.acknowledged = 0,
  });

  Map<String, dynamic> toMap() => {
        'op_id': opId,
        'circle_code': circleCode,
        'entity_type': entityType,
        'entity_id': entityId,
        'action': action,
        'payload_json': payloadJson,
        'created_at': createdAt,
        'acknowledged': acknowledged,
      };

  factory SyncOp.fromMap(Map<String, dynamic> map) => SyncOp(
        opId: map['op_id'] as String,
        circleCode: map['circle_code'] as String,
        entityType: map['entity_type'] as String,
        entityId: map['entity_id'] as String,
        action: map['action'] as String,
        payloadJson: map['payload_json'] as String,
        createdAt: map['created_at'] as int,
        acknowledged: map['acknowledged'] as int? ?? 0,
      );
}