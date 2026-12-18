import 'dart:async';
import 'dart:convert';

import 'package:flutter_webrtc/flutter_webrtc.dart';

class KinlyWebRtcService {
  KinlyWebRtcService._();
  static final KinlyWebRtcService instance = KinlyWebRtcService._();

  static const _iceServers = <Map<String, dynamic>>[
    {'urls': 'stun:stun.l.google.com:19302'},
  ];

  RTCPeerConnection? _pc;
  RTCDataChannel? _dc;
  void Function(String message)? _onMessage;
  void Function()? _onOpen;

  Future<String> createOffer({
    required String circleCode,
    required String memberId,
    String? displayName,
    required void Function(String) onMessage,
    required void Function() onOpen,
  }) async {
    await close();
    _onMessage = onMessage;
    _onOpen = onOpen;

    final pc = await createPeerConnection({'iceServers': _iceServers});
    _pc = pc;

    final dc = await pc.createDataChannel(
      'kinly',
      RTCDataChannelInit()..ordered = true,
    );
    _bindChannel(dc);

    final offer = await pc.createOffer();
    await pc.setLocalDescription(offer);
    await _waitIce(pc);

    final local = await pc.getLocalDescription();
    final sdp = local?.sdp ?? offer.sdp ?? '';
    return jsonEncode({
      'type': 'kinly_offer',
      'v': 1,
      'circle_code': circleCode,
      'member_id': memberId,
      'display_name': displayName,
      'sdp': sdp,
    });
  }

  Future<String> acceptOffer({
    required String offerJson,
    required String circleCode,
    required String memberId,
    String? displayName,
    required void Function(String) onMessage,
    required void Function() onOpen,
  }) async {
    final map = jsonDecode(offerJson) as Map<String, dynamic>;
    final sdp = map['sdp'] as String? ?? '';
    if (sdp.isEmpty) throw const FormatException('Missing SDP');

    await close();
    _onMessage = onMessage;
    _onOpen = onOpen;

    final pc = await createPeerConnection({'iceServers': _iceServers});
    _pc = pc;
    pc.onDataChannel = _bindChannel;

    await pc.setRemoteDescription(RTCSessionDescription(sdp, 'offer'));
    final answer = await pc.createAnswer();
    await pc.setLocalDescription(answer);
    await _waitIce(pc);

    final local = await pc.getLocalDescription();
    final answerSdp = local?.sdp ?? answer.sdp ?? '';
    return jsonEncode({
      'type': 'kinly_answer',
      'v': 1,
      'circle_code': circleCode,
      'member_id': memberId,
      'display_name': displayName,
      'sdp': answerSdp,
    });
  }

  Future<void> acceptAnswer(String answerJson) async {
    final pc = _pc;
    if (pc == null) throw StateError('No active offer');
    final map = jsonDecode(answerJson) as Map<String, dynamic>;
    final sdp = map['sdp'] as String? ?? '';
    if (sdp.isEmpty) throw const FormatException('Missing SDP');
    await pc.setRemoteDescription(RTCSessionDescription(sdp, 'answer'));
  }

  void _bindChannel(RTCDataChannel dc) {
    _dc = dc;
    dc.onDataChannelState = (state) {
      if (state == RTCDataChannelState.RTCDataChannelOpen) {
        _onOpen?.call();
      }
    };
    dc.onMessage = (msg) {
      _onMessage?.call(msg.text);
    };
  }

  void send(String text) {
    final dc = _dc;
    if (dc == null) return;
    dc.send(RTCDataChannelMessage(text));
  }

  Future<void> _waitIce(RTCPeerConnection pc) async {
    if (pc.iceGatheringState ==
        RTCIceGatheringState.RTCIceGatheringStateComplete) {
      return;
    }
    final completer = Completer<void>();
    Timer? timer;
    pc.onIceGatheringState = (state) {
      if (state == RTCIceGatheringState.RTCIceGatheringStateComplete &&
          !completer.isCompleted) {
        timer?.cancel();
        completer.complete();
      }
    };
    timer = Timer(const Duration(seconds: 4), () {
      if (!completer.isCompleted) completer.complete();
    });
    await completer.future;
  }

  Future<void> close() async {
    try {
      await _dc?.close();
    } catch (_) {}
    try {
      await _pc?.close();
    } catch (_) {}
    _dc = null;
    _pc = null;
    _onMessage = null;
    _onOpen = null;
  }
}