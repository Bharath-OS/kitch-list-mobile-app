import 'package:flutter_learning/features/tasks/models/item_data_model.dart';
import 'package:flutter_learning/features/tasks/view_models/list_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditItemWidget extends ConsumerStatefulWidget {
  final ItemDataModel item;
  const EditItemWidget({super.key, required this.item});

  static Future<void> showEditDialog(
    BuildContext context,
    ItemDataModel item,
  ) => showDialog(
    context: context,
    builder: (context) => EditItemWidget(item: item),
  );

  @override
  ConsumerState<EditItemWidget> createState() => _EditItemWidgetState();
}

class _EditItemWidgetState extends ConsumerState<EditItemWidget> {
  late final TextEditingController titleTextController;
  @override
  void initState() {
    super.initState();
    titleTextController = TextEditingController(text: widget.item.title);
  }

  @override
    void dispose() {
      titleTextController.dispose();
      super.dispose();
    }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Item'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Title'),
          TextField(
            controller: titleTextController,
            decoration: InputDecoration(border: OutlineInputBorder()),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  String? title;
                  if (titleTextController.text.trim().isNotEmpty) {
                    title = titleTextController.text.trim();
                  }
                  await ref
                      .read(listRef.notifier)
                      .editListItem(oldItem: widget.item, title: title);
                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                },
                child: Text('Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
