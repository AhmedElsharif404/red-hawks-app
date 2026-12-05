import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../data/calendar_repository.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _month = DateTime(now.year, now.month);
  }

  CalendarWindow get _window =>
      (from: _month, to: DateTime(_month.year, _month.month + 1));

  @override
  Widget build(BuildContext context) {
    final provider = calendarEventsProvider(_window);
    final events = ref.watch(provider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Add personal event',
            onPressed: _addEvent,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: <Widget>[
                IconButton(
                  onPressed: () => setState(
                    () => _month = DateTime(_month.year, _month.month - 1),
                  ),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                Expanded(
                  child: Text(
                    DateFormat.yMMMM().format(_month),
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () => setState(
                    () => _month = DateTime(_month.year, _month.month + 1),
                  ),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(provider.future),
              child: AsyncValueView<List<CalendarEvent>>(
                value: events,
                onRetry: () => ref.invalidate(provider),
                data: (items) => items.isEmpty
                    ? const EmptyState(
                        icon: Icons.event_available_outlined,
                        title: 'Nothing scheduled',
                        message:
                            'Confirmed course dates and your personal events will appear here.',
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        itemBuilder: (context, index) =>
                            _EventTile(event: items[index]),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addEvent() async {
    final title = TextEditingController();
    var date = DateTime.now().add(const Duration(days: 1));
    final created = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add personal event'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: title,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(DateFormat.yMMMd().format(date)),
                trailing: const Icon(Icons.calendar_today_outlined),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now().subtract(const Duration(days: 1)),
                    lastDate: DateTime.now().add(const Duration(days: 730)),
                    initialDate: date,
                  );
                  if (picked != null) setDialogState(() => date = picked);
                },
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
    if (created != true || title.text.trim().isEmpty) return;
    try {
      await ref.read(calendarRepositoryProvider).create(<String, Object?>{
        'title': title.text.trim(),
        'eventType': 'personal',
        'timeKind': 'date_only',
        'startsOn': DateFormat('yyyy-MM-dd').format(date),
        'endsOn': DateFormat('yyyy-MM-dd').format(date),
      });
      ref.invalidate(calendarEventsProvider);
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('The event could not be created.')),
        );
      }
    } finally {
      title.dispose();
    }
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});
  final CalendarEvent event;
  @override
  Widget build(BuildContext context) {
    final date = event.startsAt ?? event.startsOn;
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text(date == null ? '?' : '${date.day}')),
        title: Text(event.title),
        subtitle: Text(
          <String>[
            if (event.courseCode != null) event.courseCode!,
            if (date != null)
              event.startsAt == null
                  ? DateFormat.yMMMd().format(date)
                  : DateFormat.yMMMd().add_jm().format(date.toLocal()),
            if (event.location != null) event.location!,
          ].join(' • '),
        ),
      ),
    );
  }
}
