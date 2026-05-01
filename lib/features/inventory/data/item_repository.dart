import 'package:hive_ce/hive.dart';
import '../../../models/item.dart';
import '../../../models/enums.dart';
import '../../../core/database.dart';

class ItemRepository {
  final Box<Item> _box;

  ItemRepository() : _box = getItemBox();

  List<Item> getAll() => _box.values.toList();

  Item? getByKey(int key) => _box.get(key);

  Stream<BoxEvent> watchAll() => _box.watch();

  int _nextId() {
    if (_box.isEmpty) return 1;
    final maxId = _box.values.map((e) => e.id).reduce((a, b) => a > b ? a : b);
    return maxId + 1;
  }

  Future<int> save(Item item) async {
    if (!_box.values.any((e) => e.id == item.id)) {
      item.id = _nextId();
    }
    item.updatedAt = DateTime.now();
    await _box.put(item.id, item);
    return item.id;
  }

  Future<void> delete(int key) async {
    await _box.delete(key);
  }

  Future<void> updateStatus(int key, AssetStatus status) async {
    final item = _box.get(key);
    if (item == null) return;
    item.status = status;
    item.updatedAt = DateTime.now();
    await item.save();
  }

  Future<void> updateCondition(int key, AssetCondition condition) async {
    final item = _box.get(key);
    if (item == null) return;
    item.condition = condition;
    item.updatedAt = DateTime.now();
    await item.save();
  }

  Future<void> updateLocation(int key, Location location) async {
    final item = _box.get(key);
    if (item == null) return;
    item.location = location;
    item.updatedAt = DateTime.now();
    await item.save();
  }

  Future<void> updateQuantity(int key, int quantity) async {
    final item = _box.get(key);
    if (item == null) return;
    item.quantity = quantity;
    item.updatedAt = DateTime.now();
    await item.save();
  }
}
