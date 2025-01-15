// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Splash.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SplashAdapter extends TypeAdapter<Splash> {
  @override
  final int typeId = 6;

  @override
  Splash read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Splash(
      image: fields[1] as dynamic,
      text: fields[2] as String?,
      surface: fields[3] as String?,
      copyRight: fields[4] as Description?,
    );
  }

  @override
  void write(BinaryWriter writer, Splash obj) {
    writer
      ..writeByte(4)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.text)
      ..writeByte(3)
      ..write(obj.surface)
      ..writeByte(4)
      ..write(obj.copyRight);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SplashAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
