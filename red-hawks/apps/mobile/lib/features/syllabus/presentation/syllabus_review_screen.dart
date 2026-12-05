import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../data/syllabus_repository.dart';

final syllabusReviewProvider = FutureProvider.autoDispose
    .family<List<ReviewFact>, String>(
      (ref, importId) => ref.watch(syllabusRepositoryProvider).review(importId),
    );

class SyllabusReviewScreen extends ConsumerStatefulWidget {
  const SyllabusReviewScreen({required this.importId, super.key});
  final String importId;
  @override
  ConsumerState<SyllabusReviewScreen> createState() =>
      _SyllabusReviewScreenState();
}

class _SyllabusReviewScreenState extends ConsumerState<SyllabusReviewScreen> {
  final _selected = <String>{};
  bool _initialized = false;
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final provider = syllabusReviewProvider(widget.importId);
    final review = ref.watch(provider);
    return Scaffold(
      appBar: AppBar(title: const Text('Review syllabus details')),
      body: AsyncValueView<List<ReviewFact>>(
        value: review,
        onRetry: () => ref.invalidate(provider),
        data: (facts) {
          if (!_initialized) {
            _initialized = true;
            _selected.addAll(facts.map((fact) => fact.id));
          }
          return Column(
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'AI can make mistakes. Confirm only facts that match the cited syllabus pages.',
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: facts.length,
                  itemBuilder: (context, index) {
                    final fact = facts[index];
                    return Card(
                      child: CheckboxListTile(
                        value: _selected.contains(fact.id),
                        onChanged: (checked) => setState(() {
                          if (checked ?? false) {
                            _selected.add(fact.id);
                          } else {
                            _selected.remove(fact.id);
                          }
                        }),
                        title: Text(fact.label),
                        subtitle: Text(
                          '${_displayValue(fact.value)}\nPages ${fact.sourcePageStart}–${fact.sourcePageEnd} • ${(fact.confidence * 100).round()}% confidence',
                        ),
                        isThreeLine: true,
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _saving || _selected.isEmpty ? null : _confirm,
                      child: Text(
                        _saving
                            ? 'Saving…'
                            : 'Confirm ${_selected.length} details',
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirm() async {
    setState(() => _saving = true);
    try {
      await ref
          .read(syllabusRepositoryProvider)
          .confirm(widget.importId, _selected);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Confirmed syllabus details are being imported.'),
          ),
        );
        context.go('/courses');
      }
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('The selected details could not be confirmed.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

String _displayValue(Map<String, Object?> value) =>
    value.entries.map((entry) => '${entry.key}: ${entry.value}').join(' • ');
