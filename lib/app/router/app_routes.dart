import 'package:country_details/features/countries/domain/continent.dart';

/// Every location in the app. Country details are addressed by ISO alpha-3
/// code so they are deep-linkable, e.g. `/explore/country/DEU`.
abstract final class AppRoutes {
  static const splash = '/splash';
  static const explore = '/explore';
  static const search = '/explore/search';
  static const favorites = '/favorites';
  static const compare = '/compare';
  static const settings = '/settings';

  static String region(Continent continent) =>
      '$explore/region/${continent.slug}';

  /// Details inside the tab identified by [branchRoot] (e.g. [explore]).
  static String country(String branchRoot, String code) =>
      '$branchRoot/country/$code';

  static String compareWith(List<String> codes) => codes.isEmpty
      ? compare
      : Uri(path: compare, queryParameters: {'c': codes.join(',')}).toString();
}
