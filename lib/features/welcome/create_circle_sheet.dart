import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/constants/dimensions.dart';
import '../../core/services/invite_code_service.dart';
import '../../shared/widgets/avatar_picker.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';
import '../invite_code/invite_code_screen.dart';

class CreateCircleSheet extends StatefulWidget {
  const CreateCircleSheet({super.key});

  @override
  State<CreateCircleSheet> createState() => _CreateCircleSheetState();
}

class _CreateCircleSheetState extends State<CreateCircleSheet> {
  final _circleController = TextEditingController();
  final _nameController = TextEditingController();
  String _avatarId = AvatarPicker.avatarIds.first;
  bool _busy = false;

  @override
  void dispose() {
    _circleController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final circleName = _circleController.text.trim();
    final displayName = _nameController.text.trim();
    if (circleName.isEmpty || displayName.isEmpty || _busy) return;

    setState(() => _busy = true);
    try {
      final circle = await InviteCodeService.instance.createCircle(
        circleName: circleName,
        displayName: displayName,
        avatarId: _avatarId,
      );
      if (!mounted) return;
      final navigator = Navigator.of(context, rootNavigator: true);
      navigator.pop();
      navigator.pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => InviteCodeScreen(circle: circle),
        ),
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
              'Create Circle',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: KinlyDimensions.space4),
            KinlyTextField(
              controller: _circleController,
              hintText: 'Circle name',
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
              label: _busy ? 'Creating…' : KinlyStrings.createCircle,
              onPressed: _busy ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}