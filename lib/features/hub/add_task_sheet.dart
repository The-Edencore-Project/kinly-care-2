import 'package:flutter/material.dart';

import '../../core/constants/dimensions.dart';
import '../../core/models/member.dart';
import '../../core/services/task_service.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';

class AddTaskSheet extends StatefulWidget {
  final Member creator;

  const AddTaskSheet({
    super.key,
    required this.creator,
  });

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _controller = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _busy) return;
    setState(() => _busy = true);
    try {
      await TaskService.instance.addTask(
        circleCode: widget.creator.circleCode,
        text: text,
        creator: widget.creator,
      );
      if (!mounted) return;
      Navigator.of(context).pop();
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Add a task',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: KinlyDimensions.space4),
          KinlyTextField(
            controller: _controller,
            hintText: 'What needs doing?',
            autofocus: true,
            textInputAction: TextInputAction.done,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: KinlyDimensions.space5),
          KinlyButton(
            label: _busy ? 'Adding…' : 'Add Task',
            onPressed: _busy || _controller.text.trim().isEmpty
                ? null
                : _submit,
          ),
        ],
      ),
    );
  }
}