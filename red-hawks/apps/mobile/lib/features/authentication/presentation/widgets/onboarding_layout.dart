import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/red_hawks_brand.dart';
import '../l10n/onboarding_strings.dart';
import '../onboarding_keys.dart';

final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

bool isPlausibleEmail(String value) => _emailPattern.hasMatch(value.trim());

/// Pops when the screen was pushed; otherwise goes to its documented parent.
void goBackOr(BuildContext context, String fallback) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(fallback);
  }
}

/// Crimson on light surfaces; a lighter tint on dark surfaces for contrast.
Color onboardingAccent(BuildContext context) {
  final scheme = Theme.of(context).colorScheme;
  return scheme.brightness == Brightness.light
      ? scheme.primary
      : scheme.primaryFixedDim;
}

class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    required this.children,
    this.onBack,
    this.showBackButton = true,
    this.showWave = true,
    super.key,
  });

  final List<Widget> children;

  /// Handles both the visible back control and the system back gesture.
  final VoidCallback? onBack;
  final bool showBackButton;
  final bool showWave;

  static const _waveHeight = 120.0;

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final back = onBack;
    Widget body = SafeArea(
      child: Column(
        children: <Widget>[
          if (back != null && showBackButton)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, top: 4),
                child: IconButton(
                  key: OnboardingKeys.back,
                  tooltip: strings.back,
                  icon: const Icon(Icons.chevron_left),
                  iconSize: 30,
                  onPressed: back,
                ),
              ),
            )
          else
            const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                24,
                0,
                24,
                showWave ? _waveHeight + 24 : 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    if (showWave) {
      body = Stack(
        children: <Widget>[
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: _waveHeight,
            child: ExcludeSemantics(
              child: CustomPaint(painter: OnboardingWavePainter()),
            ),
          ),
          body,
        ],
      );
    }
    final Widget scaffold = Scaffold(body: body);
    if (back == null) return scaffold;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) back();
      },
      child: scaffold,
    );
  }
}

class OnboardingWavePainter extends CustomPainter {
  const OnboardingWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    void layer(Color color, double startY, double controlY, double endY) {
      final path = Path()
        ..moveTo(0, h * startY)
        ..quadraticBezierTo(w * 0.5, h * controlY, w, h * endY)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close();
      canvas.drawPath(path, Paint()..color = color);
    }

    layer(const Color(0xFFE63950), 0.05, 0.62, 0.72);
    layer(RedHawksColors.crimson, 0.32, 0.8, 0.84);
    layer(RedHawksColors.crimsonDark, 0.58, 0.95, 0.96);
  }

  @override
  bool shouldRepaint(OnboardingWavePainter oldDelegate) => false;
}

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({
    required this.title,
    this.subtitle,
    this.showLogo = true,
    super.key,
  });

  final String title;
  final String? subtitle;
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: <Widget>[
        if (showLogo) ...<Widget>[
          const Center(child: OnboardingLogo()),
          const SizedBox(height: 16),
        ],
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
        ],
      ],
    );
  }
}

class OnboardingLink extends StatelessWidget {
  const OnboardingLink({
    required this.label,
    required this.onPressed,
    this.trailingChevron = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool trailingChevron;

  @override
  Widget build(BuildContext context) {
    final accent = onboardingAccent(context);
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: accent,
        minimumSize: const Size(48, 48),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(child: Text(label, textAlign: TextAlign.center)),
          if (trailingChevron) const Icon(Icons.chevron_right, size: 18),
        ],
      ),
    );
  }
}

class OnboardingInlineLink extends StatelessWidget {
  const OnboardingInlineLink({
    required this.prompt,
    required this.label,
    required this.onPressed,
    this.linkKey,
    super.key,
  });

  final String prompt;
  final String label;
  final VoidCallback? onPressed;
  final Key? linkKey;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: <Widget>[
      Text(prompt, textAlign: TextAlign.center),
      OnboardingLink(key: linkKey, label: label, onPressed: onPressed),
    ],
  );
}

class OnboardingTintButton extends StatelessWidget {
  const OnboardingTintButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final light = scheme.brightness == Brightness.light;
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: light ? RedHawksColors.rose : scheme.primaryContainer,
        foregroundColor: light ? scheme.primary : scheme.onPrimaryContainer,
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}

class OnboardingProgressLabel extends StatelessWidget {
  const OnboardingProgressLabel({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      const SizedBox.square(
        dimension: 18,
        child: CircularProgressIndicator(strokeWidth: 2.4),
      ),
      const SizedBox(width: 12),
      Flexible(child: Text(label, textAlign: TextAlign.center)),
    ],
  );
}

enum OnboardingTone { info, success, error }

class OnboardingStatusMessage extends StatelessWidget {
  const OnboardingStatusMessage({
    required this.message,
    this.tone = OnboardingTone.info,
    this.title,
    this.actionLabel,
    this.onAction,
    super.key = OnboardingKeys.status,
  });

  final String message;
  final OnboardingTone tone;
  final String? title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (Color background, Color foreground, IconData icon) = switch (tone) {
      OnboardingTone.info => (
        scheme.surfaceContainerHighest,
        scheme.onSurface,
        Icons.info_outline_rounded,
      ),
      OnboardingTone.success => (
        scheme.brightness == Brightness.light
            ? const Color(0xFFE6F4EA)
            : RedHawksColors.success.withValues(alpha: 0.28),
        scheme.brightness == Brightness.light
            ? const Color(0xFF0F5132)
            : scheme.onSurface,
        Icons.check_circle_rounded,
      ),
      OnboardingTone.error => (
        scheme.errorContainer,
        scheme.onErrorContainer,
        Icons.error_outline_rounded,
      ),
    };
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(icon, color: foreground, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (title != null)
                      Text(
                        title!,
                        style: textTheme.titleSmall?.copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    Text(
                      message,
                      style: textTheme.bodyMedium?.copyWith(color: foreground),
                    ),
                    if (actionLabel != null && onAction != null)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          key: OnboardingKeys.statusAction,
                          onPressed: onAction,
                          style: TextButton.styleFrom(
                            foregroundColor: foreground,
                            minimumSize: const Size(48, 48),
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          child: Text(actionLabel!),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MailStatusIcon extends StatelessWidget {
  const MailStatusIcon({this.showCheck = true, super.key});

  final bool showCheck;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    return ExcludeSemantics(
      child: Center(
        child: SizedBox(
          width: 104,
          height: 88,
          child: Stack(
            children: <Widget>[
              Center(
                child: Icon(
                  Icons.mail_outline_rounded,
                  size: 88,
                  color: onboardingAccent(context),
                ),
              ),
              if (showCheck)
                PositionedDirectional(
                  end: 2,
                  bottom: 6,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: RedHawksColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(color: surface, width: 3),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(3),
                      child: Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Form field for an email used only as a non-secret login hint.
class OnboardingEmailField extends StatelessWidget {
  const OnboardingEmailField({
    required this.controller,
    required this.label,
    this.helperText,
    this.required = false,
    this.enabled = true,
    this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String? helperText;
  final bool required;
  final bool enabled;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.emailAddress,
      textDirection: TextDirection.ltr,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: const <String>[AutofillHints.email],
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => onSubmitted?.call(),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: strings.emailHint,
        helperText: helperText,
        helperMaxLines: 3,
        errorMaxLines: 3,
      ),
      validator: (value) {
        final text = value?.trim() ?? '';
        if (text.isEmpty) return required ? strings.emailRequired : null;
        return isPlausibleEmail(text) ? null : strings.emailInvalid;
      },
    );
  }
}

/// Brand mark that shrinks to fit narrow screens and large text.
class OnboardingLogo extends StatelessWidget {
  const OnboardingLogo({this.height, super.key});

  /// Fixed height to scale the mark to; null keeps its natural size.
  final double? height;

  @override
  Widget build(BuildContext context) {
    final logo = FittedBox(
      fit: height == null ? BoxFit.scaleDown : BoxFit.contain,
      child: const RedHawksBrand(),
    );
    final fixed = height;
    return fixed == null ? logo : SizedBox(height: fixed, child: logo);
  }
}
