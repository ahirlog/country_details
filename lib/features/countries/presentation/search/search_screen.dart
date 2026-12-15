import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/features/countries/application/country_query_providers.dart';
import 'package:country_details/features/countries/presentation/regions/regions_screen.dart';
import 'package:country_details/features/countries/presentation/widgets/country_query_bar.dart';
import 'package:country_details/features/countries/presentation/widgets/country_results_sliver.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

/// Search across every country.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(AppLocalizations.of(context).navExplore),
          ),
          const SliverPersistentHeader(
            pinned: true,
            delegate: CountryQueryHeaderDelegate(
              scope: allScope,
              autofocus: true,
              heroTag: RegionsScreen.searchHeroTag,
            ),
          ),
          const CountryResultsSliver(
            scope: allScope,
            branchRoot: AppRoutes.explore,
          ),
        ],
      ),
    );
  }
}
