import 'package:flutter/cupertino.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:flutter_learning/features/tasks/views/widgets/banner.dart';
import 'package:flutter_learning/features/tasks/views/widgets/item_list.dart';
import 'package:flutter_learning/features/tasks/views/widgets/add_item_widget.dart';
import 'package:flutter_learning/features/tasks/views/widgets/custom_app_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class KitchenListView extends StatelessWidget {
  const KitchenListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 23),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Consumer(
                builder: (context, ref, _) {
                  return Visibility(
                    visible: ref.watch(listRef).itemsNeedToBuy.isNotEmpty,
                    child: ListBanner(),
                  );
                },
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(child: AddItemWidget()),
            ItemLists(),
          ],
        ),
      ),
    );
  }
}
