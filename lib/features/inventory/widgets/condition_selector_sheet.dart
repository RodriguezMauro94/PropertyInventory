import 'package:flutter/material.dart';
import '../../../models/enums.dart';

class ConditionSelectorSheet extends StatelessWidget {
  final AssetCondition currentCondition;
  final ValueChanged<AssetCondition> onSelected;

  const ConditionSelectorSheet({
    super.key,
    required this.currentCondition,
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
            'Cambiar Condición',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        RadioGroup<AssetCondition>(
          groupValue: currentCondition,
          onChanged: (value) {
            if (value != null) {
              onSelected(value);
              Navigator.pop(context);
            }
          },
          child: Column(
            children: AssetCondition.values
                .map(
                  (condition) => RadioListTile<AssetCondition>(
                    title: Text(condition.label),
                    secondary: CircleAvatar(
                      radius: 8,
                      backgroundColor: condition.color,
                    ),
                    value: condition,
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

void showConditionSelector(
  BuildContext context, {
  required AssetCondition currentCondition,
  required ValueChanged<AssetCondition> onSelected,
}) {
  showModalBottomSheet(
    context: context,
    builder: (_) => ConditionSelectorSheet(
      currentCondition: currentCondition,
      onSelected: onSelected,
    ),
  );
}
