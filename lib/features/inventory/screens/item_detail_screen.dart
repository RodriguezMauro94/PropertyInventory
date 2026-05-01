import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../models/enums.dart';
import '../providers/inventory_providers.dart';
import '../widgets/status_selector_sheet.dart';
import '../widgets/condition_selector_sheet.dart';
import '../widgets/location_selector_sheet.dart';

class ItemDetailScreen extends ConsumerStatefulWidget {
  final int itemKey;

  const ItemDetailScreen({super.key, required this.itemKey});

  @override
  ConsumerState<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends ConsumerState<ItemDetailScreen> {
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(itemRepositoryProvider);
    _subscription = repo.watchAll().listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.read(itemRepositoryProvider);
    final item = repo.getByKey(widget.itemKey);

    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Item no encontrado')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/item/${item.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Eliminar item'),
                  content: Text('¿Eliminar "${item.name}"?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Eliminar'),
                    ),
                  ],
                ),
              );
              if (confirm == true && context.mounted) {
                await repo.delete(item.id);
                if (context.mounted) context.pop();
              }
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          if (item.isAsset) ...[
            ListTile(
              title: const Text('Status'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.status != null)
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
                    ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () {
                showStatusSelector(
                  context,
                  currentStatus: item.status ?? AssetStatus.available,
                  onSelected: (status) {
                    repo.updateStatus(item.id, status);
                    _showFeedback('Status: ${status.label}');
                  },
                );
              },
            ),
            ListTile(
              title: const Text('Condición'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.condition != null)
                    Chip(
                      label: Text(
                        item.condition!.label,
                        style: const TextStyle(fontSize: 12),
                      ),
                      backgroundColor: item.condition!.color.withValues(
                        alpha: 0.3,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () {
                showConditionSelector(
                  context,
                  currentCondition: item.condition ?? AssetCondition.good,
                  onSelected: (condition) {
                    repo.updateCondition(item.id, condition);
                    _showFeedback('Condición: ${condition.label}');
                  },
                );
              },
            ),
          ],
          if (item.isConsumable) ...[
            ListTile(
              title: const Text('Cantidad'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: item.quantity != null && item.quantity! > 0
                        ? () {
                            repo.updateQuantity(item.id, item.quantity! - 1);
                          }
                        : null,
                  ),
                  Text(
                    '${item.quantity ?? 0}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: item.isLowStock ? Colors.red : null,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      repo.updateQuantity(item.id, (item.quantity ?? 0) + 1);
                    },
                  ),
                ],
              ),
            ),
            ListTile(
              title: const Text('Mínimo'),
              trailing: Text(
                '${item.minThreshold ?? 0}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
          ListTile(
            title: const Text('Ubicación'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item.location.label),
                const Icon(Icons.chevron_right),
              ],
            ),
            onTap: () {
              showLocationSelector(
                context,
                currentLocation: item.location,
                onSelected: (location) {
                  repo.updateLocation(item.id, location);
                  _showFeedback('Ubicación: ${location.label}');
                },
              );
            },
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Notas', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Text(
                  item.notes?.isNotEmpty == true ? item.notes! : 'Sin notas',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: item.notes?.isNotEmpty != true
                        ? Theme.of(
                            context,
                          ).colorScheme.onSurface.withValues(alpha: 0.5)
                        : null,
                  ),
                ),
              ],
            ),
          ),
          if (item.isAsset) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                onPressed: () {
                  repo.updateStatus(item.id, AssetStatus.missing);
                  _showFeedback('Marcado como MISSING');
                },
                icon: const Icon(Icons.warning_amber, color: Colors.red),
                label: const Text(
                  'Marcar como MISSING',
                  style: TextStyle(color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showFeedback(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
