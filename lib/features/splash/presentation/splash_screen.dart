import 'dart:async';

import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/theme/app_colors.dart';
import 'package:country_details/core/widgets/error_view.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/settings/application/settings_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Animated brand intro. Stays until both the data is ready and the intro
/// has played, then hands over to Explore. No dangling timers.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Object? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    setState(() => _error = null);
    final minimum = context.reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 1700);
    try {
      await Future.wait([
        ref.read(countriesControllerProvider.future),
        Future<void>.delayed(minimum),
      ]);
    } on Object catch (e) {
      if (mounted) setState(() => _error = e);
      return;
    }
    if (!mounted) return;
    // Background refresh of live data (no-op without an API key).
    unawaited(ref.read(syncControllerProvider.notifier).revalidateIfStale());
    context.go(AppRoutes.explore);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = AppLocalizations.of(context);
    final animate = !context.reduceMotion;

    if (_error != null) {
      return Scaffold(
        body: ErrorView(
          error: _error!,
          onRetry: () {
            ref.invalidate(countriesControllerProvider);
            _start();
          },
        ),
      );
    }

    Widget globe = Icon(Icons.public_rounded, size: 96, color: colors.accent);
    final Widget word = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (i, letter) in 'COUNTRY'.split('').indexed)
          Text(
            letter,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              shadows: [Shadow(blurRadius: 12, color: Colors.black38)],
            ),
          ).maybeAnimate(
            enabled: animate,
            (w) => w
                .animate(delay: 350.ms + 60.ms * i)
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.6, end: 0, curve: Motion.emphasized),
          ),
      ],
    );
    Widget details = Text(
      'DETAILS',
      style: TextStyle(
        color: colors.accent,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        letterSpacing: 10,
      ),
    );
    Widget tagline = Text(
      l10n.splashTagline,
      style: const TextStyle(color: Colors.white70, fontSize: 14),
    );

    if (animate) {
      globe = globe
          .animate()
          .scale(
            begin: const Offset(0.4, 0.4),
            duration: 900.ms,
            curve: Motion.bounce,
          )
          .rotate(begin: -0.25, duration: 900.ms, curve: Motion.emphasized)
          .fadeIn(duration: 300.ms)
          .then()
          .shimmer(duration: 1200.ms, color: Colors.white54);
      details = details
          .animate(delay: 850.ms)
          .fadeIn(duration: 500.ms)
          .slideY(begin: 0.8, end: 0, curve: Motion.emphasized);
      tagline = tagline.animate(delay: 1100.ms).fadeIn(duration: 600.ms);
    }

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors.heroGradient,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              globe,
              const SizedBox(height: 24),
              word,
              details,
              const SizedBox(height: 16),
              tagline,
              const Spacer(flex: 3),
              SizedBox(
                width: 120,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    minHeight: 3,
                    color: colors.accent,
                    backgroundColor: Colors.white12,
                  ),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}
