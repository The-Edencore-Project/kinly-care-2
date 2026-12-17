class KinlyActivity {
  final String id;
  final String opId;
  final String circleCode;
  final String memberId;
  final String memberName;
  final String memberAvatar;
  final String action;
  final String? taskId;
  final String? taskText;
  final int timestamp;

  const KinlyActivity({
    required this.id,
    required this.opId,
    required this.circleCode,
    required this.memberId,
    required this.memberName,
    required this.memberAvatar,
    required this.action,
    this.taskId,
    this.taskText,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'op_id': opId,
        'circle_code': circleCode,
        'member_id': memberId,
        'member_name': memberName,
        'member_avatar': memberAvatar,
        'action': action,
        'task_id': taskId,
        'task_text': taskText,
        'timestamp': timestamp,
      };

  factory KinlyActivity.fromMap(Map<String, dynamic> map) => KinlyActivity(
        id: map['id'] as String,
        opId: map['op_id'] as String,
        circleCode: map['circle_code'] as String,
        memberId: map['member_id'] as String,
        memberName: map['member_name'] as String,
        memberAvatar: map['member_avatar'] as String,
        action: map['action'] as String,
        taskId: map['task_id'] as String?,
        taskText: map['task_text'] as String?,
        timestamp: map['timestamp'] as int,
      );
}