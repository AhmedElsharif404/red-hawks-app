import 'package:material_ui/material_ui.dart';

import '../../../app/l10n/shell_strings.dart';
import '../../../l10n/app_localizations_context.dart';
import '../../../shared/presentation/red_hawks_status_view.dart';

/// More destinations whose layouts or backend services are not built yet.
enum UnavailableFeature {
  progress('progress', Icons.insights_rounded),
  campusResources('campus-resources', Icons.account_balance_outlined),
  tutoring('tutoring', Icons.school_outlined),
  help('help', Icons.help_outline_rounded);

  const UnavailableFeature(this.segment, this.icon);

  final String segment;
  final IconData icon;

  String get path => '/more/$segment';
}

class UnavailableFeatureScreen extends StatelessWidget {
  const UnavailableFeatureScreen({required this.feature, super.key});

  final UnavailableFeature feature;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (title, message) = switch (feature) {
      UnavailableFeature.progress => (
        l10n.screenProgressTitle,
        l10n.progressUnavailableMessage,
      ),
      UnavailableFeature.campusResources => (
        l10n.screenCampusResourcesTitle,
        l10n.campusResourcesUnavailableMessage,
      ),
      UnavailableFeature.tutoring => (
        l10n.screenTutoringTitle,
        l10n.tutoringUnavailableMessage,
      ),
      UnavailableFeature.help => (
        l10n.screenHelpSupportTitle,
        ShellStrings.of(context).helpUnavailableMessage,
      ),
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        children: <Widget>[
          RedHawksStatusView(
            key: Key('more.unavailable.${feature.segment}'),
            icon: feature.icon,
            title: l10n.commonNotAvailable,
            message: message,
          ),
        ],
      ),
    );
  }
}
