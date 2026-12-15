// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Country Details';

  @override
  String get splashTagline => 'Every country. One tap away.';

  @override
  String get navExplore => 'Explore';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navCompare => 'Compare';

  @override
  String get exploreTitle => 'Explore';

  @override
  String get exploreHeadline => 'Discover the world';

  @override
  String get statCountries => 'Countries';

  @override
  String get statPeople => 'People';

  @override
  String get statContinents => 'Continents';

  @override
  String get searchCountriesHint => 'Search countries, capitals, codes…';

  @override
  String get continentsHeader => 'Continents';

  @override
  String get recentlyViewed => 'Recently viewed';

  @override
  String get clear => 'Clear';

  @override
  String countriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries',
      one: '1 country',
      zero: 'No countries',
    );
    return '$_temp0';
  }

  @override
  String peopleCount(String value) {
    return '$value people';
  }

  @override
  String get populationLabel => 'Population';

  @override
  String get areaLabel => 'Area';

  @override
  String get densityLabel => 'Density';

  @override
  String get timezonesLabel => 'Time zones';

  @override
  String get capitalLabel => 'Capital';

  @override
  String get regionLabel => 'Region';

  @override
  String get subregionLabel => 'Subregion';

  @override
  String get continentLabel => 'Continent';

  @override
  String get coordinatesLabel => 'Coordinates';

  @override
  String get landlockedLabel => 'Landlocked';

  @override
  String get bordersLabel => 'Borders';

  @override
  String get languagesLabel => 'Languages';

  @override
  String get demonymLabel => 'Demonym';

  @override
  String get drivingSideLabel => 'Drives on the';

  @override
  String get startOfWeekLabel => 'Week starts';

  @override
  String get currenciesLabel => 'Currencies';

  @override
  String get callingCodesLabel => 'Calling code';

  @override
  String get tldLabel => 'Internet domain';

  @override
  String get isoCodesLabel => 'ISO codes';

  @override
  String get governmentLabel => 'Government';

  @override
  String get sectionOverview => 'Overview';

  @override
  String get sectionGeography => 'Geography';

  @override
  String get sectionPeople => 'People & culture';

  @override
  String get sectionEconomy => 'Economy & codes';

  @override
  String get sectionMemberships => 'Memberships';

  @override
  String get sectionNeighbours => 'Neighbouring countries';

  @override
  String get sectionFlag => 'About the flag';

  @override
  String get sectionMap => 'On the map';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get notAvailable => '—';

  @override
  String get drivingSideLeft => 'Left';

  @override
  String get drivingSideRight => 'Right';

  @override
  String get badgeSovereign => 'Sovereign';

  @override
  String get badgeUnMember => 'UN member';

  @override
  String get badgeLandlocked => 'Landlocked';

  @override
  String get badgeIsland => 'Island';

  @override
  String get actionShare => 'Share';

  @override
  String get actionWikipedia => 'Wikipedia';

  @override
  String get actionMaps => 'Maps';

  @override
  String get actionOfficialSite => 'Website';

  @override
  String get actionAddToCompare => 'Compare';

  @override
  String get actionInCompare => 'Comparing';

  @override
  String get favoriteAdd => 'Add to favorites';

  @override
  String get favoriteRemove => 'Remove from favorites';

  @override
  String get openMap => 'Open map';

  @override
  String get closeMap => 'Close map';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmptyTitle => 'No favorites yet';

  @override
  String get favoritesEmptyMessage =>
      'Tap the heart on any country to keep it here.';

  @override
  String removedFromFavorites(String name) {
    return '$name removed from favorites';
  }

  @override
  String get undo => 'Undo';

  @override
  String get compareTitle => 'Compare';

  @override
  String get comparePick => 'Pick a country';

  @override
  String get compareEmptyMessage =>
      'Choose two countries to compare them side by side.';

  @override
  String get compareSwap => 'Swap';

  @override
  String get compareClear => 'Clear';

  @override
  String compareSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries selected',
      one: '1 country selected',
    );
    return '$_temp0';
  }

  @override
  String get compareNow => 'Compare';

  @override
  String get compareFull =>
      'Two countries are already selected. Replaced the oldest.';

  @override
  String get compareBorders => 'Neighbours';

  @override
  String get compareLanguages => 'Languages';

  @override
  String get compareTimezones => 'Time zones';

  @override
  String get compareFacts => 'Facts';

  @override
  String get compareRemove => 'Remove';

  @override
  String get sortTitle => 'Sort by';

  @override
  String get sortName => 'Name';

  @override
  String get sortPopulation => 'Population';

  @override
  String get sortArea => 'Area';

  @override
  String get sortDensity => 'Population density';

  @override
  String get sortAscending => 'Ascending';

  @override
  String get sortDescending => 'Descending';

  @override
  String get filterLandlocked => 'Landlocked';

  @override
  String get filterIsland => 'Island';

  @override
  String get filterSovereign => 'Sovereign';

  @override
  String get filterUnMember => 'UN member';

  @override
  String get filterEu => 'EU';

  @override
  String get filterG20 => 'G20';

  @override
  String get filterNato => 'NATO';

  @override
  String get filterCommonwealth => 'Commonwealth';

  @override
  String resultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get noResultsTitle => 'No countries found';

  @override
  String get noResultsMessage =>
      'Try a different search or remove some filters.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeSection => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get dataSection => 'Data';

  @override
  String get dataSource => 'Source';

  @override
  String get dataSourceSeed => 'Bundled dataset';

  @override
  String get dataSourceCache => 'Saved copy';

  @override
  String get dataSourceRemote => 'REST Countries (live)';

  @override
  String get dataUpdated => 'Last updated';

  @override
  String get refreshNow => 'Refresh now';

  @override
  String get refreshing => 'Refreshing…';

  @override
  String get apiKeyMissing =>
      'Add a REST Countries API key to enable live updates.';

  @override
  String get refreshSuccess => 'Country data updated';

  @override
  String get refreshThrottled => 'Data is already up to date.';

  @override
  String get attributionSection => 'Attribution';

  @override
  String get attributionCountries => 'Country data: REST Countries';

  @override
  String get attributionMap => 'Map data © OpenStreetMap contributors';

  @override
  String get offlineBanner => 'You\'re offline. Showing saved data.';

  @override
  String get errorNetwork => 'No internet connection.';

  @override
  String get errorTimeout => 'The server took too long to respond.';

  @override
  String get errorUnauthorized => 'The API key was rejected.';

  @override
  String get errorRateLimited => 'Too many requests. Try again in a moment.';

  @override
  String get errorServer => 'The server had a problem. Try again later.';

  @override
  String get errorParse => 'We couldn\'t read the country data.';

  @override
  String get errorCache => 'We couldn\'t load saved data.';

  @override
  String get errorMissingKey => 'Live updates need an API key.';

  @override
  String get retry => 'Retry';

  @override
  String get countryNotFound => 'Country not found';

  @override
  String densityValue(String value) {
    return '$value/km²';
  }

  @override
  String areaValue(String value) {
    return '$value km²';
  }

  @override
  String shareText(
    String name,
    String officialName,
    String capital,
    String region,
    String population,
    String languages,
    String link,
  ) {
    return '$name ($officialName)\nCapital: $capital\nRegion: $region\nPopulation: $population\nLanguages: $languages\n$link';
  }
}
