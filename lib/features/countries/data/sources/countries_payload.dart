import 'dart:convert';

import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/features/countries/data/dto/country_dto.dart';
import 'package:country_details/features/countries/data/mappers/country_mapper.dart';
import 'package:country_details/features/countries/domain/country.dart';

/// Bump when the stored payload format changes; older caches are ignored.
const countriesSchemaVersion = 1;

/// The on-disk format shared by the bundled seed and the saved cache:
/// `{"meta": {...}, "objects": [<v5 country>, ...]}`.
class CountriesPayload {
  const CountriesPayload({
    required this.countries,
    required this.schema,
    this.generatedAt,
    this.skipped = 0,
  });

  final List<Country> countries;
  final int schema;
  final DateTime? generatedAt;

  /// Records that failed to parse and were left out.
  final int skipped;
}

/// Wraps raw v5 objects in the payload envelope.
String encodeCountriesPayload(
  List<Map<String, dynamic>> objects, {
  required String source,
  required DateTime generatedAt,
}) => jsonEncode({
  'meta': {
    'schema': countriesSchemaVersion,
    'source': source,
    'generated_at': generatedAt.toUtc().toIso8601String(),
    'count': objects.length,
  },
  'objects': objects,
});

/// Parses a payload. Top-level so it can run in a background isolate via
/// `compute`. A single malformed record is skipped instead of failing the
/// whole dataset.
CountriesPayload parseCountriesPayload(String source) {
  final Object? decoded;
  try {
    decoded = jsonDecode(source);
  } on FormatException catch (e) {
    throw ParseFailure(e);
  }
  if (decoded is! Map<String, dynamic> || decoded['objects'] is! List) {
    throw const ParseFailure('Missing "objects" array');
  }
  final meta = decoded['meta'] is Map<String, dynamic>
      ? decoded['meta'] as Map<String, dynamic>
      : const <String, dynamic>{};

  final countries = <Country>[];
  var skipped = 0;
  for (final raw in decoded['objects'] as List<dynamic>) {
    try {
      countries.add(
        CountryMapper.toDomain(
          CountryDto.fromJson(raw as Map<String, dynamic>),
        ),
      );
    } on Object {
      skipped++;
    }
  }
  if (countries.isEmpty) throw const ParseFailure('No valid countries');

  return CountriesPayload(
    countries: countries,
    schema: (meta['schema'] as num?)?.toInt() ?? 0,
    generatedAt: DateTime.tryParse(meta['generated_at'] as String? ?? ''),
    skipped: skipped,
  );
}
