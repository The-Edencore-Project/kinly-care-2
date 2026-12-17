class KinlyTask {
  final String id;
  final String circleCode;
  final String text;
  final String createdByMemberId;
  final String createdByName;
  final String createdByAvatar;
  final String? claimedByMemberId;
  final String? claimedByName;
  final String? claimedByAvatar;
  final int createdAt;
  final int? claimedAt;
  final int? doneAt;

  const KinlyTask({
    required this.id,
    required this.circleCode,
    required this.text,
    required this.createdByMemberId,
    required this.createdByName,
    required this.createdByAvatar,
    this.claimedByMemberId,
    this.claimedByName,
    this.claimedByAvatar,
    required this.createdAt,
    this.claimedAt,
    this.doneAt,
  });

  bool get isClaimed => claimedByMemberId != null;
  bool get isDone => doneAt != null;

  KinlyTask copyWith({
    String? claimedByMemberId,
    String? claimedByName,
    String? claimedByAvatar,
    int? claimedAt,
    int? doneAt,
  }) {
    return KinlyTask(
      id: id,
      circleCode: circleCode,
      text: text,
      createdByMemberId: createdByMemberId,
      createdByName: createdByName,
      createdByAvatar: createdByAvatar,
      claimedByMemberId: claimedByMemberId ?? this.claimedByMemberId,
      claimedByName: claimedByName ?? this.claimedByName,
      claimedByAvatar: claimedByAvatar ?? this.claimedByAvatar,
      createdAt: createdAt,
      claimedAt: claimedAt ?? this.claimedAt,
      doneAt: doneAt ?? this.doneAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'circle_code': circleCode,
        'text': text,
        'created_by_member_id': createdByMemberId,
        'created_by_name': createdByName,
        'created_by_avatar': createdByAvatar,
        'claimed_by_member_id': claimedByMemberId,
        'claimed_by_name': claimedByName,
        'claimed_by_avatar': claimedByAvatar,
        'created_at': createdAt,
        'claimed_at': claimedAt,
        'done_at': doneAt,
      };

  factory KinlyTask.fromMap(Map<String, dynamic> map) => KinlyTask(
        id: map['id'] as String,
        circleCode: map['circle_code'] as String,
        text: map['text'] as String,
        createdByMemberId: map['created_by_member_id'] as String,
        createdByName: map['created_by_name'] as String,
        createdByAvatar: map['created_by_avatar'] as String,
        claimedByMemberId: map['claimed_by_member_id'] as String?,
        claimedByName: map['claimed_by_name'] as String?,
        claimedByAvatar: map['claimed_by_avatar'] as String?,
        createdAt: map['created_at'] as int,
        claimedAt: map['claimed_at'] as int?,
        doneAt: map['done_at'] as int?,
      );
}