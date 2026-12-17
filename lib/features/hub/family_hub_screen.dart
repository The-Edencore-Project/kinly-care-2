import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';
import '../../core/constants/dimensions.dart';
import '../../core/services/local_db_service.dart';
import '../../shared/layouts/app_scaffold.dart';

class FamilyHubScreen extends StatelessWidget {
  final String circleCode;
  final String? currentMemberId;

  const FamilyHubScreen({
    super.key,
    required this.circleCode,
    this.currentMemberId,
  });

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: FutureBuilder(
        future: LocalDbService.instance.getCircle(circleCode),
        builder: (context, snapshot) {
          final name = snapshot.data?.name ?? circleCode;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(KinlyDimensions.space6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: KinlyDimensions.space3),
                  const Text(
                    'Family Hub — next drop',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: KinlyColours.brownMuted),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}