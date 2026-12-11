import 'package:flutter_learning/core/themes/app_text_styles.dart';
import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:flutter_learning/features/tasks/views/widgets/list_tile_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ItemLists extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final kitchenListStateRef = ref.watch(listRef);

    return Expanded(
      child: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          SizedBox(height: 20,),
          Visibility(
            visible: kitchenListStateRef.itemsNeedToBuy.isNotEmpty,
            child: _NeedsBuyItemListSectionWidget(
              needToBuyItemsList: kitchenListStateRef.itemsNeedToBuy,
            ),
          ),
          SizedBox(height: 20),
          Visibility(
            visible: kitchenListStateRef.itemsAlreadyBought.isNotEmpty,
            child: _BoughtItemsListSectionWidget(
              boughtItemList: kitchenListStateRef.itemsAlreadyBought,
            ),
          ),
        ],
      ),
    );
  }
}

class _NeedsBuyItemListSectionWidget extends StatelessWidget {
  const _NeedsBuyItemListSectionWidget({required this.needToBuyItemsList});
  final List<ItemDataModel> needToBuyItemsList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Need to Buy',style: AppTextStyles.listTitleText,),
        ...needToBuyItemsList.map((item) => ListTileWidget(listItem: item)),
      ],
    );
  }
}

class _BoughtItemsListSectionWidget extends StatelessWidget {
  const _BoughtItemsListSectionWidget({required this.boughtItemList});
  final List<ItemDataModel> boughtItemList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Purchased',style: AppTextStyles.listTitleText,),
        ...boughtItemList.map((item) => ListTileWidget(listItem: item)),
      ],
    );
  }
}
