import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/dimensions.dart';
import '../../core/models/circle.dart';
import '../../core/models/member.dart';
import '../../core/services/pairing_service.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';

class PairingSheet extends StatefulWidget {
  final Circle circle;
  final Member member;

  const PairingSheet({
    super.key,
    required this.circle,
    required this.member,
  });

  @override
  State<PairingSheet> createState() => _PairingSheetState();
}

class _PairingSheetState extends State<PairingSheet> {
  final _pasteController = TextEditingController();
  bool _busy = false;

  String get _payload => PairingService.instance.buildPayload(
        circle: widget.circle,
        member: widget.member,
      );

  @override
  void dispose() {
    _pasteController.dispose();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: _payload));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pairing text copied')),
    );
  }

  Future<void> _save() async {
    final text = _pasteController.text.trim();
    if (text.isEmpty || _busy) return;

    setState(() => _busy = true);
    try {
      final ok = await PairingService.instance.savePayload(text);
      if (!mounted) return;
      if (ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Paired')),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not read pairing text')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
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
              'Pair a Phone',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: KinlyDimensions.space2),
            Text(
              'Copy your pairing text and share it privately with the other phone — or paste theirs below.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyButton(
              label: 'Copy Pairing Text',
              onPressed: _copy,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyTextField(
              controller: _pasteController,
              hintText: 'Paste pairing text',
              maxLines: 3,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyButton(
              label: _busy ? 'Saving…' : 'Save Pairing Text',
              variant: KinlyButtonVariant.secondary,
              onPressed: _busy ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}