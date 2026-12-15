/// The seven continents, as named by REST Countries' `continents` field.
enum Continent {
  africa('Africa', 'africa'),
  antarctica('Antarctica', 'antarctica'),
  asia('Asia', 'asia'),
  europe('Europe', 'europe'),
  northAmerica('North America', 'north_america'),
  oceania('Oceania', 'oceania'),
  southAmerica('South America', 'south_america');

  const Continent(this.label, this._asset);

  /// Display name and API value.
  final String label;
  final String _asset;

  String get imageAsset => 'assets/images/regions/$_asset.webp';

  /// URL-safe identifier used in routes, e.g. `north-america`.
  String get slug =>
      name.replaceAllMapped(RegExp('[A-Z]'), (m) => '-${m[0]!.toLowerCase()}');

  static Continent? fromSlug(String slug) {
    for (final c in values) {
      if (c.slug == slug) return c;
    }
    return null;
  }
}
