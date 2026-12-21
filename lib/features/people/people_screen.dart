import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/palette_scope.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/dimensions.dart';
import '../../core/models/circle.dart';
import '../../core/models/member.dart';
import '../../core/services/local_db_service.dart';
import '../../shared/layouts/app_scaffold.dart';
import '../../shared/widgets/avatar_chip.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_card.dart';
import '../invite_code/pairing_sheet.dart';
import '../invite_code/webrtc_pairing_sheet.dart';
import '../welcome/welcome_screen.dart';
import 'edit_profile_sheet.dart';
import 'palette_picker_sheet.dart';

class PeopleScreen extends StatefulWidget {
  final String circleCode;
  final String? currentMemberId;

  const PeopleScreen({
    super.key,
    required this.circleCode,
    this.currentMemberId,
  });

  @override
  State<PeopleScreen> createState() => _PeopleScreenState();
}

class _PeopleScreenState extends State<PeopleScreen> {
  final _db = LocalDbService.instance;
  Circle? _circle;
  List<Member> _members = const [];
  Member? _current;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final circle = await _db.getCircle(widget.circleCode);
    final members = await _db.getMembers(widget.circleCode);

    Member? current;
    if (widget.currentMemberId != null) {
      for (final m in members) {
        if (m.id == widget.currentMemberId) {
          current = m;
          break;
        }
      }
    }
    current ??= members.isNotEmpty ? members.last : null;

    if (!mounted) return;
    setState(() {
      _circle = circle;
      _members = members;
      _current = current;
    });
  }

  Future<void> _shareCode() async {
    final code = _circle?.code ?? widget.circleCode;
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Code copied')),
    );
  }

  Future<void> _openPairing() async {
    final circle = _circle;
    final member = _current;
    if (circle == null || member == null) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => PairingSheet(circle: circle, member: member),
    );
    await _load();
  }

  Future<void> _openQrPairing() async {
    final circle = _circle;
    final member = _current;
    if (circle == null || member == null) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => WebRtcPairingSheet(circle: circle, member: member),
    );
    await _load();
  }

  Future<void> _editProfile() async {
    final member = _current;
    if (member == null) return;

    final updated = await showModalBottomSheet<Member>(
      context: context,
      isScrollControlled: true,
      builder: (_) => EditProfileSheet(member: member),
    );
    if (updated != null) await _load();
  }

  Future<void> _openColours() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (_) => const PalettePickerSheet(),
    );
  }

  Future<void> _leaveCircle() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(KinlyStrings.leaveThisCircle),
        content: const Text('You can rejoin later with the circle code.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final member = _current;
    if (member != null) {
      await _db.deleteMember(member.id);
    }
    await _db.clearActiveCircleCode();

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final code = _circle?.code ?? widget.circleCode;
    final palette = PaletteScope.paletteOf(context);

    return AppScaffold(
      body: ListView(
        padding: const EdgeInsets.only(
          top: KinlyDimensions.space4,
          bottom: KinlyDimensions.space8,
        ),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
                color: palette.text,
                tooltip: 'Back',
              ),
              const SizedBox(width: KinlyDimensions.space1),
              Expanded(
                child: Text(
                  'People in Circle',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: KinlyDimensions.space4),
          ..._members.map(
            (member) => Padding(
              padding: const EdgeInsets.only(bottom: KinlyDimensions.space2),
              child: KinlyCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    AvatarChip(
                      avatarId: member.avatarId,
                      fallbackName: member.displayName,
                      size: 44,
                    ),
                    const SizedBox(width: KinlyDimensions.space3),
                    Expanded(
                      child: Text(
                        member.displayName,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    if (_current?.id == member.id)
                      Text(
                        'You',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: KinlyDimensions.space3),
          KinlyCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Invite Code',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: KinlyDimensions.space2),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        code,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ),
                    KinlyButton(
                      label: 'Share Code',
                      variant: KinlyButtonVariant.secondary,
                      fullWidth: false,
                      onPressed: _shareCode,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: KinlyDimensions.space3),
          KinlyButton(
            label: 'Pair a Phone',
            variant: KinlyButtonVariant.outlined,
            onPressed: (_circle == null || _current == null)
                ? null
                : _openPairing,
          ),
          const SizedBox(height: KinlyDimensions.space2),
          KinlyButton(
            label: 'Pair by QR',
            variant: KinlyButtonVariant.outlined,
            onPressed: (_circle == null || _current == null)
                ? null
                : _openQrPairing,
          ),
          const SizedBox(height: KinlyDimensions.space2),
          KinlyButton(
            label: 'Edit my name & avatar',
            variant: KinlyButtonVariant.outlined,
            onPressed: _current == null ? null : _editProfile,
          ),
          const SizedBox(height: KinlyDimensions.space2),
          KinlyButton(
            label: 'Change Colours',
            variant: KinlyButtonVariant.outlined,
            onPressed: _openColours,
          ),
          const SizedBox(height: KinlyDimensions.space2),
          KinlyButton(
            label: KinlyStrings.leaveThisCircle,
            variant: KinlyButtonVariant.outlined,
            onPressed: _leaveCircle,
          ),
        ],
      ),
    );
  }
}