import 'package:flutter_learning/features/tasks/models/item_data_model.dart';

class KitchenListState {
  List<ItemDataModel> itemsNeedToBuy;
  List<ItemDataModel> itemsAlreadyBought;

  KitchenListState({
    required this.itemsNeedToBuy,
    required this.itemsAlreadyBought,
  });

  KitchenListState copyWith({
    List<ItemDataModel>? itemsAlreadyBought,
    List<ItemDataModel>? itemsNeedToBuy,
  }) {
    return KitchenListState(
      itemsNeedToBuy: itemsNeedToBuy ?? this.itemsNeedToBuy,
      itemsAlreadyBought: itemsAlreadyBought ?? this.itemsAlreadyBought,
    );
  }
}
