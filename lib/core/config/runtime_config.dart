import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'runtime_config.g.dart';

typedef ImageFactory = ImageProvider Function(String url);

/// Side-effect switches that tests (and future flavours) can override:
/// network images, map tiles and image-derived colour schemes.
@immutable
class RuntimeConfig {
  const RuntimeConfig({
    this.imageFactory = _networkImage,
    this.mapTilesEnabled = true,
    this.dynamicThemeEnabled = true,
  });

  final ImageFactory imageFactory;
  final bool mapTilesEnabled;
  final bool dynamicThemeEnabled;

  static ImageProvider _networkImage(String url) =>
      CachedNetworkImageProvider(url);
}

@Riverpod(keepAlive: true)
RuntimeConfig runtimeConfig(Ref ref) => const RuntimeConfig();
