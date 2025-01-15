import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'Description.dart';

class Category {
  final DateTime? createdAt;
  final bool? deleted;
  final dynamic deletedAt;
  final String? id;
  final bool? isActive;
  final dynamic lastUpdated;
  final String? shopId;
  final Description? name;
  final Description? description;
  final dynamic parentId;
  final String? image;
  final dynamic parent;

  Category({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.shopId,
    this.name,
    this.description,
    this.parentId,
    this.image,
    this.parent,
  });

  factory Category.fromJson(String str) => Category.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Category.fromMap(Map<String, dynamic> json) => Category(
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        deleted: json["deleted"],
        deletedAt: json["deletedAt"],
        id: json["id"],
        isActive: json["isActive"],
        lastUpdated: json["lastUpdated"],
        shopId: json["shopId"],
        name: json["name"] == null ? null : Description.fromMap(json["name"]),
        description: json["description"] == null
            ? null
            : Description.fromMap(json["description"]),
        parentId: json["parentId"],
        image: json["image"],
        parent: json["parent"],
      );

  Map<String, dynamic> toMap() => {
        "createdAt": createdAt?.toIso8601String(),
        "deleted": deleted,
        "deletedAt": deletedAt,
        "id": id,
        "isActive": isActive,
        "lastUpdated": lastUpdated,
        "shopId": shopId,
        "name": name?.toMap(),
        "description": description?.toMap(),
        "parentId": parentId,
        "image": image,
        "parent": parent,
      };

  bool get isPublish => isActive ?? false;

  String get createdAtFormat => DateFormat("dd-MM-yy").format(createdAt!);

  String get pathImage =>
      image ??
      "https://ui-avatars.com/api/?background=FCF6F1&color=FE7B3F&size=80&name=${name?.lang!.split(' ').join("+")}";

  Image get networkImage => Image.network(pathImage);
}
