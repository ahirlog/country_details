import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Motion tokens. Use these instead of ad-hoc durations so the whole app
/// moves with one rhythm, and so "reduce motion" is honoured everywhere.
abstract final class Motion {
  static const short = Duration(milliseconds: 150);
  static const medium = Duration(milliseconds: 300);
  static const long = Duration(milliseconds: 500);
  static const extraLong = Duration(milliseconds: 800);
  static const stagger = Duration(milliseconds: 45);

  static const standard = Curves.easeOutCubic;
  static const emphasized = Easing.emphasizedDecelerate;
  static const bounce = Curves.elasticOut;

  /// How many list items get a staggered entrance. Items beyond the first
  /// viewport appear without delay so fast scrolling never waits.
  static const maxStaggeredItems = 10;
}

extension MotionContext on BuildContext {
  /// True when the OS asks for reduced motion.
  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;

  /// [duration], or zero when reduced motion is on.
  Duration motion(Duration duration) => reduceMotion ? Duration.zero : duration;
}

extension EntranceAnimation on Widget {
  /// Fade + slide-up entrance, staggered by [index]. No-op under reduced
  /// motion.
  Widget entrance(
    BuildContext context, {
    int index = 0,
    double offsetY = 0.12,
    Duration? delay,
  }) {
    if (context.reduceMotion) return this;
    final step = index.clamp(0, Motion.maxStaggeredItems);
    return animate(delay: delay ?? Motion.stagger * step)
        .fadeIn(duration: Motion.long, curve: Motion.standard)
        .slideY(
          begin: offsetY,
          end: 0,
          duration: Motion.long,
          curve: Motion.emphasized,
        );
  }
}

extension MaybeAnimate on Widget {
  /// Applies [effects] only when [enabled].
  Widget maybeAnimate(
    Widget Function(Widget widget) effects, {
    required bool enabled,
  }) => enabled ? effects(this) : this;
}

/// [AnimatedSize] that steps instantly under reduced motion. A zero-duration
/// AnimatedSize re-dirties itself during layout, so it is skipped entirely.
class MotionSize extends StatelessWidget {
  const MotionSize({
    required this.child,
    this.duration = Motion.medium,
    this.alignment = Alignment.center,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return child;
    return AnimatedSize(
      duration: duration,
      curve: Motion.standard,
      alignment: alignment,
      child: child,
    );
  }
}
