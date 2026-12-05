import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/domain/models.dart';
import '../data/syllabus_repository.dart';

final syllabusUploadControllerProvider =
    NotifierProvider<SyllabusUploadController, SyllabusUploadState>(
      SyllabusUploadController.new,
    );

class SyllabusUploadState {
  const SyllabusUploadState({
    this.file,
    this.importId,
    this.status,
    this.busy = false,
    this.safeError,
  });

  final SyllabusFile? file;
  final String? importId;
  final SyllabusImportStatus? status;
  final bool busy;
  final String? safeError;

  SyllabusUploadState copyWith({
    SyllabusFile? file,
    String? importId,
    SyllabusImportStatus? status,
    bool? busy,
    String? safeError,
    bool clearError = false,
  }) => SyllabusUploadState(
    file: file ?? this.file,
    importId: importId ?? this.importId,
    status: status ?? this.status,
    busy: busy ?? this.busy,
    safeError: clearError ? null : safeError ?? this.safeError,
  );
}

class SyllabusUploadController extends Notifier<SyllabusUploadState> {
  var _generation = 0;

  @override
  SyllabusUploadState build() => const SyllabusUploadState();

  void select(SyllabusFile file) {
    _generation++;
    state = SyllabusUploadState(file: file);
  }

  void reset() {
    _generation++;
    state = const SyllabusUploadState();
  }

  Future<void> start(String courseId) async {
    final file = state.file;
    if (file == null || state.busy) return;
    final generation = ++_generation;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final started = await ref
          .read(syllabusRepositoryProvider)
          .upload(courseId: courseId, file: file);
      if (generation != _generation) return;
      state = state.copyWith(importId: started.importId);
      await _poll(started.importId, generation);
    } on FormatException catch (error) {
      if (generation == _generation) {
        state = state.copyWith(busy: false, safeError: error.message);
      }
    } on Object {
      if (generation == _generation) {
        state = state.copyWith(
          busy: false,
          safeError:
              'The syllabus could not be uploaded. Check your connection and try again.',
        );
      }
    }
  }

  Future<void> _poll(String importId, int generation) async {
    for (
      var attempt = 0;
      attempt < 120 && generation == _generation;
      attempt++
    ) {
      final status = await ref
          .read(syllabusRepositoryProvider)
          .status(importId);
      if (generation != _generation) return;
      state = state.copyWith(status: status, busy: !_terminal(status.state));
      if (_terminal(status.state)) return;
      await Future<void>.delayed(const Duration(seconds: 3));
    }
    if (generation == _generation) {
      state = state.copyWith(
        busy: false,
        safeError:
            'Processing is taking longer than expected. You can safely return later.',
      );
    }
  }

  bool _terminal(ImportState value) => switch (value) {
    ImportState.awaitingReview ||
    ImportState.completed ||
    ImportState.failed ||
    ImportState.cancelled => true,
    _ => false,
  };
}
