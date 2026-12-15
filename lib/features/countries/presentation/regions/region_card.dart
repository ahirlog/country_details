import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/utils/formatters.dart';
import 'package:country_details/core/widgets/pressable_scale.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

String continentHeroTag(Continent c) => 'continent-${c.slug}';

/// Continent card whose photo drifts with a parallax effect while scrolling.
class RegionCard extends StatelessWidget {
  const RegionCard({required this.continent, this.summary, super.key});

  final Continent continent;
  final ContinentSummary? summary;

  static const height = 156.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final summary = this.summary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: PressableScale(
        child: SizedBox(
          height: height,
          child: Card(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: continentHeroTag(continent),
                  flightShuttleBuilder: (_, _, _, _, _) =>
                      Image.asset(continent.imageAsset, fit: BoxFit.cover),
                  child: _ParallaxImage(asset: continent.imageAsset),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xCC000000), Color(0x11000000)],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        continent.label,
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      if (summary != null)
                        Text(
                          '${l10n.countriesCount(summary.countries)}'
                          '${summary.population > 0 ? ' · ${l10n.peopleCount(Formatters.compact(summary.population))}' : ''}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                    ],
                  ),
                ),
                const Positioned(
                  right: 16,
                  top: 16,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white24,
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    onTap: () => context.push(AppRoutes.region(continent)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ParallaxImage extends StatefulWidget {
  const _ParallaxImage({required this.asset});

  final String asset;

  @override
  State<_ParallaxImage> createState() => _ParallaxImageState();
}

class _ParallaxImageState extends State<_ParallaxImage> {
  final _imageKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final scrollable = Scrollable.maybeOf(context);
    final image = Image.asset(
      widget.asset,
      key: _imageKey,
      fit: BoxFit.cover,
      cacheWidth: 1080,
    );
    if (scrollable == null) return image;
    return Flow(
      delegate: _ParallaxFlowDelegate(
        scrollable: scrollable,
        listItemContext: context,
        imageKey: _imageKey,
      ),
      children: [image],
    );
  }
}

/// The image is taller than the card and slides at a different speed from
/// the list (Flutter cookbook parallax pattern, paint-only: no relayout).
class _ParallaxFlowDelegate extends FlowDelegate {
  _ParallaxFlowDelegate({
    required this.scrollable,
    required this.listItemContext,
    required this.imageKey,
  }) : super(repaint: scrollable.position);

  final ScrollableState scrollable;
  final BuildContext listItemContext;
  final GlobalKey imageKey;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) =>
      BoxConstraints.tightFor(width: constraints.maxWidth);

  @override
  void paintChildren(FlowPaintingContext context) {
    final scrollBox = scrollable.context.findRenderObject();
    final itemBox = listItemContext.findRenderObject();
    final imageBox = imageKey.currentContext?.findRenderObject();
    if (scrollBox is! RenderBox ||
        itemBox is! RenderBox ||
        imageBox is! RenderBox ||
        !itemBox.attached) {
      context.paintChild(0);
      return;
    }
    final itemOffset = itemBox.localToGlobal(
      itemBox.size.centerLeft(Offset.zero),
      ancestor: scrollBox,
    );
    final viewport = scrollable.position.viewportDimension;
    final fraction = (itemOffset.dy / viewport).clamp(0.0, 1.0);
    final rect = Alignment(
      0,
      fraction * 2 - 1,
    ).inscribe(imageBox.size, Offset.zero & context.size);
    context.paintChild(
      0,
      transform: Transform.translate(offset: Offset(0, rect.top)).transform,
    );
  }

  @override
  bool shouldRepaint(_ParallaxFlowDelegate oldDelegate) =>
      scrollable != oldDelegate.scrollable ||
      listItemContext != oldDelegate.listItemContext ||
      imageKey != oldDelegate.imageKey;
}
