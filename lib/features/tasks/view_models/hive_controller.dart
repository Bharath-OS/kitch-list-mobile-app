import 'dart:async';

import 'package:flutter_learning/core/constants/app_constants.dart';
import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final hiveBoxProviderRef = FutureProvider<Box<ItemDataModel>>(
  (ref) async =>
      await Hive.openBox<ItemDataModel>(AppConstants.itemListStorageKey),
);

final hiveControllerRef =
    AsyncNotifierProvider<LocalDbController, List<ItemDataModel>>(
      () => LocalDbController(),
    );

class LocalDbController extends AsyncNotifier<List<ItemDataModel>> {
  @override
  Future<List<ItemDataModel>> build() => loadData();

  Future<List<ItemDataModel>> loadData() async {
    final hiveBox = await ref.watch(hiveBoxProviderRef.future);
    return hiveBox.values.toList();
  }

  Future<void> saveItem(ItemDataModel item) async {
    final hiveBox = await ref.read(hiveBoxProviderRef.future);
    await hiveBox.put(item.id, item);
    state = AsyncData(hiveBox.values.toList());
    return;
  }

  Future<void> deleteItem(ItemDataModel item) async {
    final hiveBox = await ref.read(hiveBoxProviderRef.future);
    await hiveBox.delete(item.id);
    state = AsyncData(hiveBox.values.toList());
    return;
  }

  Future<void> updateItem(ItemDataModel updatedItem) async {
    final hiveBox = await ref.read(hiveBoxProviderRef.future);
    if (updatedItem.isInBox) {
      await updatedItem.save();
    } else {
      await hiveBox.put(updatedItem.id, updatedItem);
    }
    state = AsyncData(hiveBox.values.toList());
  }

  Future<void> deleteAll() async {
    final hiveBox = await ref.read(hiveBoxProviderRef.future);
    state = AsyncData(<ItemDataModel>[]);
    await hiveBox.clear();
    return;
  }
}
