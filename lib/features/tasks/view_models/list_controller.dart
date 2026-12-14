import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_learning/features/tasks/models/kitchen_list_state.dart';
import 'package:flutter_learning/features/tasks/view_models/hive_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ListController extends AsyncNotifier<KitchenListState> {
  @override
  Future<KitchenListState> build() async {
    final itemLists = await ref.read(hiveControllerRef.future);
    return KitchenListState(
      itemsNeedToBuy:
          itemLists.where((item) => !item.isCompleted).toList() ?? [],
      itemsAlreadyBought:
          itemLists.where((item) => item.isCompleted).toList() ?? [],
    );
  }

  Future<void> addItemToList(String title) async {
    final newListItem = ItemDataModel(
      title: title,
      isCompleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    if (state.hasValue) {
      state = AsyncData(
        state.requireValue.copyWith(
          itemsNeedToBuy: [...state.value!.itemsNeedToBuy, newListItem],
        ),
      );
    }
    await ref.read(hiveControllerRef.notifier).saveItem(newListItem);
  }

  Future<void> remoteItemFromList(ItemDataModel listItem) async {
    try {
      if (!state.hasValue) return;
      if (!listItem.isCompleted) {
        state.requireValue.itemsNeedToBuy.remove(listItem);
        final newList = state.requireValue.itemsNeedToBuy;
        state = AsyncData(
          state.requireValue.copyWith(itemsNeedToBuy: [...newList]),
        );
      } else {
        state.requireValue.itemsAlreadyBought.remove(listItem);
        final newList = state.requireValue.itemsAlreadyBought;
        state = AsyncData(
          state.requireValue.copyWith(itemsAlreadyBought: [...newList]),
        );
      }
      await ref.read(hiveControllerRef.notifier).deleteItem(listItem);
    } catch (error) {
      throw Exception('Couldn\'t remove the item from the list.');
    }
  }

  Future<void> editListItem({
    required ItemDataModel oldItem,
    String? title,
  }) async {
    if (title == null || oldItem.title == title) return;
    final newItem = oldItem.copyWith(title: title);
    if (oldItem.isCompleted) {
      state = AsyncData(
        state.requireValue.copyWith(
          itemsAlreadyBought: [
            ...state.requireValue.itemsAlreadyBought.where(
              (listItem) => listItem.id != oldItem.id,
            ),
            newItem,
          ],
        ),
      );
    } else {
      state = AsyncData(
        state.requireValue.copyWith(
          itemsNeedToBuy: [
            ...state.requireValue.itemsNeedToBuy.where(
              (listItem) => listItem.id != newItem.id,
            ),
            newItem,
          ],
        ),
      );
    }
    await ref.read(hiveControllerRef.notifier).updateItem(newItem);
  }

  Future<bool> doesItemAlreadyExists(String title) async {
    try {
      if (!state.hasValue) return false;
      return state.requireValue.itemsNeedToBuy
          .where((item) => item.title == title)
          .isNotEmpty;
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  Future<void> toggleItem(ItemDataModel item) async {
    try {
      if (!state.hasValue) return;
      if (item.isCompleted) {
        state.requireValue.itemsNeedToBuy.remove(item);
        final newList = state.requireValue.itemsNeedToBuy;
        state = AsyncData(
          state.requireValue.copyWith(
            itemsNeedToBuy: [...newList],
            itemsAlreadyBought: [
              ...state.requireValue.itemsAlreadyBought,
              item,
            ],
          ),
        );
      } else {
        state.requireValue.itemsAlreadyBought.remove(item);
        final newList = state.requireValue.itemsAlreadyBought;
        state = AsyncData(
          state.requireValue.copyWith(
            itemsAlreadyBought: [...newList],
            itemsNeedToBuy: [...state.requireValue.itemsNeedToBuy, item],
          ),
        );
      }
      await ref.read(hiveControllerRef.notifier).updateItem(item);
    } catch (error) {
      debugPrint('Here is the Error: $error');
    }
  }
}

final listRef = AsyncNotifierProvider<ListController, KitchenListState>(
  ListController.new,
);
