import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/enums.dart';
import '../providers/inventory_providers.dart';

class FilterChipsBar extends ConsumerWidget {
  const FilterChipsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusFilter = ref.watch(statusFilterProvider);
    final typeFilter = ref.watch(typeFilterProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          ...ItemType.values.map(
            (type) => Padding(
              padding: const EdgeInsets.only(right: 6),
              child: FilterChip(
                label: Text(type.label),
                selected: typeFilter == type,
                onSelected: (selected) {
                  ref
                      .read(typeFilterProvider.notifier)
                      .set(selected ? type : null);
                },
              ),
            ),
          ),
          const SizedBox(width: 8),
          ...AssetStatus.values.map(
            (status) => Padding(
              padding: const EdgeInsets.only(right: 6),
              child: FilterChip(
                label: Text(status.label),
                selected: statusFilter == status,
                onSelected: (selected) {
                  ref
                      .read(statusFilterProvider.notifier)
                      .set(selected ? status : null);
                },
                avatar: CircleAvatar(radius: 6, backgroundColor: status.color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
