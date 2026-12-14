import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'item_data_model.g.dart';

@HiveType(typeId: 0)
class ItemDataModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  bool isCompleted;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final DateTime updatedAt;

  ItemDataModel({
    String? id,
    required this.title,
    required this.createdAt,
    this.isCompleted = false,
    required this.updatedAt,
  }) : id = id ?? Uuid().v7();

  Map<String, dynamic> toMap(ItemDataModel item) {
    return {
      'id': item.id,
      'title': item.title,
      'is_completed': item.isCompleted,
      'created_at': item.createdAt,
      'updated_at': item.updatedAt,
    };
  }

  factory ItemDataModel.fromMap(Map<String, dynamic> map) {
    return ItemDataModel(
      id: map['id'],
      title: map['title'],
      isCompleted: map['is_completed'],
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
    );
  }

  ItemDataModel copyWith({String? title, bool? isCompleted}) {
    return ItemDataModel(
      id: id,
      title: title ?? this.title,
      createdAt: createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      updatedAt: DateTime.now(),
    );
  }
}
