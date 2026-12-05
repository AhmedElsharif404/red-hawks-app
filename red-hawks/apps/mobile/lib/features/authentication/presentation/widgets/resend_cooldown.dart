import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/onboarding_flow_controller.dart';

/// Rebuilds once per second while a resend cooldown is running.
class ResendCooldown extends ConsumerStatefulWidget {
  const ResendCooldown({required this.builder, super.key});

  final Widget Function(BuildContext context, int secondsRemaining) builder;

  @override
  ConsumerState<ResendCooldown> createState() => _ResendCooldownState();
}

class _ResendCooldownState extends ConsumerState<ResendCooldown> {
  Timer? _timer;

  int _remaining() {
    final now = ref.read(onboardingClockProvider)();
    return ref.read(onboardingFlowProvider).resendSecondsRemaining(now);
  }

  void _syncTimer() {
    if (_remaining() > 0) {
      _timer ??= Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {});
        if (_remaining() == 0) {
          _timer?.cancel();
          _timer = null;
        }
      });
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(onboardingFlowProvider.select((s) => s.resendAvailableAt));
    _syncTimer();
    return widget.builder(context, _remaining());
  }
}
