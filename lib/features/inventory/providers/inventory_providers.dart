import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/item.dart';
import '../../../models/enums.dart';
import '../data/item_repository.dart';

final itemRepositoryProvider = Provider<ItemRepository>((ref) {
  return ItemRepository();
});

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';
  void set(String value) => state = value;
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

class StatusFilterNotifier extends Notifier<AssetStatus?> {
  @override
  AssetStatus? build() => null;
  void set(AssetStatus? value) => state = value;
}

final statusFilterProvider =
    NotifierProvider<StatusFilterNotifier, AssetStatus?>(
      StatusFilterNotifier.new,
    );

class TypeFilterNotifier extends Notifier<ItemType?> {
  @override
  ItemType? build() => null;
  void set(ItemType? value) => state = value;
}

final typeFilterProvider = NotifierProvider<TypeFilterNotifier, ItemType?>(
  TypeFilterNotifier.new,
);

final itemListProvider = StreamProvider<List<Item>>((ref) {
  final repo = ref.watch(itemRepositoryProvider);

  final controller = StreamController<List<Item>>();
  controller.add(repo.getAll());

  final subscription = repo.watchAll().listen((_) {
    controller.add(repo.getAll());
  });

  ref.onDispose(() {
    subscription.cancel();
    controller.close();
  });

  return controller.stream;
});

final filteredItemListProvider = Provider<AsyncValue<List<Item>>>((ref) {
  final itemsAsync = ref.watch(itemListProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final statusFilter = ref.watch(statusFilterProvider);
  final typeFilter = ref.watch(typeFilterProvider);

  return itemsAsync.whenData((items) {
    return items.where((item) {
      if (query.isNotEmpty && !item.name.toLowerCase().contains(query)) {
        return false;
      }
      if (statusFilter != null && item.status != statusFilter) {
        return false;
      }
      if (typeFilter != null && item.type != typeFilter) {
        return false;
      }
      return true;
    }).toList();
  });
});
