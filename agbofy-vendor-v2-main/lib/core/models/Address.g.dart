// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Address.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AddressAdapter extends TypeAdapter<Address> {
  @override
  final int typeId = 1;

  @override
  Address read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Address(
      createdAt: fields[1] as DateTime?,
      deleted: fields[2] as bool?,
      deletedAt: fields[3] as dynamic,
      id: fields[4] as String?,
      isActive: fields[5] as bool?,
      lastUpdated: fields[6] as dynamic,
      name: fields[7] as dynamic,
      telephone: (fields[8] as List?)?.cast<String>(),
      localityId: fields[9] as dynamic,
      address: fields[10] as dynamic,
      building: fields[11] as dynamic,
      entry: fields[12] as dynamic,
      appartement: fields[13] as dynamic,
      position: fields[14] as Position?,
      locality: fields[15] as dynamic,
    );
  }

  @override
  void write(BinaryWriter writer, Address obj) {
    writer
      ..writeByte(15)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.deleted)
      ..writeByte(3)
      ..write(obj.deletedAt)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(5)
      ..write(obj.isActive)
      ..writeByte(6)
      ..write(obj.lastUpdated)
      ..writeByte(7)
      ..write(obj.name)
      ..writeByte(8)
      ..write(obj.telephone)
      ..writeByte(9)
      ..write(obj.localityId)
      ..writeByte(10)
      ..write(obj.address)
      ..writeByte(11)
      ..write(obj.building)
      ..writeByte(12)
      ..write(obj.entry)
      ..writeByte(13)
      ..write(obj.appartement)
      ..writeByte(14)
      ..write(obj.position)
      ..writeByte(15)
      ..write(obj.locality);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddressAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
