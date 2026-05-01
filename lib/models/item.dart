import 'package:hive_ce/hive.dart';
import 'enums.dart';

part 'item.g.dart';

@HiveType(typeId: 0)
class Item extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  ItemType type;

  @HiveField(2)
  String name;

  @HiveField(3)
  AssetStatus? status;

  @HiveField(4)
  AssetCondition? condition;

  @HiveField(5)
  Location location;

  @HiveField(6)
  int? quantity;

  @HiveField(7)
  int? minThreshold;

  @HiveField(8)
  String? notes;

  @HiveField(9)
  DateTime createdAt;

  @HiveField(10)
  DateTime updatedAt;

  Item({
    required this.id,
    required this.type,
    required this.name,
    this.status,
    this.condition,
    required this.location,
    this.quantity,
    this.minThreshold,
    this.notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  bool get isAsset => type == ItemType.asset;
  bool get isConsumable => type == ItemType.consumable;
  bool get isLowStock =>
      isConsumable &&
      quantity != null &&
      minThreshold != null &&
      quantity! <= minThreshold!;
}
