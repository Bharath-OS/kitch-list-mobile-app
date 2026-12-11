import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_learning/features/tasks/models/kitchen_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ListController extends Notifier<KitchenListState> {
  @override
  KitchenListState build() =>
      KitchenListState(itemsNeedToBuy: [], itemsAlreadyBought: []);

  void addItemToList(String title) {
    final newListItem = ItemDataModel(
      title: title,
      isCompleted: false,
      createdAt: DateTime.now(),
    );
    state = state.copyWith(
      itemsNeedToBuy: [...state.itemsNeedToBuy, newListItem],
    );
  }

  void remoteItemFromList(ItemDataModel listItem) {
    try {
      if (!listItem.isCompleted) {
        state.itemsNeedToBuy.remove(listItem);
        final newList = state.itemsNeedToBuy;
        state = state.copyWith(itemsNeedToBuy: [...newList]);
      } else {
        state.itemsAlreadyBought.remove(listItem);
        final newList = state.itemsAlreadyBought;
        state = state.copyWith(itemsAlreadyBought: [...newList]);
      }
    } catch (error) {
      throw Exception('Couldn\'t remove the item from the list.');
    }
  }

  bool doesItemAlreadyExists(String title) {
    return state.itemsNeedToBuy.where((item) => item.title == title).isNotEmpty;
  }

  void toggleItem(ItemDataModel item) {
    try {
      if (item.isCompleted) {
        state.itemsNeedToBuy.remove(item);
        final newList = state.itemsNeedToBuy;
        state = state.copyWith(
          itemsNeedToBuy: [...newList],
          itemsAlreadyBought: [...state.itemsAlreadyBought, item],
        );
      } else {
        state.itemsAlreadyBought.remove(item);
        final newList = state.itemsAlreadyBought;
        state = state.copyWith(
          itemsAlreadyBought: [...newList],
          itemsNeedToBuy: [...state.itemsNeedToBuy, item],
        );
      }
    } catch (error) {
      debugPrint('Here is the Error: $error');
    }
  }
}

final listRef = NotifierProvider<ListController, KitchenListState>(
  ListController.new,
);
