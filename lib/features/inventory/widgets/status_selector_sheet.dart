import 'package:flutter/material.dart';
import '../../../models/enums.dart';

class StatusSelectorSheet extends StatelessWidget {
  final AssetStatus currentStatus;
  final ValueChanged<AssetStatus> onSelected;

  const StatusSelectorSheet({
    super.key,
    required this.currentStatus,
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
            'Cambiar Status',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        RadioGroup<AssetStatus>(
          groupValue: currentStatus,
          onChanged: (value) {
            if (value != null) {
              onSelected(value);
              Navigator.pop(context);
            }
          },
          child: Column(
            children: AssetStatus.values
                .map(
                  (status) => RadioListTile<AssetStatus>(
                    title: Text(status.label),
                    secondary: CircleAvatar(
                      radius: 8,
                      backgroundColor: status.color,
                    ),
                    value: status,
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

void showStatusSelector(
  BuildContext context, {
  required AssetStatus currentStatus,
  required ValueChanged<AssetStatus> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    builder: (_) => StatusSelectorSheet(
      currentStatus: currentStatus,
      onSelected: onSelected,
    ),
  );
}
