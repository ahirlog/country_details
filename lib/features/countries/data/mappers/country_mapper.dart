import 'package:country_details/features/countries/data/dto/country_dto.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/domain/membership.dart';

/// Converts v5 DTOs into domain [Country] entities.
abstract final class CountryMapper {
  static Country toDomain(CountryDto dto) {
    final eng = dto.demonyms['eng'];
    return Country(
      code: dto.codes.alpha3.toUpperCase(),
      alpha2: dto.codes.alpha2.toUpperCase(),
      name: dto.names.common,
      officialName: dto.names.official.isEmpty
          ? dto.names.common
          : dto.names.official,
      nativeNames: {
        for (final n in dto.names.native.values) ...[n.common, n.official],
      }.where((n) => n.isNotEmpty && n != dto.names.common).toList(),
      alternateNames: dto.names.alternates,
      flagEmoji: dto.flag.emoji,
      flagDescription: dto.flag.description,
      flagPalette: _palette(dto.flag.colors),
      region: dto.region,
      subregion: dto.subregion,
      continents: dto.continents,
      capitals: [
        for (final c in dto.capitals)
          if (c.name.isNotEmpty)
            Capital(
              name: c.name,
              location: c.coordinates == null
                  ? null
                  : GeoPoint(lat: c.coordinates!.lat, lng: c.coordinates!.lng),
            ),
      ],
      population: dto.population.toInt(),
      areaKm2: dto.area?.kilometers.toDouble() ?? 0,
      center: dto.coordinates == null
          ? null
          : GeoPoint(lat: dto.coordinates!.lat, lng: dto.coordinates!.lng),
      borders: dto.borders.map((b) => b.toUpperCase()).toList(),
      languages: [
        for (final l in dto.languages)
          Language(name: l.name, code: l.iso6393 ?? l.iso6391 ?? ''),
      ],
      currencies: [
        for (final c in dto.currencies)
          Currency(code: c.code, name: c.name, symbol: c.symbol),
      ],
      callingCodes: dto.callingCodes
          .where((c) => c.isNotEmpty)
          .map((c) => c.startsWith('+') ? c : '+$c')
          .toList(),
      tlds: dto.tlds,
      timezones: dto.timezones,
      demonym: (eng?.m?.isNotEmpty ?? false) ? eng!.m : eng?.f,
      drivingSide: dto.cars?.drivingSide ?? '',
      startOfWeek: dto.date?.startOfWeek ?? '',
      landlocked: dto.landlocked,
      sovereign: dto.classification?.sovereign ?? false,
      unMember: dto.classification?.unMember ?? dto.memberships['un'] == true,
      memberships: {
        for (final e in dto.memberships.entries)
          if (e.value == true) ?Membership.fromKey(e.key),
      },
      links: CountryLinks(
        googleMaps: _nonEmpty(dto.links?.googleMaps),
        openStreetMaps: _nonEmpty(dto.links?.openStreetMaps),
        wikipedia: _nonEmpty(dto.links?.wikipedia),
        official: _nonEmpty(dto.links?.official),
      ),
      shortDescription: _nonEmpty(dto.descriptions?.short),
      longDescription: _nonEmpty(dto.descriptions?.long),
      governmentType: _nonEmpty(dto.governmentType),
    );
  }

  static String? _nonEmpty(String? value) =>
      (value == null || value.trim().isEmpty) ? null : value;

  static FlagPalette? _palette(FlagColorsDto? colors) {
    if (colors == null) return null;
    final dominant = parseHexColor(colors.dominant);
    final prominent = parseHexColor(colors.prominent);
    final swatches = [...colors.palette]
      ..sort((a, b) => b.proportion.compareTo(a.proportion));
    final palette = swatches.map((s) => parseHexColor(s.hex)).nonNulls.toList();
    if (dominant == null && prominent == null && palette.isEmpty) return null;
    return FlagPalette(
      dominant: dominant,
      prominent: prominent,
      colors: palette,
    );
  }

  /// `#rrggbb` → opaque ARGB int.
  static int? parseHexColor(String? hex) {
    if (hex == null) return null;
    final clean = hex.replaceFirst('#', '');
    if (clean.length != 6) return null;
    final value = int.tryParse(clean, radix: 16);
    return value == null ? null : 0xFF000000 | value;
  }
}
