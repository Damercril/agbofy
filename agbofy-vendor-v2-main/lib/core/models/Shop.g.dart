// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Shop.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ShopAdapter extends TypeAdapter<Shop> {
  @override
  final int typeId = 5;

  @override
  Shop read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Shop(
      createdAt: fields[1] as DateTime?,
      deleted: fields[2] as bool?,
      deletedAt: fields[3] as dynamic,
      id: fields[4] as String?,
      isActive: fields[5] as bool?,
      lastUpdated: fields[6] as dynamic,
      customerId: fields[7] as String?,
      image: fields[8] as dynamic,
      favicon: fields[9] as dynamic,
      localDomain: fields[10] as String?,
      domain: fields[11] as dynamic,
      splash: fields[12] as Splash?,
      name: fields[13] as Description?,
      description: fields[14] as Description?,
      maintenance: fields[15] as dynamic,
      active: fields[16] as dynamic,
      delivery: fields[17] as dynamic,
      addressId: fields[18] as String?,
      currency: fields[19] as String?,
      subscriptionIds: fields[20] as dynamic,
      abuseIds: fields[21] as dynamic,
      language: fields[22] as dynamic,
      lightTheme: fields[23] as ThemeShop?,
      darkTheme: fields[24] as ThemeShop?,
      storeLinks: fields[25] as dynamic,
      socialLinks: fields[26] as dynamic,
      level: fields[27] as dynamic,
      otherSalePlatform: fields[28] as dynamic,
      category: fields[29] as dynamic,
      usageType: fields[30] as dynamic,
      address: fields[31] as Address?,
      subscriptions: fields[32] as dynamic,
      noteAndComments: fields[33] as dynamic,
      abuses: fields[34] as dynamic,
    );
  }

  @override
  void write(BinaryWriter writer, Shop obj) {
    writer
      ..writeByte(34)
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
      ..write(obj.customerId)
      ..writeByte(8)
      ..write(obj.image)
      ..writeByte(9)
      ..write(obj.favicon)
      ..writeByte(10)
      ..write(obj.localDomain)
      ..writeByte(11)
      ..write(obj.domain)
      ..writeByte(12)
      ..write(obj.splash)
      ..writeByte(13)
      ..write(obj.name)
      ..writeByte(14)
      ..write(obj.description)
      ..writeByte(15)
      ..write(obj.maintenance)
      ..writeByte(16)
      ..write(obj.active)
      ..writeByte(17)
      ..write(obj.delivery)
      ..writeByte(18)
      ..write(obj.addressId)
      ..writeByte(19)
      ..write(obj.currency)
      ..writeByte(20)
      ..write(obj.subscriptionIds)
      ..writeByte(21)
      ..write(obj.abuseIds)
      ..writeByte(22)
      ..write(obj.language)
      ..writeByte(23)
      ..write(obj.lightTheme)
      ..writeByte(24)
      ..write(obj.darkTheme)
      ..writeByte(25)
      ..write(obj.storeLinks)
      ..writeByte(26)
      ..write(obj.socialLinks)
      ..writeByte(27)
      ..write(obj.level)
      ..writeByte(28)
      ..write(obj.otherSalePlatform)
      ..writeByte(29)
      ..write(obj.category)
      ..writeByte(30)
      ..write(obj.usageType)
      ..writeByte(31)
      ..write(obj.address)
      ..writeByte(32)
      ..write(obj.subscriptions)
      ..writeByte(33)
      ..write(obj.noteAndComments)
      ..writeByte(34)
      ..write(obj.abuses);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShopAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
