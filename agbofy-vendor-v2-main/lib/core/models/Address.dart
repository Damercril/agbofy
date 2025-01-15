
import 'dart:convert';

import 'package:agbofy_merchant_app/core/models/Position.dart';
import 'package:hive/hive.dart';

part 'Address.g.dart';

@HiveType(typeId: 1)
class Address {
  @HiveField(1)
  final DateTime? createdAt;
  @HiveField(2)
  final bool? deleted;
  @HiveField(3)
  final dynamic deletedAt;
  @HiveField(4)
  final String? id;
  @HiveField(5)
  final bool? isActive;
  @HiveField(6)
  final dynamic lastUpdated;
  @HiveField(7)
  final dynamic name;
  @HiveField(8)
  final List<String>? telephone;
  @HiveField(9)
  final dynamic localityId;
  @HiveField(10)
  final dynamic address;
  @HiveField(11)
  final dynamic building;
  @HiveField(12)
  final dynamic entry;
  @HiveField(13)
  final dynamic appartement;
  @HiveField(14)
  final Position? position;
  @HiveField(15)
  final dynamic locality;

  Address({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.name,
    this.telephone,
    this.localityId,
    this.address,
    this.building,
    this.entry,
    this.appartement,
    this.position,
    this.locality,
  });

  Address copyWith({
    DateTime? createdAt,
    bool? deleted,
    dynamic deletedAt,
    String? id,
    bool? isActive,
    dynamic lastUpdated,
    dynamic name,
    List<String>? telephone,
    dynamic localityId,
    dynamic address,
    dynamic building,
    dynamic entry,
    dynamic appartement,
    Position? position,
    dynamic locality,
  }) =>
      Address(
        createdAt: createdAt ?? this.createdAt,
        deleted: deleted ?? this.deleted,
        deletedAt: deletedAt ?? this.deletedAt,
        id: id ?? this.id,
        isActive: isActive ?? this.isActive,
        lastUpdated: lastUpdated ?? this.lastUpdated,
        name: name ?? this.name,
        telephone: telephone ?? this.telephone,
        localityId: localityId ?? this.localityId,
        address: address ?? this.address,
        building: building ?? this.building,
        entry: entry ?? this.entry,
        appartement: appartement ?? this.appartement,
        position: position ?? this.position,
        locality: locality ?? this.locality,
      );

  factory Address.fromJson(String str) => Address.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Address.fromMap(Map<String, dynamic> json) => Address(
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    deleted: json["deleted"],
    deletedAt: json["deletedAt"],
    id: json["id"],
    isActive: json["isActive"],
    lastUpdated: json["lastUpdated"],
    name: json["name"],
    telephone: json["telephone"] == null
        ? []
        : List<String>.from(json["telephone"]!.map((x) => x)),
    localityId: json["localityId"],
    address: json["address"],
    building: json["building"],
    entry: json["entry"],
    appartement: json["appartement"],
    position: json["position"] == null
        ? null
        : Position.fromMap(json["position"]),
    locality: json["locality"],
  );

  Map<String, dynamic> toMap() => {
    "createdAt": createdAt?.toIso8601String(),
    "deleted": deleted,
    "deletedAt": deletedAt,
    "id": id,
    "isActive": isActive,
    "lastUpdated": lastUpdated,
    "name": name,
    "telephone": telephone == null
        ? []
        : List<dynamic>.from(telephone!.map((x) => x)),
    "localityId": localityId,
    "address": address,
    "building": building,
    "entry": entry,
    "appartement": appartement,
    "position": position?.toMap(),
    "locality": locality,
  };
}