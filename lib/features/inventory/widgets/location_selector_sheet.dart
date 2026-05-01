import 'package:flutter/material.dart';
import '../../../models/enums.dart';

class LocationSelectorSheet extends StatelessWidget {
  final Location currentLocation;
  final ValueChanged<Location> onSelected;

  const LocationSelectorSheet({
    super.key,
    required this.currentLocation,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Cambiar Ubicación',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        RadioGroup<Location>(
          groupValue: currentLocation,
          onChanged: (value) {
            if (value != null) {
              onSelected(value);
              Navigator.pop(context);
            }
          },
          child: Column(
            children: Location.values
                .map(
                  (location) => RadioListTile<Location>(
                    title: Text(location.label),
                    value: location,
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

void showLocationSelector(
  BuildContext context, {
  required Location currentLocation,
  required ValueChanged<Location> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    builder: (_) => LocationSelectorSheet(
      currentLocation: currentLocation,
      onSelected: onSelected,
    ),
  );
}
