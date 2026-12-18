class Peer {
  final String peerId;
  final String circleCode;
  final String? displayName;
  final String payloadJson;
  final int? lastSeenAt;

  const Peer({
    required this.peerId,
    required this.circleCode,
    this.displayName,
    required this.payloadJson,
    this.lastSeenAt,
  });

  Map<String, dynamic> toMap() => {
        'peer_id': peerId,
        'circle_code': circleCode,
        'display_name': displayName,
        'payload_json': payloadJson,
        'last_seen_at': lastSeenAt,
      };

  factory Peer.fromMap(Map<String, dynamic> map) => Peer(
        peerId: map['peer_id'] as String,
        circleCode: map['circle_code'] as String,
        displayName: map['display_name'] as String?,
        payloadJson: map['payload_json'] as String,
        lastSeenAt: map['last_seen_at'] as int?,
      );
}