import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Animation utilities for demo_prj_2
/// Provides reusable animation patterns using flutter_animate
class AppAnimations {
  AppAnimations._(); // Private constructor to prevent instantiation

  /// Fade in down animation - modern and snappy
  /// Duration: 450ms with easeOutCubic curve
  static List<Effect<dynamic>> fadeInDown({Duration? offset}) {
    return [
      FadeEffect(
        duration: 450.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
      SlideEffect(
        begin: const Offset(0, -0.08),
        end: Offset.zero,
        duration: 450.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
    ];
  }

  /// Slide in left animation - fast and responsive
  /// Duration: 380ms with easeOutCubic curve
  static List<Effect<dynamic>> slideInLeft({Duration? offset}) {
    return [
      SlideEffect(
        begin: const Offset(-0.15, 0),
        end: Offset.zero,
        duration: 380.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
    ];
  }

  /// Fade in effect - snappy fade entrance
  /// Duration: 350ms
  static List<Effect<dynamic>> fadeIn({Duration? offset}) {
    return [
      FadeEffect(
        duration: 350.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
    ];
  }

  /// Scale fade in effect - combines fade and scale with snap
  /// Duration: 420ms
  static List<Effect<dynamic>> scaleFadeIn({Duration? offset}) {
    return [
      FadeEffect(
        duration: 420.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
      ScaleEffect(
        begin: const Offset(0.85, 0.85),
        end: const Offset(1.0, 1.0),
        duration: 420.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
    ];
  }

  /// Bounce effect - snappy and interactive
  /// Duration: 300ms with elasticOut
  static List<Effect<dynamic>> bounce({Duration? offset}) {
    return [
      ScaleEffect(
        begin: const Offset(0.95, 0.95),
        end: const Offset(1.08, 1.08),
        duration: 150.ms,
        delay: offset ?? 0.ms,
        curve: Curves.elasticOut,
      ),
      ScaleEffect(
        begin: const Offset(1.08, 1.08),
        end: const Offset(1.0, 1.0),
        duration: 150.ms,
        delay: (offset ?? 0.ms) + 150.ms,
        curve: Curves.easeOutCubic,
      ),
    ];
  }

  /// Pulse animation - for attention grabbing
  /// Duration: 600ms
  static List<Effect<dynamic>> pulse({Duration? offset}) {
    return [
      ScaleEffect(
        begin: const Offset(1.0, 1.0),
        end: const Offset(1.03, 1.03),
        duration: 600.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeInOut,
      ),
    ];
  }

  /// Slide in up animation - bottom to top
  /// Duration: 380ms
  static List<Effect<dynamic>> slideInUp({Duration? offset}) {
    return [
      SlideEffect(
        begin: const Offset(0, 0.1),
        end: Offset.zero,
        duration: 380.ms,
        delay: offset ?? 0.ms,
        curve: Curves.easeOutCubic,
      ),
    ];
  }
}

/// Extension for easy animation application
extension AnimateX on Widget {
  /// Apply fade in down animation
  Widget fadeInDown({Duration? offset}) {
    return animate(effects: AppAnimations.fadeInDown(offset: offset));
  }

  /// Apply slide in left animation
  Widget slideInLeft({Duration? offset}) {
    return animate(effects: AppAnimations.slideInLeft(offset: offset));
  }

  /// Apply fade in animation
  Widget fadeIn({Duration? offset}) {
    return animate(effects: AppAnimations.fadeIn(offset: offset));
  }

  /// Apply scale fade in animation
  Widget scaleFadeIn({Duration? offset}) {
    return animate(effects: AppAnimations.scaleFadeIn(offset: offset));
  }

  /// Apply bounce animation
  Widget bounce({Duration? offset}) {
    return animate(effects: AppAnimations.bounce(offset: offset));
  }

  /// Apply pulse animation
  Widget pulse({Duration? offset}) {
    return animate(effects: AppAnimations.pulse(offset: offset));
  }

  /// Apply slide in up animation
  Widget slideInUp({Duration? offset}) {
    return animate(effects: AppAnimations.slideInUp(offset: offset));
  }

  /// Helper to use animate with effects list
  Widget animate({required List<Effect<dynamic>> effects}) {
    return Animate(
      effects: effects,
      child: this,
    );
  }
}
