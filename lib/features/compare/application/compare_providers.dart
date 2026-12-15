import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'compare_providers.g.dart';

enum CompareToggleResult { added, removed, replacedOldest }

/// Up to two country codes selected for comparison.
@Riverpod(keepAlive: true)
class CompareController extends _$CompareController {
  static const capacity = 2;

  @override
  List<String> build() => const [];

  bool contains(String code) => state.contains(code);

  CompareToggleResult toggle(String code) {
    if (state.contains(code)) {
      state = state.where((c) => c != code).toList();
      return CompareToggleResult.removed;
    }
    if (state.length >= capacity) {
      state = [...state.skip(1), code];
      return CompareToggleResult.replacedOldest;
    }
    state = [...state, code];
    return CompareToggleResult.added;
  }

  /// Puts [code] in slot [index] (0 or 1).
  void setSlot(int index, String code) {
    final next = [...state.where((c) => c != code)];
    if (index < next.length) {
      next[index] = code;
    } else {
      next.add(code);
    }
    state = next.take(capacity).toList();
  }

  void setAll(List<String> codes) =>
      state = codes.toSet().take(capacity).toList();

  void remove(String code) => state = state.where((c) => c != code).toList();

  void swap() {
    if (state.length == 2) state = [state[1], state[0]];
  }

  void clear() => state = const [];
}

@riverpod
Future<List<Country>> compareCountries(Ref ref) async {
  final index = await ref.watch(countryIndexProvider.future);
  return ref
      .watch(compareControllerProvider)
      .map((c) => index[c])
      .nonNulls
      .toList();
}
