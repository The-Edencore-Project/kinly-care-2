import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/constants/colours.dart';
import '../../core/constants/dimensions.dart';
import '../../core/models/circle.dart';
import '../../core/models/member.dart';
import '../../core/services/export_import_service.dart';
import '../../core/services/pairing_service.dart';
import '../../core/services/sync_service.dart';
import '../../core/services/webrtc_service.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';
import 'qr_scanner_screen.dart';

class WebRtcPairingSheet extends StatefulWidget {
  final Circle circle;
  final Member member;

  const WebRtcPairingSheet({
    super.key,
    required this.circle,
    required this.member,
  });

  @override
  State<WebRtcPairingSheet> createState() => _WebRtcPairingSheetState();
}

class _WebRtcPairingSheetState extends State<WebRtcPairingSheet> {
  final _pasteController = TextEditingController();
  String? _offerPayload;
  String? _answerPayload;
  String _status = 'Choose how to pair.';
  bool _busy = false;

  @override
  void dispose() {
    _pasteController.dispose();
    KinlyWebRtcService.instance.close();
    super.dispose();
  }

  Future<void> _createOffer() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final offer = await KinlyWebRtcService.instance.createOffer(
        circleCode: widget.circle.code,
        memberId: widget.member.id,
        displayName: widget.member.displayName,
        onMessage: _onMessage,
        onOpen: _onOpen,
      );
      if (!mounted) return;
      setState(() {
        _offerPayload = offer;
        _status = 'Show this QR, then scan their answer.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = 'Could not create pairing QR.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _scan() async {
    if (_busy) return;
    final raw = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => const QrScannerScreen(title: 'Scan Pairing QR'),
      ),
    );
    if (raw == null || raw.isEmpty) return;
    if (_offerPayload == null) {
      await _acceptOffer(raw);
    } else {
      await _applyAnswer(raw);
    }
  }

  Future<void> _usePasted() async {
    final text = _pasteController.text.trim();
    if (text.isEmpty || _busy) return;
    if (_offerPayload == null) {
      await _acceptOffer(text);
    } else {
      await _applyAnswer(text);
    }
  }

  Future<void> _acceptOffer(String offerJson) async {
    setState(() => _busy = true);
    try {
      final answer = await KinlyWebRtcService.instance.acceptOffer(
        offerJson: offerJson,
        circleCode: widget.circle.code,
        memberId: widget.member.id,
        displayName: widget.member.displayName,
        onMessage: _onMessage,
        onOpen: _onOpen,
      );
      await PairingService.instance.savePayload(offerJson);
      if (!mounted) return;
      setState(() {
        _answerPayload = answer;
        _status = 'Show this answer QR to the other phone.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = 'Could not read their pairing QR.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _applyAnswer(String answerJson) async {
    setState(() => _busy = true);
    try {
      await KinlyWebRtcService.instance.acceptAnswer(answerJson);
      await PairingService.instance.savePayload(answerJson);
      if (!mounted) return;
      setState(() => _status = 'Connecting…');
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = 'Could not read their answer.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _onOpen() {
    if (mounted) setState(() => _status = 'Connected — syncing…');
    _sendBundle();
  }

  Future<void> _sendBundle() async {
    try {
      final bundle =
          await ExportImportService.instance.exportBundle(widget.circle.code);
      KinlyWebRtcService.instance.send(bundle);
      await SyncService.instance.acknowledgeAll(widget.circle.code);
      if (mounted) setState(() => _status = 'Synced');
    } catch (_) {}
  }

  Future<void> _onMessage(String message) async {
    try {
      await ExportImportService.instance.importBundle(message);
      if (mounted) setState(() => _status = 'Synced');
    } catch (_) {}
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: KinlyDimensions.horizontalPadding,
        right: KinlyDimensions.horizontalPadding,
        top: KinlyDimensions.space4,
        bottom: MediaQuery.of(context).viewInsets.bottom +
            KinlyDimensions.space6,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Pair by QR',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: KinlyDimensions.space2),
            Text(
              _status,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: KinlyDimensions.space4),
            if (_offerPayload == null && _answerPayload == null) ...[
              KinlyButton(
                label: 'Show My QR (Offer)',
                onPressed: _busy ? null : _createOffer,
              ),
              const SizedBox(height: KinlyDimensions.space3),
              KinlyButton(
                label: 'Scan Their QR',
                variant: KinlyButtonVariant.secondary,
                onPressed: _busy ? null : _scan,
              ),
            ],
            if (_offerPayload != null) ...[
              Text(
                'Your pairing QR',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: KinlyDimensions.space2),
              Center(
                child: QrImageView(
                  data: _offerPayload!,
                  size: 220,
                  backgroundColor: KinlyColours.white,
                ),
              ),
              const SizedBox(height: KinlyDimensions.space3),
              KinlyButton(
                label: 'Copy QR Text',
                variant: KinlyButtonVariant.outlined,
                onPressed: () => _copy(_offerPayload!),
              ),
              const SizedBox(height: KinlyDimensions.space3),
              KinlyButton(
                label: 'Scan Their Answer QR',
                variant: KinlyButtonVariant.secondary,
                onPressed: _busy ? null : _scan,
              ),
            ],
            if (_answerPayload != null) ...[
              Text(
                'Your answer QR',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: KinlyDimensions.space2),
              Center(
                child: QrImageView(
                  data: _answerPayload!,
                  size: 220,
                  backgroundColor: KinlyColours.white,
                ),
              ),
              const SizedBox(height: KinlyDimensions.space3),
              KinlyButton(
                label: 'Copy Answer Text',
                variant: KinlyButtonVariant.outlined,
                onPressed: () => _copy(_answerPayload!),
              ),
            ],
            const SizedBox(height: KinlyDimensions.space4),
            KinlyTextField(
              controller: _pasteController,
              hintText: 'Paste pairing QR text',
              maxLines: 3,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyButton(
              label: _busy ? 'Working…' : 'Use Pasted Text',
              variant: KinlyButtonVariant.outlined,
              onPressed: _busy ? null : _usePasted,
            ),
          ],
        ),
      ),
    );
  }
}