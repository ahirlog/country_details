import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/domain/membership.dart';

Country fakeCountry({
  required String code,
  required String alpha2,
  required String name,
  String? officialName,
  List<String> continents = const ['Europe'],
  String capital = '',
  int population = 1000,
  double area = 100,
  List<String> borders = const [],
  bool landlocked = false,
  Set<Membership> memberships = const {},
  String subregion = '',
}) =>
    Country(
      code: code,
      alpha2: alpha2,
      name: name,
      officialName: officialName ?? name,
      continents: continents,
      region: continents.first,
      subregion: subregion,
      capitals: [if (capital.isNotEmpty) Capital(name: capital)],
      population: population,
      areaKm2: area,
      borders: borders,
      landlocked: landlocked,
      sovereign: true,
      unMember: true,
      memberships: memberships,
      center: const GeoPoint(lat: 10, lng: 10),
      languages: const [Language(name: 'Testish', code: 'tst')],
      currencies: const [Currency(code: 'TST', name: 'Test coin', symbol: 'T')],
    );

final germany = fakeCountry(
  code: 'DEU',
  alpha2: 'DE',
  name: 'Germany',
  officialName: 'Federal Republic of Germany',
  capital: 'Berlin',
  population: 83000000,
  area: 357114,
  borders: ['AUT', 'FRA'],
  memberships: {Membership.eu, Membership.g20, Membership.nato},
  subregion: 'Western Europe',
);
final france = fakeCountry(
  code: 'FRA',
  alpha2: 'FR',
  name: 'France',
  capital: 'Paris',
  population: 68000000,
  area: 551695,
  borders: ['DEU'],
  memberships: {Membership.eu, Membership.g20, Membership.nato},
);
final austria = fakeCountry(
  code: 'AUT',
  alpha2: 'AT',
  name: 'Austria',
  capital: 'Vienna',
  population: 9000000,
  area: 83871,
  borders: ['DEU'],
  landlocked: true,
  memberships: {Membership.eu},
);
final japan = fakeCountry(
  code: 'JPN',
  alpha2: 'JP',
  name: 'Japan',
  continents: ['Asia'],
  capital: 'Tokyo',
  population: 125000000,
  area: 377930,
  memberships: {Membership.g20},
);
final ivoryCoast = fakeCountry(
  code: 'CIV',
  alpha2: 'CI',
  name: "Côte d'Ivoire",
  officialName: "Republic of Côte d'Ivoire",
  continents: ['Africa'],
  capital: 'Yamoussoukro',
  population: 28000000,
  area: 322463,
);

final testCountries = [germany, france, austria, japan, ivoryCoast];

CountriesSnapshot testSnapshot({
  List<Country>? countries,
  DataOrigin origin = DataOrigin.seed,
  DateTime? updatedAt,
}) =>
    CountriesSnapshot(
      countries: countries ?? testCountries,
      origin: origin,
      updatedAt: updatedAt,
    );
