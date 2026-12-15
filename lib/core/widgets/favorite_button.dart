import 'dart:math' as math;

import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/features/favorites/application/favorites_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Heart toggle with a bounce and a particle burst when favourited.
class FavoriteButton extends ConsumerStatefulWidget {
  const FavoriteButton({
    required this.code,
    this.size = 24,
    this.inactiveColor,
    super.key,
  });

  final String code;
  final double size;
  final Color? inactiveColor;

  @override
  ConsumerState<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends ConsumerState<FavoriteButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: Motion.extraLong,
  );

  @override
  void dispose() {
    _burst.dispose();
    super.dispose();
  }

  void _toggle() {
    final added = ref
        .read(favoritesControllerProvider.notifier)
        .toggle(widget.code);
    if (added) {
      HapticFeedback.lightImpact();
      if (!context.reduceMotion) _burst.forward(from: 0);
    } else {
      HapticFeedback.selectionClick();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = ref.watch(
      favoritesControllerProvider.select((f) => f.contains(widget.code)),
    );
    final l10n = AppLocalizations.of(context);
    const activeColor = Color(0xFFE53950);
    final inactive =
        widget.inactiveColor ?? Theme.of(context).colorScheme.onSurfaceVariant;

    return IconButton(
      tooltip: isFavorite ? l10n.favoriteRemove : l10n.favoriteAdd,
      onPressed: _toggle,
      icon: CustomPaint(
        painter: _BurstPainter(_burst, activeColor),
        child: AnimatedSwitcher(
          duration: context.motion(Motion.long),
          switchInCurve: Motion.bounce,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            key: ValueKey(isFavorite),
            size: widget.size,
            color: isFavorite ? activeColor : inactive,
          ),
        ),
      ),
    );
  }
}

class _BurstPainter extends CustomPainter {
  _BurstPainter(this.animation, this.color) : super(repaint: animation);

  final Animation<double> animation;
  final Color color;

  static const _particles = 10;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    if (t == 0 || t == 1) return;
    final center = size.center(Offset.zero);
    final eased = Curves.easeOutCubic.transform(t);
    final paint = Paint()..color = color.withValues(alpha: 1 - t);

    // Expanding ring.
    canvas.drawCircle(
      center,
      size.width * 0.4 + eased * size.width * 0.6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 * (1 - t)
        ..color = color.withValues(alpha: (1 - t) * 0.6),
    );
    // Particles flying outwards.
    for (var i = 0; i < _particles; i++) {
      final angle = (i / _particles) * 2 * math.pi;
      final distance = size.width * (0.5 + eased * 0.9);
      final offset =
          center + Offset(math.cos(angle), math.sin(angle)) * distance;
      canvas.drawCircle(offset, 2.5 * (1 - t) + 0.5, paint);
    }
  }

  @override
  bool shouldRepaint(_BurstPainter oldDelegate) => false;
}
