import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../gen/assets.gen.dart';

class HourglassLoadingAnimation extends StatefulWidget {
  final double size;
  final bool repeat;
  final bool showRipple;
  final Color backgroundColor;
  final Color rippleColor;
  final int rippleCount;
  final int rippleDurationMillis;
  final double rippleScale;
  final bool isRippleEffectEnabled;

  const HourglassLoadingAnimation({
    super.key,
    required this.size,
    this.repeat = true,
    this.showRipple = true,
    this.backgroundColor = const Color(0x1A00897B),
    this.rippleColor = const Color(0xFF00897B),
    this.rippleCount = 2,
    this.rippleDurationMillis = 1200,
    this.rippleScale = 1.6,
    this.isRippleEffectEnabled = false,
  });

  @override
  State<HourglassLoadingAnimation> createState() =>
      _HourglassLoadingAnimationState();
}

class _HourglassLoadingAnimationState extends State<HourglassLoadingAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.rippleDurationMillis),
    )..addListener(() {
        if (mounted) setState(() {});
      });

    if (widget.showRipple && widget.rippleCount > 0) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant HourglassLoadingAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rippleDurationMillis != widget.rippleDurationMillis) {
      _controller.duration =
          Duration(milliseconds: widget.rippleDurationMillis);
      if (_controller.isAnimating) _controller.repeat();
    }

    if (oldWidget.showRipple != widget.showRipple ||
        oldWidget.rippleCount != widget.rippleCount) {
      if (widget.showRipple && widget.rippleCount > 0) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _rippleProgress(int index) {
    if (widget.rippleCount <= 1) return _controller.value;
    final phase = index / widget.rippleCount;
    final raw = _controller.value + phase;
    return raw - raw.floorToDouble();
  }

  @override
  Widget build(BuildContext context) {
    final outerSize =
        widget.showRipple ? widget.size * widget.rippleScale : widget.size;

    return SizedBox(
        width: outerSize,
        height: outerSize,
        child: widget.isRippleEffectEnabled == true
            ? AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: outerSize,
                height: outerSize,
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  borderRadius: BorderRadius.circular(outerSize / 2),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (widget.showRipple && widget.rippleCount > 0)
                      for (int i = 0; i < widget.rippleCount; i++)
                        _buildRipple(i),
                    Center(
                      child: SizedBox(
                        width: widget.size,
                        height: widget.size,
                        child: Lottie.asset(
                          Assets.animations.sandyLoading.path,
                          fit: BoxFit.contain,
                          width: widget.size,
                          height: widget.size,
                          repeat: widget.repeat,
                          animate: true,
                          reverse: false,
                          frameRate: FrameRate(220),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Center(
                child: SizedBox(
                  width: widget.size,
                  height: widget.size,
                  child: Lottie.asset(
                    Assets.animations.sandyLoading.path,
                    fit: BoxFit.contain,
                    width: widget.size,
                    height: widget.size,
                    repeat: widget.repeat,
                    animate: true,
                    reverse: false,
                    frameRate: FrameRate(220),
                  ),
                ),
              ));
  }

  Widget _buildRipple(int index) {
    final t = _rippleProgress(index);
    final minScale = 0.3;
    final maxScale = widget.rippleScale;
    final scale = minScale + (maxScale - minScale) * t;
    final opacity = (1.0 - t).clamp(0.0, 1.0) * 0.45;

    final color = widget.rippleColor.withAlpha((opacity * 255).round());

    final circleSize = widget.size * scale;

    return Center(
      child: Container(
        width: circleSize,
        height: circleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
