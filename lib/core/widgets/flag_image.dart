import 'package:country_details/core/config/runtime_config.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A rounded flag that fades in once decoded and falls back to the emoji
/// flag when the image can't load (offline, CDN miss).
class FlagImage extends ConsumerWidget {
  const FlagImage({
    required this.url,
    this.emoji = '',
    this.lowResUrl,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(10)),
    this.fit = BoxFit.cover,
    super.key,
  });

  final String url;
  final String emoji;

  /// Shown (already cached, typically) while [url] loads.
  final String? lowResUrl;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageFactory = ref.watch(runtimeConfigProvider).imageFactory;
    final scheme = Theme.of(context).colorScheme;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final Widget emojiBox = ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: FittedBox(
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Text(emoji, style: const TextStyle(fontSize: 32)),
          ),
        ),
      ),
    );
    final placeholder = lowResUrl == null
        ? emojiBox
        : Image(
            image: imageFactory(lowResUrl!),
            fit: fit,
            width: width,
            height: height,
            errorBuilder: (_, _, _) => emojiBox,
          );

    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: borderRadius,
        child: SizedBox(
          width: width,
          height: height,
          child: Image(
            image: ResizeImage.resizeIfNeeded(
              width != null && width!.isFinite ? (width! * dpr).round() : null,
              null,
              imageFactory(url),
            ),
            fit: fit,
            width: width,
            height: height,
            gaplessPlayback: true,
            frameBuilder: (context, child, frame, wasSync) {
              if (wasSync) return child;
              return Stack(
                fit: StackFit.passthrough,
                children: [
                  placeholder,
                  AnimatedOpacity(
                    opacity: frame == null ? 0 : 1,
                    duration: context.motion(Motion.medium),
                    curve: Motion.standard,
                    child: child,
                  ),
                ],
              );
            },
            errorBuilder: (_, _, _) => emojiBox,
          ),
        ),
      ),
    );
  }
}

/// Keeps a Hero flag's corner radius smooth while it flies between a small
/// rounded thumbnail and a full-bleed header.
Widget flagFlightShuttle(
  BuildContext flightContext,
  Animation<double> animation,
  HeroFlightDirection direction,
  BuildContext fromHeroContext,
  BuildContext toHeroContext,
) {
  final toHero = toHeroContext.widget as Hero;
  final radius = Tween<double>(
    begin: 10,
    end: 0,
  ).animate(CurvedAnimation(parent: animation, curve: Motion.standard));
  return AnimatedBuilder(
    animation: radius,
    builder: (context, child) => ClipRRect(
      borderRadius: BorderRadius.circular(radius.value),
      child: child,
    ),
    child: toHero.child,
  );
}
