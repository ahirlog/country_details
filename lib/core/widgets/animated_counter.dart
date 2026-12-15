import 'package:country_details/core/motion/motion.dart';
import 'package:flutter/material.dart';

/// Counts up to [value] whenever it changes.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    required this.value,
    required this.format,
    this.style,
    this.duration = Motion.extraLong,
    super.key,
  });

  final num value;
  final String Function(num value) format;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: context.motion(duration),
      curve: Curves.easeOutExpo,
      builder: (context, v, _) => Text(
        format(v),
        style: style,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
