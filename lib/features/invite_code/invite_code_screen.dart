import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_strings.dart';
import '../../core/constants/colours.dart';
import '../../core/constants/dimensions.dart';
import '../../core/models/circle.dart';
import '../../core/services/local_db_service.dart';
import '../../shared/layouts/app_scaffold.dart';
import '../../shared/widgets/avatar_chip.dart';
import '../../shared/widgets/kinly_button.dart';
import '../hub/family_hub_screen.dart';

class InviteCodeScreen extends StatelessWidget {
  final Circle circle;

  const InviteCodeScreen({
    super.key,
    required this.circle,
  });

  Future<void> _copyCode(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: circle.code));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Code copied')),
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
                const AvatarChip(
                  avatarId: 'avatar_01',
                  size: 72,
                ),
                const SizedBox(height: KinlyDimensions.space3),
                Text(
                  circle.name,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: KinlyDimensions.space6),
                Text(
                  circle.code,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: KinlyDimensions.space5),
                KinlyButton(
                  label: KinlyStrings.copyCode,
                  variant: KinlyButtonVariant.outlined,
                  onPressed: () => _copyCode(context),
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
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => FamilyHubScreen(
                          circleCode: circle.code,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}