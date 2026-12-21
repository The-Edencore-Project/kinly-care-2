import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_strings.dart';
import '../../core/constants/dimensions.dart';
import '../../core/constants/interface_phrases.dart';
import '../../core/models/circle.dart';
import '../../core/models/member.dart';
import '../../core/services/local_db_service.dart';
import '../../shared/layouts/app_scaffold.dart';
import '../../shared/widgets/avatar_chip.dart';
import '../../shared/widgets/kinly_button.dart';
import '../hub/family_hub_screen.dart';
import 'pairing_sheet.dart';
import 'webrtc_pairing_sheet.dart';

class InviteCodeScreen extends StatefulWidget {
  final Circle circle;

  const InviteCodeScreen({
    super.key,
    required this.circle,
  });

  @override
  State<InviteCodeScreen> createState() => _InviteCodeScreenState();
}

class _InviteCodeScreenState extends State<InviteCodeScreen> {
  Member? _member;

  @override
  void initState() {
    super.initState();
    _loadMember();
  }

  Future<void> _loadMember() async {
    final members = await LocalDbService.instance.getMembers(widget.circle.code);
    if (!mounted) return;
    setState(() {
      _member = members.isNotEmpty ? members.last : null;
    });
  }

  Future<void> _copyCode() async {
    await Clipboard.setData(ClipboardData(text: widget.circle.code));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Code copied')),
    );
  }

  Future<void> _openPairing() async {
    final member = _member;
    if (member == null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => PairingSheet(
        circle: widget.circle,
        member: member,
      ),
    );
  }

  Future<void> _openQrPairing() async {
    final member = _member;
    if (member == null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => WebRtcPairingSheet(
        circle: widget.circle,
        member: member,
      ),
    );
  }

  void _goToHub() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => FamilyHubScreen(
          circleCode: widget.circle.code,
          currentMemberId: _member?.id,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                const SizedBox(height: KinlyDimensions.space6),
                AvatarChip(
                  avatarId: _member?.avatarId ?? 'avatar_01',
                  fallbackName: _member?.displayName,
                  size: 72,
                ),
                const SizedBox(height: KinlyDimensions.space3),
                Text(
                  widget.circle.name,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: KinlyDimensions.space2),
                Text(
                  InterfacePhrases.inviteLine,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: KinlyDimensions.space5),
                Text(
                  widget.circle.code,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: KinlyDimensions.space5),
                KinlyButton(
                  label: KinlyStrings.copyCode,
                  variant: KinlyButtonVariant.outlined,
                  onPressed: _copyCode,
                ),
                const SizedBox(height: KinlyDimensions.space2),
                KinlyButton(
                  label: 'Pair a Phone',
                  variant: KinlyButtonVariant.outlined,
                  onPressed: _member == null ? null : _openPairing,
                ),
                const SizedBox(height: KinlyDimensions.space2),
                KinlyButton(
                  label: 'Pair by QR',
                  variant: KinlyButtonVariant.outlined,
                  onPressed: _member == null ? null : _openQrPairing,
                ),
                const SizedBox(height: KinlyDimensions.space5),
                Text(
                  KinlyStrings.codesDontExpire,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: KinlyDimensions.space6),
                KinlyButton(
                  label: KinlyStrings.goToHub,
                  onPressed: _goToHub,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}