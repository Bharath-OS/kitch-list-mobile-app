// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ItemDataModelAdapter extends TypeAdapter<ItemDataModel> {
  @override
  final int typeId = 0;

  @override
  ItemDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ItemDataModel(
      id: fields[0] as String?,
      title: fields[1] as String,
      createdAt: fields[3] as DateTime,
      isCompleted: fields[2] as bool,
      updatedAt: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ItemDataModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.isCompleted)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
