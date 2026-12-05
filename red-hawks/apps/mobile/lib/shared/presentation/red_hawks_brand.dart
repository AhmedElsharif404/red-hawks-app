import 'package:material_ui/material_ui.dart';

class RedHawksBrand extends StatelessWidget {
  const RedHawksBrand({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Red Hawks student success',
      header: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.school_rounded, color: scheme.onPrimary),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            compact ? 'Red Hawks' : 'RED HAWKS',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w800,
              letterSpacing: compact ? 0 : 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
