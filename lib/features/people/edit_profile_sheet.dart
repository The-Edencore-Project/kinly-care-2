import 'package:flutter/material.dart';

import '../../core/constants/dimensions.dart';
import '../../core/models/member.dart';
import '../../core/services/local_db_service.dart';
import '../../shared/widgets/avatar_picker.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';

class EditProfileSheet extends StatefulWidget {
  final Member member;

  const EditProfileSheet({
    super.key,
    required this.member,
  });

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  late final TextEditingController _nameController;
  late String _avatarId;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.member.displayName);
    _avatarId = widget.member.avatarId;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty || _busy) return;

    setState(() => _busy = true);
    final updated = Member(
      id: widget.member.id,
      circleCode: widget.member.circleCode,
      displayName: name,
      avatarId: _avatarId,
      createdAt: widget.member.createdAt,
    );
    await LocalDbService.instance.updateMember(updated);

    if (!mounted) return;
    Navigator.of(context).pop(updated);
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
              'Edit Profile',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: KinlyDimensions.space4),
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
              label: _busy ? 'Saving…' : 'Save',
              onPressed: _busy ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}