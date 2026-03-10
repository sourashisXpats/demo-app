import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Lightweight compatibility shim for a subset of `flutter_animator` API used
/// in this project. This allows keeping the original `FadeInDown` / `FadeInUp`
/// widget usage while relying on `flutter_animate` under the hood.

class AnimationPreferences {
  final Duration? duration;
  final Duration? delay;

  const AnimationPreferences({this.duration, this.delay});
}

/// Fade-in from top animation (replaces `FadeInDown` from flutter_animator)
class FadeInDown extends StatelessWidget {
  final Widget child;
  final AnimationPreferences? preferences;

  const FadeInDown({required this.child, this.preferences, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final duration = preferences?.duration ?? const Duration(milliseconds: 450);
    final delay = preferences?.delay ?? Duration.zero;

    return Animate(
      effects: [
        FadeEffect(duration: duration.inMilliseconds.ms, delay: delay.inMilliseconds.ms, curve: Curves.easeOutCubic),
        SlideEffect(begin: const Offset(0, -0.08), end: Offset.zero, duration: duration.inMilliseconds.ms, delay: delay.inMilliseconds.ms, curve: Curves.easeOutCubic),
      ],
      child: child,
    );
  }
}

/// Fade-in from bottom animation (replaces `FadeInUp` from flutter_animator)
class FadeInUp extends StatelessWidget {
  final Widget child;
  final AnimationPreferences? preferences;

  const FadeInUp({required this.child, this.preferences, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final duration = preferences?.duration ?? const Duration(milliseconds: 350);
    final delay = preferences?.delay ?? Duration.zero;

    return Animate(
      effects: [
        FadeEffect(duration: duration.inMilliseconds.ms, delay: delay.inMilliseconds.ms, curve: Curves.easeOutCubic),
        SlideEffect(begin: const Offset(0, 0.08), end: Offset.zero, duration: duration.inMilliseconds.ms, delay: delay.inMilliseconds.ms, curve: Curves.easeOutCubic),
      ],
      child: child,
    );
  }
}

