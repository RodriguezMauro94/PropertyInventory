import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

part 'enums.g.dart';

@HiveType(typeId: 1)
enum ItemType {
  @HiveField(0)
  asset,
  @HiveField(1)
  consumable,
}

@HiveType(typeId: 2)
enum AssetStatus {
  @HiveField(0)
  available,
  @HiveField(1)
  inUse,
  @HiveField(2)
  clean,
  @HiveField(3)
  dirty,
  @HiveField(4)
  missing,
}

@HiveType(typeId: 3)
enum AssetCondition {
  @HiveField(0)
  excellent,
  @HiveField(1)
  good,
  @HiveField(2)
  fair,
  @HiveField(3)
  bad,
}

@HiveType(typeId: 4)
enum Location {
  @HiveField(0)
  casaMaua,
  @HiveField(1)
  deposito,
  @HiveField(2)
  lavanderia,
}

extension ItemTypeX on ItemType {
  String get label => switch (this) {
    ItemType.asset => 'Asset',
    ItemType.consumable => 'Consumable',
  };
}

extension AssetStatusX on AssetStatus {
  String get label => switch (this) {
    AssetStatus.available => 'AVAILABLE',
    AssetStatus.inUse => 'IN USE',
    AssetStatus.clean => 'CLEAN',
    AssetStatus.dirty => 'DIRTY',
    AssetStatus.missing => 'MISSING',
  };

  Color get color => switch (this) {
    AssetStatus.available => Colors.green,
    AssetStatus.inUse => Colors.blue,
    AssetStatus.clean => Colors.green,
    AssetStatus.dirty => Colors.orange,
    AssetStatus.missing => Colors.red,
  };
}

extension AssetConditionX on AssetCondition {
  String get label => switch (this) {
    AssetCondition.excellent => 'EXCELLENT',
    AssetCondition.good => 'GOOD',
    AssetCondition.fair => 'FAIR',
    AssetCondition.bad => 'BAD',
  };

  Color get color => switch (this) {
    AssetCondition.excellent => Colors.lightGreen,
    AssetCondition.good => Colors.grey,
    AssetCondition.fair => Colors.amber,
    AssetCondition.bad => Colors.red.shade200,
  };
}

extension LocationX on Location {
  String get label => switch (this) {
    Location.casaMaua => 'Casa Mauá',
    Location.deposito => 'Depósito',
    Location.lavanderia => 'Lavandería',
  };
}
