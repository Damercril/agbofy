import 'dart:convert';

import 'package:flutter/material.dart';

import 'Address.dart';
import 'Shop.dart';

class DeliveryMan {
  final DateTime? createdAt;
  final bool? deleted;
  final DateTime? deletedAt;
  final String? id;
  final bool? isActive;
  final DateTime? lastUpdated;
  final String? firstName;
  final String? lastName;
  final String? avatar;
  final String? gender;
  final String? email;
  final String? password;
  final String? phone;
  final String? shopId;
  final bool? online;
  final String? addressId;
  final List<dynamic>? identities;
  final Shop? shop;
  final Address? address;
  final dynamic public;

  DeliveryMan({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.firstName,
    this.lastName,
    this.avatar,
    this.gender,
    this.email,
    this.password,
    this.phone,
    this.shopId,
    this.online,
    this.addressId,
    this.identities,
    this.shop,
    this.address,
    this.public,
  });

  factory DeliveryMan.fromJson(String str) =>
      DeliveryMan.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory DeliveryMan.fromMap(Map<String, dynamic> json) => DeliveryMan(
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        deleted: json["deleted"],
        deletedAt: json["deletedAt"] == null
            ? null
            : DateTime.parse(json["deletedAt"]),
        id: json["id"],
        isActive: json["isActive"],
        lastUpdated: json["lastUpdated"] == null
            ? null
            : DateTime.parse(json["lastUpdated"]),
        firstName: json["firstName"],
        lastName: json["lastName"],
        avatar: json["avatar"],
        gender: json["gender"],
        email: json["email"],
        password: json["password"],
        phone: json["phone"],
        shopId: json["shopId"],
        online: json["online"],
        addressId: json["addressId"],
        identities: json["identities"] == null
            ? []
            : List<dynamic>.from(json["identities"]!.map((x) => x)),
        shop: json["shop"] == null ? null : Shop.fromMap(json["shop"]),
        address:
            json["address"] == null ? null : Address.fromMap(json["address"]),
        public: json["public"],
      );

  Map<String, dynamic> toMap() => {
        "createdAt": createdAt?.toIso8601String(),
        "deleted": deleted,
        "deletedAt": deletedAt?.toIso8601String(),
        "id": id,
        "isActive": isActive,
        "lastUpdated": lastUpdated?.toIso8601String(),
        "firstName": firstName,
        "lastName": lastName,
        "avatar": avatar,
        "gender": gender,
        "email": email,
        "password": password,
        "phone": phone,
        "shopId": shopId,
        "online": online,
        "addressId": addressId,
        "identities": identities == null
            ? []
            : List<dynamic>.from(identities!.map((x) => x)),
        "shop": shop?.toMap(),
        "address": address?.toMap(),
        "public": public,
      };

  Image get networkImage => Image.network(
        avatar ??
            "https://ui-avatars.com/api/?background=FCF6F1&color=FE7B3F&size=80&name=${lastName!.split(' ').join("+")}${lastName!.split(' ').join("+")}",
      );

  String get initialName =>
      "${lastName!.substring(0, 1)}${firstName!.substring(0, 1)}".toUpperCase();

  String get fullName => "$lastName $firstName";

  String? get genderName {
    if (gender == 'MALE') {
      return "Homme";
    }
    if (gender == 'FEMALE') {
      return "Femme";
    }
    return null;
  }
}
