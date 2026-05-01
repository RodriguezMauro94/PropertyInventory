import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../models/item.dart';
import '../../../models/enums.dart';
import '../providers/inventory_providers.dart';
import 'status_selector_sheet.dart';
import 'condition_selector_sheet.dart';
import 'location_selector_sheet.dart';

class ItemCard extends ConsumerWidget {
  final Item item;

  const ItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/item/${item.id}'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          item.location.label,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.edit),
                    onSelected: (action) => _handleAction(context, ref, action),
                    itemBuilder: (_) => [
                      if (item.isAsset) ...[
                        const PopupMenuItem(
                          value: 'status',
                          child: Text('Modificar status'),
                        ),
                        const PopupMenuItem(
                          value: 'condition',
                          child: Text('Modificar condición'),
                        ),
                      ],
                      const PopupMenuItem(
                        value: 'location',
                        child: Text('Modificar ubicación'),
                      ),
                      if (item.isAsset)
                        const PopupMenuItem(
                          value: 'missing',
                          child: Text('Marcar como MISSING'),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                children: [
                  if (item.isAsset && item.status != null)
                    Chip(
                      label: Text(
                        item.status!.label,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                      backgroundColor: item.status!.color,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                    ),
                  if (item.isAsset && item.condition != null)
                    Chip(
                      label: Text(
                        item.condition!.label,
                        style: const TextStyle(fontSize: 12),
                      ),
                      backgroundColor: item.condition!.color.withValues(
                        alpha: 0.3,
                      ),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                    ),
                  if (item.isConsumable && item.quantity != null)
                    Chip(
                      label: Text(
                        'Qty: ${item.quantity}',
                        style: TextStyle(
                          fontSize: 12,
                          color: item.isLowStock ? Colors.red : null,
                        ),
                      ),
                      backgroundColor: item.isLowStock
                          ? Colors.red.withValues(alpha: 0.1)
                          : null,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleAction(BuildContext context, WidgetRef ref, String action) {
    final repo = ref.read(itemRepositoryProvider);
    switch (action) {
      case 'status':
        if (item.status != null) {
          showStatusSelector(
            context,
            currentStatus: item.status!,
            onSelected: (status) {
              repo.updateStatus(item.id, status);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Status: ${status.label}')),
              );
            },
          );
        }
      case 'condition':
        if (item.condition != null) {
          showConditionSelector(
            context,
            currentCondition: item.condition!,
            onSelected: (condition) {
              repo.updateCondition(item.id, condition);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Condición: ${condition.label}')),
              );
            },
          );
        }
      case 'location':
        showLocationSelector(
          context,
          currentLocation: item.location,
          onSelected: (location) {
            repo.updateLocation(item.id, location);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Ubicación: ${location.label}')),
            );
          },
        );
      case 'missing':
        repo.updateStatus(item.id, AssetStatus.missing);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Marcado como MISSING')));
    }
  }
}
