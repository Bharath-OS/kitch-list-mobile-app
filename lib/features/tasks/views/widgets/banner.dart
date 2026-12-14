import 'package:flutter_learning/core/themes/colors.dart';
import 'package:flutter_learning/features/tasks/models/kitchen_list_state.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ListBanner extends ConsumerWidget {
  const ListBanner({super.key});

  @override
  Widget build(BuildContext context, ref) {
    late final int countOfItemsNeedsToBuy;
    late final int countOfItemsAlreadyBought;
    final kitchenListStateRef = ref.watch(listRef);
    kitchenListStateRef.when(
      data: (KitchenListState data) {
        countOfItemsNeedsToBuy = data.itemsNeedToBuy.length;
        countOfItemsAlreadyBought = data.itemsAlreadyBought.length;
      },
      error: (Object error, StackTrace stackTrace) {},
      loading: () {},
    );

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: AppColors.primary.withAlpha(100), blurRadius: 5),
        ],
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage('assets/banner_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8, left: 8),
              child: Image(
                image: AssetImage('assets/cart_image.png'),
                height: 120,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                RichText(
                  text: TextSpan(
                    text: countOfItemsNeedsToBuy.toString(),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                    children: [
                      TextSpan(
                        text:
                            ' item${countOfItemsNeedsToBuy > 1 ? 's' : ''} need buying',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 18,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                Text('$countOfItemsAlreadyBought already bought'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
