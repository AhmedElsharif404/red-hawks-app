import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../application/syllabus_upload_controller.dart';
import '../data/syllabus_repository.dart';

class SyllabusUploadScreen extends ConsumerWidget {
  const SyllabusUploadScreen({required this.courseId, super.key});
  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(syllabusUploadControllerProvider);
    final controller = ref.read(syllabusUploadControllerProvider.notifier);
    final ready = state.status?.state == ImportState.awaitingReview;
    return Scaffold(
      appBar: AppBar(title: const Text('Upload syllabus')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: <Widget>[
          Icon(
            Icons.picture_as_pdf_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'Add your course syllabus',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Red Hawks scans the PDF, extracts academic dates, and asks you to review every result before it is added.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_file_rounded),
              title: Text(state.file?.name ?? 'No PDF selected'),
              subtitle: state.file == null
                  ? const Text('PDF only • maximum 25 MB')
                  : Text(_fileSize(state.file!.bytes)),
              trailing: TextButton(
                onPressed: state.busy ? null : () => _pick(controller, context),
                child: Text(state.file == null ? 'Choose' : 'Change'),
              ),
            ),
          ),
          if (state.status != null) ...<Widget>[
            const SizedBox(height: 20),
            LinearProgressIndicator(value: state.status!.progressPercent / 100),
            const SizedBox(height: 8),
            Text(
              state.status!.safeMessage ?? _stateLabel(state.status!.state),
              textAlign: TextAlign.center,
            ),
          ],
          if (state.safeError != null) ...<Widget>[
            const SizedBox(height: 16),
            Text(
              state.safeError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: state.file == null || state.busy || ready
                ? null
                : () => controller.start(courseId),
            icon: state.busy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.cloud_upload_outlined),
            label: Text(
              state.busy ? 'Processing securely…' : 'Upload and analyze',
            ),
          ),
          if (ready) ...<Widget>[
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () =>
                  context.push('/syllabus-imports/${state.importId}/review'),
              icon: const Icon(Icons.fact_check_outlined),
              label: const Text('Review extracted details'),
            ),
          ],
          const SizedBox(height: 24),
          const Text(
            'The upload URL is short-lived and scoped to one file. The original PDF remains private to authorized course members.',
          ),
        ],
      ),
    );
  }

  Future<void> _pick(
    SyllabusUploadController controller,
    BuildContext context,
  ) async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const <String>['pdf'],
    );
    if (file == null) return;
    final length = await file.length();
    final bytes = await file.readAsBytes();
    if (length == null || length != bytes.length) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('The selected file is not available on this device.'),
          ),
        );
      }
      return;
    }
    controller.select(
      SyllabusFile(name: file.name, bytes: length, data: bytes),
    );
  }
}

String _fileSize(int bytes) =>
    '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';

String _stateLabel(ImportState state) => switch (state) {
  ImportState.pendingUpload => 'Preparing upload',
  ImportState.uploaded => 'Upload complete',
  ImportState.scanning => 'Scanning for safety',
  ImportState.extracting => 'Reading the PDF',
  ImportState.structuring => 'Finding dates and policies',
  ImportState.indexing => 'Preparing syllabus search',
  ImportState.awaitingReview => 'Ready for your review',
  ImportState.importing => 'Saving confirmed details',
  ImportState.completed => 'Import complete',
  ImportState.failed => 'Processing failed',
  ImportState.cancelled => 'Processing cancelled',
};
