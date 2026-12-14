import 'package:flutter_learning/core/themes/app_text_styles.dart';
import 'package:flutter_learning/core/themes/colors.dart';
import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:flutter_learning/features/tasks/views/widgets/edit_item_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ListTileWidget extends ConsumerStatefulWidget {
  const ListTileWidget({super.key, required this.listItem});
  final ItemDataModel listItem;

  @override
  ConsumerState<ListTileWidget> createState() => _TaskTileWidgetState();
}

class _TaskTileWidgetState extends ConsumerState<ListTileWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Consumer(
              builder: (context, ref, _) {
                return Row(
                  children: [
                    Checkbox(
                      shape: CircleBorder(),
                      value: widget.listItem.isCompleted,
                      onChanged: (newValue) {
                        widget.listItem.isCompleted = newValue!;
                        ref.read(listRef.notifier).toggleItem(widget.listItem);
                      },
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.listItem.title,
                          style: AppTextStyles.listTitleText.copyWith(
                            decoration: widget.listItem.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            decorationThickness: 2.5,
                            decorationColor: AppColors.warningColor,
                            decorationStyle: TextDecorationStyle.wavy,
                          ),
                        ),
                        // Text('subtitle', style: AppTextStyles.listSubtitleText),
                      ],
                    ),
                  ],
                );
              },
            ),
            PopupMenuButton(
              onSelected: (value) {
                switch (value) {
                  case 'edit':
                    EditItemWidget.showEditDialog(context, widget.listItem);
                    break;
                  case 'delete':
                    ref
                        .read(listRef.notifier)
                        .remoteItemFromList(widget.listItem);
                    break;
                }
              },
              itemBuilder: (context) {
                return [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                ];
              },
            ),
          ],
        ),
      ),
    );
  }
}
