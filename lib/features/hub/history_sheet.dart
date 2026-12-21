import 'package:flutter/material.dart';

import '../../app/palette_scope.dart';
import '../../core/constants/dimensions.dart';
import '../../core/models/task.dart';
import '../../core/services/local_db_service.dart';
import '../../shared/widgets/loading_indicator.dart';

class HistorySheet extends StatelessWidget {
  final String circleCode;

  const HistorySheet({
    super.key,
    required this.circleCode,
  });

  @override
  Widget build(BuildContext context) {
    final palette = PaletteScope.paletteOf(context);

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: FutureBuilder<List<KinlyTask>>(
            future: LocalDbService.instance.getAllDoneTasks(circleCode),
            builder: (context, snapshot) {
              final tasks = snapshot.data ?? const <KinlyTask>[];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'History',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: KinlyDimensions.space4),
                  if (snapshot.connectionState != ConnectionState.done)
                    const Expanded(child: LoadingIndicator())
                  else if (snapshot.hasError)
                    const Expanded(
                      child: Center(child: Text('Could not load history')),
                    )
                  else if (tasks.isEmpty)
                    Expanded(
                      child: Center(
                        child: Text(
                          'No history yet.',
                          style: TextStyle(color: palette.textMuted),
                        ),
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.separated(
                        itemCount: tasks.length,
                        separatorBuilder: (_, __) => const SizedBox(
                          height: KinlyDimensions.space2,
                        ),
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          final name = task.claimedByName ?? 'someone';
                          return Text(
                            '${task.text} — Done by $name',
                            style: Theme.of(context).textTheme.bodyMedium,
                          );
                        },
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}