import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/constants/dimensions.dart';
import '../../core/services/invite_code_service.dart';
import '../../shared/widgets/avatar_picker.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';
import '../hub/family_hub_screen.dart';

class JoinCircleSheet extends StatefulWidget {
  const JoinCircleSheet({super.key});

  @override
  State<JoinCircleSheet> createState() => _JoinCircleSheetState();
}

class _JoinCircleSheetState extends State<JoinCircleSheet> {
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  String _avatarId = AvatarPicker.avatarIds.first;
  bool _busy = false;

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _codeController.text.trim();
    final name = _nameController.text.trim();
    if (code.length != 6 || name.isEmpty || _busy) return;

    setState(() => _busy = true);
    try {
      final member = await InviteCodeService.instance.joinCircle(
        code: code,
        displayName: name,
        avatarId: _avatarId,
      );
      if (!mounted) return;
      final navigator = Navigator.of(context, rootNavigator: true);
      navigator.pop();
      navigator.pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => FamilyHubScreen(
            circleCode: member.circleCode,
            currentMemberId: member.id,
          ),
        ),
      );
    } on CircleFullException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(KinlyStrings.circleFull)),
      );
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
              'Join Circle',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: KinlyDimensions.space4),
            KinlyTextField(
              controller: _codeController,
              hintText: '6-digit code',
              keyboardType: TextInputType.number,
              onChanged: (v) {
                if (v.length > 6) {
                  _codeController.text = v.substring(0, 6);
                  _codeController.selection = TextSelection.collapsed(
                    offset: 6,
                  );
                }
              },
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyTextField(
              controller: _nameController,
              hintText: 'Your name',
            ),
            const SizedBox(height: KinlyDimensions.space4),
            Text(
              'Choose your avatar',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: KinlyDimensions.space2),
            AvatarPicker(
              selectedAvatarId: _avatarId,
              onSelected: (id) => setState(() => _avatarId = id),
            ),
            const SizedBox(height: KinlyDimensions.space5),
            KinlyButton(
              label: _busy ? 'Joining…' : KinlyStrings.joinCircle,
              variant: KinlyButtonVariant.secondary,
              onPressed: _busy ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}