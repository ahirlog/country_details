import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorites_providers.g.dart';

/// Favourite country codes, newest first, persisted locally.
@Riverpod(keepAlive: true)
class FavoritesController extends _$FavoritesController {
  @override
  List<String> build() =>
      ref.watch(sharedPreferencesProvider).getStringList(PrefKeys.favorites) ??
      const [];

  bool isFavorite(String code) => state.contains(code);

  /// Returns true when [code] is now a favourite.
  bool toggle(String code) {
    final adding = !state.contains(code);
    _save(adding ? [code, ...state] : state.where((c) => c != code).toList());
    return adding;
  }

  /// Re-inserts a removed favourite at [index] (undo).
  void restore(String code, int index) {
    if (state.contains(code)) return;
    _save([...state]..insert(index.clamp(0, state.length), code));
  }

  void _save(List<String> codes) {
    state = codes;
    ref
        .read(sharedPreferencesProvider)
        .setStringList(PrefKeys.favorites, codes);
  }
}

/// Recently opened countries (most recent first, max [maxItems]).
@Riverpod(keepAlive: true)
class RecentsController extends _$RecentsController {
  static const maxItems = 12;

  @override
  List<String> build() =>
      ref.watch(sharedPreferencesProvider).getStringList(PrefKeys.recents) ??
      const [];

  void add(String code) {
    if (state.isNotEmpty && state.first == code) return;
    _save([code, ...state.where((c) => c != code)].take(maxItems).toList());
  }

  void clear() => _save(const []);

  void _save(List<String> codes) {
    state = codes;
    ref.read(sharedPreferencesProvider).setStringList(PrefKeys.recents, codes);
  }
}

@riverpod
Future<List<Country>> favoriteCountries(Ref ref) =>
    _resolve(ref, ref.watch(favoritesControllerProvider));

@riverpod
Future<List<Country>> recentCountries(Ref ref) =>
    _resolve(ref, ref.watch(recentsControllerProvider));

Future<List<Country>> _resolve(Ref ref, List<String> codes) async {
  final index = await ref.watch(countryIndexProvider.future);
  return codes.map((c) => index[c]).nonNulls.toList();
}
