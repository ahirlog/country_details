import 'package:country_details/features/countries/application/country_query_providers.dart';
import 'package:country_details/features/countries/presentation/widgets/country_query_bar.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _pickerScope = 'picker';

/// Searchable bottom sheet; resolves to the chosen alpha-3 code.
Future<String?> showCountryPicker(BuildContext context) =>
    showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        builder: (context, controller) =>
            _PickerBody(scrollController: controller),
      ),
    );

class _PickerBody extends ConsumerWidget {
  const _PickerBody({required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countries =
        ref.watch(visibleCountriesProvider(_pickerScope)).value ?? const [];
    return Column(
      children: [
        const CountryQueryBar(scope: _pickerScope),
        Expanded(
          child: ListView.builder(
            controller: scrollController,
            itemCount: countries.length,
            itemBuilder: (context, i) => CountryTile(
              country: countries[i],
              branchRoot: 'picker',
              showActions: false,
              onTap: () => Navigator.of(context).pop(countries[i].code),
            ),
          ),
        ),
      ],
    );
  }
}
