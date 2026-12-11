import 'package:uuid/uuid.dart';

class ItemDataModel {
  final String id;
  final String title;
  bool isCompleted;
  final DateTime createdAt;

  ItemDataModel({
    required this.title,
    required this.createdAt,
    this.isCompleted = false,
  }) : id = Uuid().v7();
}
