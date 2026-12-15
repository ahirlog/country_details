import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/presentation/regions/region_card.dart';
import 'package:country_details/features/countries/presentation/widgets/country_query_bar.dart';
import 'package:country_details/features/countries/presentation/widgets/country_results_sliver.dart';
import 'package:country_details/features/countries/presentation/widgets/refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Countries of one continent, with search, sort and filters.
class CountriesScreen extends ConsumerWidget {
  const CountriesScreen({required this.continent, super.key});

  final Continent continent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = continent.slug;
    return Scaffold(
      body: RefreshIndicator(
        edgeOffset: 200,
        onRefresh: () => refreshCountryData(context, ref),
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverAppBar(
              pinned: true,
              stretch: true,
              expandedHeight: 200,
              foregroundColor: Colors.white,
              backgroundColor: Theme.of(context).colorScheme.inverseSurface,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  continent.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                stretchModes: const [
                  StretchMode.zoomBackground,
                  StretchMode.fadeTitle,
                ],
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: continentHeroTag(continent),
                      child: Image.asset(
                        continent.imageAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x66000000),
                            Color(0x00000000),
                            Color(0xAA000000),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: CountryQueryHeaderDelegate(scope: scope),
            ),
            CountryResultsSliver(scope: scope, branchRoot: AppRoutes.explore),
          ],
        ),
      ),
    );
  }
}
