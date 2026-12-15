import 'package:country_details/features/countries/domain/country_query.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

extension CountrySortLabel on CountrySort {
  String label(AppLocalizations l10n) => switch (this) {
    CountrySort.name => l10n.sortName,
    CountrySort.population => l10n.sortPopulation,
    CountrySort.area => l10n.sortArea,
    CountrySort.density => l10n.sortDensity,
  };

  IconData get icon => switch (this) {
    CountrySort.name => Icons.sort_by_alpha_rounded,
    CountrySort.population => Icons.people_alt_rounded,
    CountrySort.area => Icons.square_foot_rounded,
    CountrySort.density => Icons.grid_view_rounded,
  };
}

extension CountryFilterLabel on CountryFilter {
  String label(AppLocalizations l10n) => switch (this) {
    CountryFilter.landlocked => l10n.filterLandlocked,
    CountryFilter.island => l10n.filterIsland,
    CountryFilter.sovereign => l10n.filterSovereign,
    CountryFilter.unMember => l10n.filterUnMember,
    CountryFilter.eu => l10n.filterEu,
    CountryFilter.g20 => l10n.filterG20,
    CountryFilter.nato => l10n.filterNato,
    CountryFilter.commonwealth => l10n.filterCommonwealth,
  };
}
