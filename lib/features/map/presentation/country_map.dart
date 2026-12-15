import 'dart:math' as math;

import 'package:animations/animations.dart';
import 'package:country_details/core/config/env.dart';
import 'package:country_details/core/config/runtime_config.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

/// Zoom that frames a country of [areaKm2] in a phone-sized viewport.
double zoomForArea(double areaKm2) => areaKm2 <= 0
    ? 5
    : (math.log(15000 / math.sqrt(areaKm2)) / math.ln2).clamp(2.0, 11.0);

LatLng _latLng(GeoPoint p) => LatLng(p.lat, p.lng);

/// Map preview on the details screen. Flies from a world view to the
/// country, and opens a full-screen interactive map with a container
/// transform.
class CountryMapCard extends ConsumerWidget {
  const CountryMapCard({
    required this.country,
    this.neighbours = const [],
    super.key,
  });

  final Country country;
  final List<Country> neighbours;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final tiles = ref.watch(runtimeConfigProvider).mapTilesEnabled;

    return OpenContainer(
      transitionDuration: context.motion(Motion.long),
      closedElevation: 0,
      closedColor: scheme.surfaceContainerLow,
      openColor: scheme.surface,
      middleColor: scheme.surface,
      closedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      openBuilder: (context, close) => _FullScreenMap(
        country: country,
        neighbours: neighbours,
        tilesEnabled: tiles,
      ),
      closedBuilder: (context, open) => SizedBox(
        height: 220,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AbsorbPointer(
              child: _FlyingMap(country: country, tilesEnabled: tiles),
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: FilledButton.tonalIcon(
                onPressed: open,
                icon: const Icon(Icons.open_in_full_rounded, size: 18),
                label: Text(l10n.openMap),
              ),
            ),
            Positioned.fill(
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(onTap: open),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlyingMap extends StatefulWidget {
  const _FlyingMap({required this.country, required this.tilesEnabled});

  final Country country;
  final bool tilesEnabled;

  @override
  State<_FlyingMap> createState() => _FlyingMapState();
}

class _FlyingMapState extends State<_FlyingMap>
    with SingleTickerProviderStateMixin {
  final _map = MapController();
  late final AnimationController _fly = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );

  LatLng get _target => _latLng(widget.country.center!);
  double get _targetZoom => zoomForArea(widget.country.areaKm2);

  @override
  void dispose() {
    _fly.dispose();
    _map.dispose();
    super.dispose();
  }

  void _onReady() {
    if (context.reduceMotion) {
      _map.move(_target, _targetZoom);
      return;
    }
    final start = LatLng(_target.latitude * 0.3, _target.longitude);
    final curved = CurvedAnimation(parent: _fly, curve: Curves.easeInOutCubic);
    _fly.addListener(() {
      final t = curved.value;
      _map.move(
        LatLng(
          start.latitude + (_target.latitude - start.latitude) * t,
          start.longitude + (_target.longitude - start.longitude) * t,
        ),
        1.2 + (_targetZoom - 1.2) * t,
      );
    });
    Future<void>.delayed(const Duration(milliseconds: 350), () {
      if (mounted) _fly.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.tilesEnabled) {
      return _MapPlaceholder(country: widget.country);
    }
    return FlutterMap(
      mapController: _map,
      options: MapOptions(
        initialCenter: LatLng(_target.latitude * 0.3, _target.longitude),
        initialZoom: 1.2,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
        onMapReady: _onReady,
      ),
      children: [
        _tileLayer(),
        MarkerLayer(markers: _countryMarkers(context, widget.country)),
        SimpleAttributionLayer(
          alignment: Alignment.bottomLeft,
          builder: (_) => const Text('© OpenStreetMap'),
        ),
      ],
    );
  }
}

class _FullScreenMap extends StatelessWidget {
  const _FullScreenMap({
    required this.country,
    required this.neighbours,
    required this.tilesEnabled,
  });

  final Country country;
  final List<Country> neighbours;
  final bool tilesEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('${country.flagEmoji}  ${country.name}'),
        leading: IconButton(
          tooltip: l10n.closeMap,
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: !tilesEnabled
          ? _MapPlaceholder(country: country)
          : FlutterMap(
              options: MapOptions(
                initialCenter: _latLng(country.center!),
                initialZoom: zoomForArea(country.areaKm2),
                minZoom: 1.5,
                maxZoom: 16,
              ),
              children: [
                _tileLayer(),
                MarkerLayer(
                  markers: [
                    for (final n in neighbours)
                      if (n.center != null)
                        Marker(
                          point: _latLng(n.center!),
                          width: 140,
                          height: 32,
                          child: _MapLabel(text: '${n.flagEmoji} ${n.name}'),
                        ),
                    ..._countryMarkers(context, country),
                  ],
                ),
                SafeArea(
                  child: SimpleAttributionLayer(
                    builder: (_) => Text(l10n.attributionMap),
                  ),
                ),
              ],
            ),
    );
  }
}

TileLayer _tileLayer() => TileLayer(
  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
  userAgentPackageName: Env.appPackageName,
  maxZoom: 19,
);

List<Marker> _countryMarkers(BuildContext context, Country country) {
  final scheme = Theme.of(context).colorScheme;
  final capital = country.capitals.firstOrNull;
  return [
    if (capital?.location != null)
      Marker(
        point: _latLng(capital!.location!),
        width: 40,
        height: 40,
        alignment: Alignment.topCenter,
        child: Icon(Icons.location_on_rounded, color: scheme.primary, size: 40),
      )
    else if (country.center != null)
      Marker(
        point: _latLng(country.center!),
        width: 48,
        height: 48,
        child: _Pulse(color: scheme.primary),
      ),
  ];
}

class _MapLabel extends StatelessWidget {
  const _MapLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: scheme.surface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black26)],
        ),
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ),
    );
  }
}

class _Pulse extends StatefulWidget {
  const _Pulse({required this.color});

  final Color color;

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 12 + 36 * _c.value,
            height: 12 + 36 * _c.value,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.color.withValues(alpha: 0.4 * (1 - _c.value)),
            ),
          ),
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.color,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.secondaryContainer,
      child: Center(
        child: Icon(
          Icons.map_rounded,
          size: 56,
          color: scheme.onSecondaryContainer,
        ),
      ),
    );
  }
}
