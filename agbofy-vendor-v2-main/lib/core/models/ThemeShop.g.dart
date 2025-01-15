// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ThemeShop.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ThemeShopAdapter extends TypeAdapter<ThemeShop> {
  @override
  final int typeId = 8;

  @override
  ThemeShop read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ThemeShop(
      primary: fields[1] as ThemeError?,
      secondary: fields[2] as ThemeError?,
      ternary: fields[3] as ThemeError?,
      error: fields[4] as ThemeError?,
    );
  }

  @override
  void write(BinaryWriter writer, ThemeShop obj) {
    writer
      ..writeByte(4)
      ..writeByte(1)
      ..write(obj.primary)
      ..writeByte(2)
      ..write(obj.secondary)
      ..writeByte(3)
      ..write(obj.ternary)
      ..writeByte(4)
      ..write(obj.error);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThemeShopAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
