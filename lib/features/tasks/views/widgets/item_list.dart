import 'package:flutter_learning/core/themes/app_text_styles.dart';
import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_learning/features/tasks/models/kitchen_list_state.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:flutter_learning/features/tasks/views/widgets/list_tile_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ItemLists extends ConsumerWidget {
  const ItemLists({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final kitchenListStateRef = ref.watch(listRef);
    return kitchenListStateRef.when(
      data: (KitchenListState data) {
        return SliverMainAxisGroup(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            if (data.itemsNeedToBuy.isNotEmpty) ...[
              const SliverToBoxAdapter(
                child: Text('Need to Buy', style: AppTextStyles.listTitleText),
              ),
              _NeedsBuyItemListSectionWidget(
                needToBuyItemsList: data.itemsNeedToBuy,
              ),
            ],
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            if (data.itemsAlreadyBought.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: const Text(
                  'Purchased',
                  style: AppTextStyles.listTitleText,
                ),
              ),
              _BoughtItemsListSectionWidget(
                boughtItemList: data.itemsAlreadyBought,
              ),
            ],
          ],
        );
      },
      error: (Object error, StackTrace stackTrace) {
        return SliverToBoxAdapter(child: Center(child: Text(error.toString())));
      },
      loading: () {
        return SliverToBoxAdapter(
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

class _NeedsBuyItemListSectionWidget extends StatelessWidget {
  const _NeedsBuyItemListSectionWidget({required this.needToBuyItemsList});
  final List<ItemDataModel> needToBuyItemsList;

  @override
  Widget build(BuildContext context) {
    return SliverFixedExtentList.builder(
      itemExtent: 70,
      itemCount: needToBuyItemsList.length,
      itemBuilder: (BuildContext context, int index) =>
          ListTileWidget(listItem: needToBuyItemsList[index]),
    );
  }
}

class _BoughtItemsListSectionWidget extends StatelessWidget {
  const _BoughtItemsListSectionWidget({required this.boughtItemList});
  final List<ItemDataModel> boughtItemList;

  @override
  Widget build(BuildContext context) {
    return SliverFixedExtentList.builder(
      itemCount: boughtItemList.length,
      itemBuilder: ((ctx, index) =>
          ListTileWidget(listItem: boughtItemList[index])),
      itemExtent: 70,
    );
  }
}
