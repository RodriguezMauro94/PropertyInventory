import 'package:hive_ce_flutter/hive_flutter.dart';
import '../models/item.dart';
import '../models/enums.dart';

const String itemBoxName = 'items';

Future<void> initHive() async {
  await Hive.initFlutter();

  Hive.registerAdapter(ItemAdapter());
  Hive.registerAdapter(ItemTypeAdapter());
  Hive.registerAdapter(AssetStatusAdapter());
  Hive.registerAdapter(AssetConditionAdapter());
  Hive.registerAdapter(LocationAdapter());

  await Hive.openBox<Item>(itemBoxName);
}

Box<Item> getItemBox() => Hive.box<Item>(itemBoxName);
