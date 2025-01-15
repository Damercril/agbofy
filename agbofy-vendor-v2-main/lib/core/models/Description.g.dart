// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Description.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DescriptionAdapter extends TypeAdapter<Description> {
  @override
  final int typeId = 2;

  @override
  Description read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Description(
      lang: fields[1] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Description obj) {
    writer
      ..writeByte(1)
      ..writeByte(1)
      ..write(obj.lang);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DescriptionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
