// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'User.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 9;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      createdAt: fields[1] as DateTime?,
      deleted: fields[2] as bool?,
      id: fields[3] as String?,
      isActive: fields[4] as bool?,
      firstName: fields[5] as String?,
      dataRepresentation: fields[6] as DataRepresentation?,
      email: fields[7] as String?,
      emailVerified: fields[8] as bool?,
      phone: fields[9] as String?,
      verificationState: fields[10] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(10)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.deleted)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.isActive)
      ..writeByte(5)
      ..write(obj.firstName)
      ..writeByte(6)
      ..write(obj.dataRepresentation)
      ..writeByte(7)
      ..write(obj.email)
      ..writeByte(8)
      ..write(obj.emailVerified)
      ..writeByte(9)
      ..write(obj.phone)
      ..writeByte(10)
      ..write(obj.verificationState);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
