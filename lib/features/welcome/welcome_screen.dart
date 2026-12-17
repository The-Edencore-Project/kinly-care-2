import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/constants/colours.dart';
import '../../core/constants/dimensions.dart';
import '../../shared/widgets/kinly_button.dart';
import 'create_circle_sheet.dart';
import 'join_circle_sheet.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KinlyColours.creamBase,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: KinlyDimensions.horizontalPadding,
              vertical: KinlyDimensions.space8,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: KinlyColours.orangeSoft,
                      borderRadius: BorderRadius.circular(
                        KinlyDimensions.radiusLg,
                      ),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: KinlyColours.white,
                      size: 36,
                    ),
                  ),
                  const SizedBox(height: KinlyDimensions.space6),
                  Text(
                    KinlyStrings.appName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: KinlyDimensions.space2),
                  Text(
                    KinlyStrings.tagline,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: KinlyDimensions.space10),
                  KinlyButton(
                    label: KinlyStrings.createCircle,
                    variant: KinlyButtonVariant.primary,
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => const CreateCircleSheet(),
                      );
                    },
                  ),
                  const SizedBox(height: KinlyDimensions.space3),
                  KinlyButton(
                    label: KinlyStrings.joinCircle,
                    variant: KinlyButtonVariant.secondary,
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => const JoinCircleSheet(),
                      );
                    },
                  ),
                  const SizedBox(height: KinlyDimensions.space8),
                  Text(
                    KinlyStrings.privacyLine,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}