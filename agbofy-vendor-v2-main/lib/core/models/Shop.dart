import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'Address.dart';
import 'Description.dart';
import 'Splash.dart';
import 'ThemeShop.dart';

part 'Shop.g.dart';

@HiveType(typeId: 5)
class Shop {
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
  final String? customerId;
  @HiveField(8)
  final dynamic image;
  @HiveField(9)
  final dynamic favicon;
  @HiveField(10)
  final String? localDomain;
  @HiveField(11)
  final dynamic domain;
  @HiveField(12)
  final Splash? splash;
  @HiveField(13)
  final Description? name;
  @HiveField(14)
  final Description? description;
  @HiveField(15)
  final dynamic maintenance;
  @HiveField(16)
  final dynamic active;
  @HiveField(17)
  final dynamic delivery;
  @HiveField(18)
  final String? addressId;
  @HiveField(19)
  final String? currency;
  @HiveField(20)
  final dynamic subscriptionIds;
  @HiveField(21)
  final dynamic abuseIds;
  @HiveField(22)
  final dynamic language;
  @HiveField(23)
  final ThemeShop? lightTheme;
  @HiveField(24)
  final ThemeShop? darkTheme;
  @HiveField(25)
  final dynamic storeLinks;
  @HiveField(26)
  final dynamic socialLinks;
  @HiveField(27)
  final dynamic level;
  @HiveField(28)
  final dynamic otherSalePlatform;
  @HiveField(29)
  final dynamic category;
  @HiveField(30)
  final dynamic usageType;
  @HiveField(31)
  final Address? address;
  @HiveField(32)
  final dynamic subscriptions;
  @HiveField(33)
  final dynamic noteAndComments;
  @HiveField(34)
  final dynamic abuses;

  Shop({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.customerId,
    this.image,
    this.favicon,
    this.localDomain,
    this.domain,
    this.splash,
    this.name,
    this.description,
    this.maintenance,
    this.active,
    this.delivery,
    this.addressId,
    this.currency,
    this.subscriptionIds,
    this.abuseIds,
    this.language,
    this.lightTheme,
    this.darkTheme,
    this.storeLinks,
    this.socialLinks,
    this.level,
    this.otherSalePlatform,
    this.category,
    this.usageType,
    this.address,
    this.subscriptions,
    this.noteAndComments,
    this.abuses,
  });

  Shop copyWith({
    DateTime? createdAt,
    bool? deleted,
    dynamic deletedAt,
    String? id,
    bool? isActive,
    dynamic lastUpdated,
    String? customerId,
    dynamic image,
    dynamic favicon,
    String? localDomain,
    dynamic domain,
    Splash? splash,
    Description? name,
    Description? description,
    dynamic maintenance,
    dynamic active,
    dynamic delivery,
    String? addressId,
    String? currency,
    dynamic subscriptionIds,
    dynamic abuseIds,
    dynamic language,
    ThemeShop? lightTheme,
    ThemeShop? darkTheme,
    dynamic storeLinks,
    dynamic socialLinks,
    dynamic level,
    dynamic otherSalePlatform,
    dynamic category,
    dynamic usageType,
    Address? address,
    dynamic subscriptions,
    dynamic noteAndComments,
    dynamic abuses,
  }) =>
      Shop(
        createdAt: createdAt ?? this.createdAt,
        deleted: deleted ?? this.deleted,
        deletedAt: deletedAt ?? this.deletedAt,
        id: id ?? this.id,
        isActive: isActive ?? this.isActive,
        lastUpdated: lastUpdated ?? this.lastUpdated,
        customerId: customerId ?? this.customerId,
        image: image ?? this.image,
        favicon: favicon ?? this.favicon,
        localDomain: localDomain ?? this.localDomain,
        domain: domain ?? this.domain,
        splash: splash ?? this.splash,
        name: name ?? this.name,
        description: description ?? this.description,
        maintenance: maintenance ?? this.maintenance,
        active: active ?? this.active,
        delivery: delivery ?? this.delivery,
        addressId: addressId ?? this.addressId,
        currency: currency ?? this.currency,
        subscriptionIds: subscriptionIds ?? this.subscriptionIds,
        abuseIds: abuseIds ?? this.abuseIds,
        language: language ?? this.language,
        lightTheme: lightTheme ?? this.lightTheme,
        darkTheme: darkTheme ?? this.darkTheme,
        storeLinks: storeLinks ?? this.storeLinks,
        socialLinks: socialLinks ?? this.socialLinks,
        level: level ?? this.level,
        otherSalePlatform: otherSalePlatform ?? this.otherSalePlatform,
        category: category ?? this.category,
        usageType: usageType ?? this.usageType,
        address: address ?? this.address,
        subscriptions: subscriptions ?? this.subscriptions,
        noteAndComments: noteAndComments ?? this.noteAndComments,
        abuses: abuses ?? this.abuses,
      );

  factory Shop.fromJson(String str) => Shop.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Shop.fromMap(Map<String, dynamic> json) => Shop(
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        deleted: json["deleted"],
        deletedAt: json["deletedAt"],
        id: json["id"],
        isActive: json["isActive"],
        lastUpdated: json["lastUpdated"],
        customerId: json["customerId"],
        image: json["image"],
        favicon: json["favicon"],
        localDomain: json["localDomain"],
        domain: json["domain"],
        splash: json["splash"] == null ? null : Splash.fromMap(json["splash"]),
        name: json["name"] == null ? null : Description.fromMap(json["name"]),
        description: json["description"] == null
            ? null
            : Description.fromMap(json["description"]),
        maintenance: json["maintenance"],
        active: json["active"],
        delivery: json["delivery"],
        addressId: json["addressId"],
        currency: json["currency"],
        subscriptionIds: json["subscriptionIds"],
        abuseIds: json["abuseIds"],
        language: json["language"],
        lightTheme: json["lightTheme"] == null
            ? null
            : ThemeShop.fromMap(json["lightTheme"]),
        darkTheme: json["darkTheme"] == null
            ? null
            : ThemeShop.fromMap(json["darkTheme"]),
        storeLinks: json["storeLinks"],
        socialLinks: json["socialLinks"],
        level: json["level"],
        otherSalePlatform: json["otherSalePlatform"],
        category: json["category"],
        usageType: json["usageType"],
        address:
            json["address"] == null ? null : Address.fromMap(json["address"]),
        subscriptions: json["subscriptions"],
        noteAndComments: json["noteAndComments"],
        abuses: json["abuses"],
      );

  Map<String, dynamic> toMap() => {
        "createdAt": createdAt?.toIso8601String(),
        "deleted": deleted,
        "deletedAt": deletedAt,
        "id": id,
        "isActive": isActive,
        "lastUpdated": lastUpdated,
        "customerId": customerId,
        "image": image,
        "favicon": favicon,
        "localDomain": localDomain,
        "domain": domain,
        "splash": splash?.toMap(),
        "name": name?.toMap(),
        "description": description?.toMap(),
        "maintenance": maintenance,
        "active": active,
        "delivery": delivery,
        "addressId": addressId,
        "currency": currency,
        "subscriptionIds": subscriptionIds,
        "abuseIds": abuseIds,
        "language": language,
        "lightTheme": lightTheme?.toMap(),
        "darkTheme": darkTheme?.toMap(),
        "storeLinks": storeLinks,
        "socialLinks": socialLinks,
        "level": level,
        "otherSalePlatform": otherSalePlatform,
        "category": category,
        "usageType": usageType,
        "address": address?.toMap(),
        "subscriptions": subscriptions,
        "noteAndComments": noteAndComments,
        "abuses": abuses,
      };

  Image get networkImageShop => Image.network(
        image ??
            "https://ui-avatars.com/api/?background=FCF6F1&color=FE7B3F&size=80&name=${name?.lang!.split(' ').join("+")}",
      );

  String get initialName => "${name?.lang!.substring(0, 2)}".toUpperCase();
}
