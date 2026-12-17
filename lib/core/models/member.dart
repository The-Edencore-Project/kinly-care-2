class Member {
  final String id;
  final String circleCode;
  final String displayName;
  final String avatarId;
  final int createdAt;

  const Member({
    required this.id,
    required this.circleCode,
    required this.displayName,
    required this.avatarId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'circle_code': circleCode,
        'display_name': displayName,
        'avatar_id': avatarId,
        'created_at': createdAt,
      };

  factory Member.fromMap(Map<String, dynamic> map) => Member(
        id: map['id'] as String,
        circleCode: map['circle_code'] as String,
        displayName: map['display_name'] as String,
        avatarId: map['avatar_id'] as String,
        createdAt: map['created_at'] as int,
      );
}