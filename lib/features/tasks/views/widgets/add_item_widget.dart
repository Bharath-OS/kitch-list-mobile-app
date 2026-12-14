import 'package:flutter_learning/core/themes/app_text_styles.dart';
import 'package:flutter_learning/core/themes/colors.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class AddItemWidget extends ConsumerWidget {
  final TextEditingController controller = TextEditingController();

  AddItemWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(40),
            blurRadius: 5,
            offset: Offset(0, 6),
          ),
        ],
        borderRadius: BorderRadius.circular(35),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.add, color: AppColors.white, size: 20),
              ),
            ),
            Expanded(
              child: TextField(
                controller: controller,
                cursorColor: AppColors.inputFieldTextColor,
                decoration: InputDecoration(
                  contentPadding: EdgeInsetsGeometry.only(left: 20),
                  hintText: 'Add an item...',
                  hintStyle: AppTextStyles.inputTextStyle,
                  border: InputBorder.none,
                ),
                style: AppTextStyles.inputTextStyle,
              ),
            ),
            GestureDetector(
              onTap: () async {
                final String listTitle = controller.text.trim();
                if (listTitle.isEmpty) {
                  return;
                } else if (await ref
                    .read(listRef.notifier)
                    .doesItemAlreadyExists(listTitle)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('This item already exist in the list.'),
                    ),
                  );
                  return;
                }
                ref
                    .read(listRef.notifier)
                    .addItemToList(controller.text.trim());
                controller.clear();
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                  child: Center(
                    child: Text('Add', style: AppTextStyles.buttonTextStyle),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
