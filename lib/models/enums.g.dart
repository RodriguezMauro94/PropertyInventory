// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ItemTypeAdapter extends TypeAdapter<ItemType> {
  @override
  final typeId = 1;

  @override
  ItemType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ItemType.asset;
      case 1:
        return ItemType.consumable;
      default:
        return ItemType.asset;
    }
  }

  @override
  void write(BinaryWriter writer, ItemType obj) {
    switch (obj) {
      case ItemType.asset:
        writer.writeByte(0);
      case ItemType.consumable:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AssetStatusAdapter extends TypeAdapter<AssetStatus> {
  @override
  final typeId = 2;

  @override
  AssetStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AssetStatus.available;
      case 1:
        return AssetStatus.inUse;
      case 2:
        return AssetStatus.clean;
      case 3:
        return AssetStatus.dirty;
      case 4:
        return AssetStatus.missing;
      default:
        return AssetStatus.available;
    }
  }

  @override
  void write(BinaryWriter writer, AssetStatus obj) {
    switch (obj) {
      case AssetStatus.available:
        writer.writeByte(0);
      case AssetStatus.inUse:
        writer.writeByte(1);
      case AssetStatus.clean:
        writer.writeByte(2);
      case AssetStatus.dirty:
        writer.writeByte(3);
      case AssetStatus.missing:
        writer.writeByte(4);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssetStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AssetConditionAdapter extends TypeAdapter<AssetCondition> {
  @override
  final typeId = 3;

  @override
  AssetCondition read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AssetCondition.excellent;
      case 1:
        return AssetCondition.good;
      case 2:
        return AssetCondition.fair;
      case 3:
        return AssetCondition.bad;
      default:
        return AssetCondition.excellent;
    }
  }

  @override
  void write(BinaryWriter writer, AssetCondition obj) {
    switch (obj) {
      case AssetCondition.excellent:
        writer.writeByte(0);
      case AssetCondition.good:
        writer.writeByte(1);
      case AssetCondition.fair:
        writer.writeByte(2);
      case AssetCondition.bad:
        writer.writeByte(3);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssetConditionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LocationAdapter extends TypeAdapter<Location> {
  @override
  final typeId = 4;

  @override
  Location read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Location.casaMaua;
      case 1:
        return Location.deposito;
      case 2:
        return Location.lavanderia;
      default:
        return Location.casaMaua;
    }
  }

  @override
  void write(BinaryWriter writer, Location obj) {
    switch (obj) {
      case Location.casaMaua:
        writer.writeByte(0);
      case Location.deposito:
        writer.writeByte(1);
      case Location.lavanderia:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
