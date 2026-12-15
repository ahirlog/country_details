import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Country Details'**
  String get appTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Every country. One tap away.'**
  String get splashTagline;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get navCompare;

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreTitle;

  /// No description provided for @exploreHeadline.
  ///
  /// In en, this message translates to:
  /// **'Discover the world'**
  String get exploreHeadline;

  /// No description provided for @statCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get statCountries;

  /// No description provided for @statPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get statPeople;

  /// No description provided for @statContinents.
  ///
  /// In en, this message translates to:
  /// **'Continents'**
  String get statContinents;

  /// No description provided for @searchCountriesHint.
  ///
  /// In en, this message translates to:
  /// **'Search countries, capitals, codes…'**
  String get searchCountriesHint;

  /// No description provided for @continentsHeader.
  ///
  /// In en, this message translates to:
  /// **'Continents'**
  String get continentsHeader;

  /// No description provided for @recentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewed;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @countriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No countries} =1{1 country} other{{count} countries}}'**
  String countriesCount(int count);

  /// No description provided for @peopleCount.
  ///
  /// In en, this message translates to:
  /// **'{value} people'**
  String peopleCount(String value);

  /// No description provided for @populationLabel.
  ///
  /// In en, this message translates to:
  /// **'Population'**
  String get populationLabel;

  /// No description provided for @areaLabel.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get areaLabel;

  /// No description provided for @densityLabel.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get densityLabel;

  /// No description provided for @timezonesLabel.
  ///
  /// In en, this message translates to:
  /// **'Time zones'**
  String get timezonesLabel;

  /// No description provided for @capitalLabel.
  ///
  /// In en, this message translates to:
  /// **'Capital'**
  String get capitalLabel;

  /// No description provided for @regionLabel.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get regionLabel;

  /// No description provided for @subregionLabel.
  ///
  /// In en, this message translates to:
  /// **'Subregion'**
  String get subregionLabel;

  /// No description provided for @continentLabel.
  ///
  /// In en, this message translates to:
  /// **'Continent'**
  String get continentLabel;

  /// No description provided for @coordinatesLabel.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get coordinatesLabel;

  /// No description provided for @landlockedLabel.
  ///
  /// In en, this message translates to:
  /// **'Landlocked'**
  String get landlockedLabel;

  /// No description provided for @bordersLabel.
  ///
  /// In en, this message translates to:
  /// **'Borders'**
  String get bordersLabel;

  /// No description provided for @languagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languagesLabel;

  /// No description provided for @demonymLabel.
  ///
  /// In en, this message translates to:
  /// **'Demonym'**
  String get demonymLabel;

  /// No description provided for @drivingSideLabel.
  ///
  /// In en, this message translates to:
  /// **'Drives on the'**
  String get drivingSideLabel;

  /// No description provided for @startOfWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Week starts'**
  String get startOfWeekLabel;

  /// No description provided for @currenciesLabel.
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get currenciesLabel;

  /// No description provided for @callingCodesLabel.
  ///
  /// In en, this message translates to:
  /// **'Calling code'**
  String get callingCodesLabel;

  /// No description provided for @tldLabel.
  ///
  /// In en, this message translates to:
  /// **'Internet domain'**
  String get tldLabel;

  /// No description provided for @isoCodesLabel.
  ///
  /// In en, this message translates to:
  /// **'ISO codes'**
  String get isoCodesLabel;

  /// No description provided for @governmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Government'**
  String get governmentLabel;

  /// No description provided for @sectionOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get sectionOverview;

  /// No description provided for @sectionGeography.
  ///
  /// In en, this message translates to:
  /// **'Geography'**
  String get sectionGeography;

  /// No description provided for @sectionPeople.
  ///
  /// In en, this message translates to:
  /// **'People & culture'**
  String get sectionPeople;

  /// No description provided for @sectionEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy & codes'**
  String get sectionEconomy;

  /// No description provided for @sectionMemberships.
  ///
  /// In en, this message translates to:
  /// **'Memberships'**
  String get sectionMemberships;

  /// No description provided for @sectionNeighbours.
  ///
  /// In en, this message translates to:
  /// **'Neighbouring countries'**
  String get sectionNeighbours;

  /// No description provided for @sectionFlag.
  ///
  /// In en, this message translates to:
  /// **'About the flag'**
  String get sectionFlag;

  /// No description provided for @sectionMap.
  ///
  /// In en, this message translates to:
  /// **'On the map'**
  String get sectionMap;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get notAvailable;

  /// No description provided for @drivingSideLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get drivingSideLeft;

  /// No description provided for @drivingSideRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get drivingSideRight;

  /// No description provided for @badgeSovereign.
  ///
  /// In en, this message translates to:
  /// **'Sovereign'**
  String get badgeSovereign;

  /// No description provided for @badgeUnMember.
  ///
  /// In en, this message translates to:
  /// **'UN member'**
  String get badgeUnMember;

  /// No description provided for @badgeLandlocked.
  ///
  /// In en, this message translates to:
  /// **'Landlocked'**
  String get badgeLandlocked;

  /// No description provided for @badgeIsland.
  ///
  /// In en, this message translates to:
  /// **'Island'**
  String get badgeIsland;

  /// No description provided for @actionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get actionShare;

  /// No description provided for @actionWikipedia.
  ///
  /// In en, this message translates to:
  /// **'Wikipedia'**
  String get actionWikipedia;

  /// No description provided for @actionMaps.
  ///
  /// In en, this message translates to:
  /// **'Maps'**
  String get actionMaps;

  /// No description provided for @actionOfficialSite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get actionOfficialSite;

  /// No description provided for @actionAddToCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get actionAddToCompare;

  /// No description provided for @actionInCompare.
  ///
  /// In en, this message translates to:
  /// **'Comparing'**
  String get actionInCompare;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get favoriteRemove;

  /// No description provided for @openMap.
  ///
  /// In en, this message translates to:
  /// **'Open map'**
  String get openMap;

  /// No description provided for @closeMap.
  ///
  /// In en, this message translates to:
  /// **'Close map'**
  String get closeMap;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any country to keep it here.'**
  String get favoritesEmptyMessage;

  /// No description provided for @removedFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from favorites'**
  String removedFromFavorites(String name);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @compareTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compareTitle;

  /// No description provided for @comparePick.
  ///
  /// In en, this message translates to:
  /// **'Pick a country'**
  String get comparePick;

  /// No description provided for @compareEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose two countries to compare them side by side.'**
  String get compareEmptyMessage;

  /// No description provided for @compareSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get compareSwap;

  /// No description provided for @compareClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get compareClear;

  /// No description provided for @compareSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country selected} other{{count} countries selected}}'**
  String compareSelected(int count);

  /// No description provided for @compareNow.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compareNow;

  /// No description provided for @compareFull.
  ///
  /// In en, this message translates to:
  /// **'Two countries are already selected. Replaced the oldest.'**
  String get compareFull;

  /// No description provided for @compareBorders.
  ///
  /// In en, this message translates to:
  /// **'Neighbours'**
  String get compareBorders;

  /// No description provided for @compareLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get compareLanguages;

  /// No description provided for @compareTimezones.
  ///
  /// In en, this message translates to:
  /// **'Time zones'**
  String get compareTimezones;

  /// No description provided for @compareFacts.
  ///
  /// In en, this message translates to:
  /// **'Facts'**
  String get compareFacts;

  /// No description provided for @compareRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get compareRemove;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortTitle;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @sortPopulation.
  ///
  /// In en, this message translates to:
  /// **'Population'**
  String get sortPopulation;

  /// No description provided for @sortArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get sortArea;

  /// No description provided for @sortDensity.
  ///
  /// In en, this message translates to:
  /// **'Population density'**
  String get sortDensity;

  /// No description provided for @sortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sortAscending;

  /// No description provided for @sortDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get sortDescending;

  /// No description provided for @filterLandlocked.
  ///
  /// In en, this message translates to:
  /// **'Landlocked'**
  String get filterLandlocked;

  /// No description provided for @filterIsland.
  ///
  /// In en, this message translates to:
  /// **'Island'**
  String get filterIsland;

  /// No description provided for @filterSovereign.
  ///
  /// In en, this message translates to:
  /// **'Sovereign'**
  String get filterSovereign;

  /// No description provided for @filterUnMember.
  ///
  /// In en, this message translates to:
  /// **'UN member'**
  String get filterUnMember;

  /// No description provided for @filterEu.
  ///
  /// In en, this message translates to:
  /// **'EU'**
  String get filterEu;

  /// No description provided for @filterG20.
  ///
  /// In en, this message translates to:
  /// **'G20'**
  String get filterG20;

  /// No description provided for @filterNato.
  ///
  /// In en, this message translates to:
  /// **'NATO'**
  String get filterNato;

  /// No description provided for @filterCommonwealth.
  ///
  /// In en, this message translates to:
  /// **'Commonwealth'**
  String get filterCommonwealth;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No results} =1{1 result} other{{count} results}}'**
  String resultsCount(int count);

  /// No description provided for @noResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No countries found'**
  String get noResultsTitle;

  /// No description provided for @noResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or remove some filters.'**
  String get noResultsMessage;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @themeSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeSection;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get dataSection;

  /// No description provided for @dataSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get dataSource;

  /// No description provided for @dataSourceSeed.
  ///
  /// In en, this message translates to:
  /// **'Bundled dataset'**
  String get dataSourceSeed;

  /// No description provided for @dataSourceCache.
  ///
  /// In en, this message translates to:
  /// **'Saved copy'**
  String get dataSourceCache;

  /// No description provided for @dataSourceRemote.
  ///
  /// In en, this message translates to:
  /// **'REST Countries (live)'**
  String get dataSourceRemote;

  /// No description provided for @dataUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get dataUpdated;

  /// No description provided for @refreshNow.
  ///
  /// In en, this message translates to:
  /// **'Refresh now'**
  String get refreshNow;

  /// No description provided for @refreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing…'**
  String get refreshing;

  /// No description provided for @apiKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'Add a REST Countries API key to enable live updates.'**
  String get apiKeyMissing;

  /// No description provided for @refreshSuccess.
  ///
  /// In en, this message translates to:
  /// **'Country data updated'**
  String get refreshSuccess;

  /// No description provided for @refreshThrottled.
  ///
  /// In en, this message translates to:
  /// **'Data is already up to date.'**
  String get refreshThrottled;

  /// No description provided for @attributionSection.
  ///
  /// In en, this message translates to:
  /// **'Attribution'**
  String get attributionSection;

  /// No description provided for @attributionCountries.
  ///
  /// In en, this message translates to:
  /// **'Country data: REST Countries'**
  String get attributionCountries;

  /// No description provided for @attributionMap.
  ///
  /// In en, this message translates to:
  /// **'Map data © OpenStreetMap contributors'**
  String get attributionMap;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Showing saved data.'**
  String get offlineBanner;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond.'**
  String get errorTimeout;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The API key was rejected.'**
  String get errorUnauthorized;

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Try again in a moment.'**
  String get errorRateLimited;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Try again later.'**
  String get errorServer;

  /// No description provided for @errorParse.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read the country data.'**
  String get errorParse;

  /// No description provided for @errorCache.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load saved data.'**
  String get errorCache;

  /// No description provided for @errorMissingKey.
  ///
  /// In en, this message translates to:
  /// **'Live updates need an API key.'**
  String get errorMissingKey;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @countryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Country not found'**
  String get countryNotFound;

  /// No description provided for @densityValue.
  ///
  /// In en, this message translates to:
  /// **'{value}/km²'**
  String densityValue(String value);

  /// No description provided for @areaValue.
  ///
  /// In en, this message translates to:
  /// **'{value} km²'**
  String areaValue(String value);

  /// No description provided for @shareText.
  ///
  /// In en, this message translates to:
  /// **'{name} ({officialName})\nCapital: {capital}\nRegion: {region}\nPopulation: {population}\nLanguages: {languages}\n{link}'**
  String shareText(
    String name,
    String officialName,
    String capital,
    String region,
    String population,
    String languages,
    String link,
  );
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
