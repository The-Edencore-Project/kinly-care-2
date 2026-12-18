import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/dimensions.dart';
import '../../core/services/export_import_service.dart';
import '../../core/services/sync_service.dart';
import '../../shared/widgets/kinly_button.dart';
import '../../shared/widgets/kinly_text_field.dart';

class SyncSheet extends StatefulWidget {
  final String circleCode;

  const SyncSheet({
    super.key,
    required this.circleCode,
  });

  @override
  State<SyncSheet> createState() => _SyncSheetState();
}

class _SyncSheetState extends State<SyncSheet> {
  final _importController = TextEditingController();
  bool _busy = false;
  int _pending = 0;

  @override
  void initState() {
    super.initState();
    _loadPending();
  }

  @override
  void dispose() {
    _importController.dispose();
    super.dispose();
  }

  Future<void> _loadPending() async {
    final n = await SyncService.instance.pendingCount(widget.circleCode);
    if (!mounted) return;
    setState(() => _pending = n);
  }

  Future<void> _copyExport() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final bundle =
          await ExportImportService.instance.exportBundle(widget.circleCode);
      await Clipboard.setData(ClipboardData(text: bundle));
      await SyncService.instance.acknowledgeAll(widget.circleCode);
      await _loadPending();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Update copied')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    final text = _importController.text.trim();
    if (text.isEmpty || _busy) return;

    setState(() => _busy = true);
    try {
      final count = await ExportImportService.instance.importBundle(text);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Update merged ($count changes)')),
      );
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not read update')),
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
              'Share Update',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: KinlyDimensions.space2),
            Text(
              'Phones sync directly when paired. You can also send a manual update.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            Text(
              'Pending changes: $_pending',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: KinlyDimensions.space4),
            KinlyButton(
              label: _busy ? 'Copying…' : 'Copy My Update',
              onPressed: _busy ? null : _copyExport,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyTextField(
              controller: _importController,
              hintText: 'Paste update from family',
              maxLines: 3,
            ),
            const SizedBox(height: KinlyDimensions.space3),
            KinlyButton(
              label: _busy ? 'Importing…' : 'Import Update',
              variant: KinlyButtonVariant.secondary,
              onPressed: _busy ? null : _import,
            ),
          ],
        ),
      ),
    );
  }
}