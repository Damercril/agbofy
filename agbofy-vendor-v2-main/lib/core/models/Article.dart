import 'dart:convert';

import 'package:agbofy_merchant_app/core/models/Category.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'Description.dart';
import 'Shop.dart';

class Article {
  final DateTime? createdAt;
  final bool? deleted;
  final dynamic deletedAt;
  final String? id;
  final bool? isActive;
  final dynamic lastUpdated;
  final String? shopId;
  final int? quantity;
  final int? price;
  final Description? name;
  final Description? description;
  final dynamic kindsIds;
  final dynamic stockIds;
  final dynamic notesAndCommentsIds;
  final dynamic abusesIds;
  final List<String>? images;
  final String? mainCategoryId;
  final List<String>? otherCategoryIds;
  final Shop? shop;
  final Category? mainCategory;
  final List<Category>? otherCategories;
  final dynamic kinds;
  final dynamic stock;
  final dynamic notesAndComments;
  final dynamic abuses;

  Article({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.shopId,
    this.quantity,
    this.price,
    this.name,
    this.description,
    this.kindsIds,
    this.stockIds,
    this.notesAndCommentsIds,
    this.abusesIds,
    this.images,
    this.mainCategoryId,
    this.otherCategoryIds,
    this.shop,
    this.mainCategory,
    this.otherCategories,
    this.kinds,
    this.stock,
    this.notesAndComments,
    this.abuses,
  });

  factory Article.fromJson(String str) => Article.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Article.fromMap(Map<String, dynamic> json) => Article(
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    deleted: json["deleted"],
    deletedAt: json["deletedAt"],
    id: json["id"],
    isActive: json["isActive"],
    lastUpdated: json["lastUpdated"],
    shopId: json["shopId"],
    quantity: json["quantity"],
    price: json["price"],
    name: json["name"] == null ? null : Description.fromMap(json["name"]),
    description: json["description"] == null ? null : Description.fromMap(json["description"]),
    kindsIds: json["kindsIds"],
    stockIds: json["stockIds"],
    notesAndCommentsIds: json["notesAndCommentsIds"],
    abusesIds: json["abusesIds"],
    images: json["images"] == null ? [] : List<String>.from(json["images"]!.map((x) => x)),
    mainCategoryId: json["mainCategoryId"],
    otherCategoryIds: json["otherCategoryIds"] == null ? [] : List<String>.from(json["otherCategoryIds"]!.map((x) => x)),
    shop: json["shop"] == null ? null : Shop.fromMap(json["shop"]),
    mainCategory: json["mainCategory"] == null ? null : Category.fromMap(json["mainCategory"]),
    otherCategories: json["otherCategories"] == null ? [] : List<Category>.from(json["otherCategories"]!.map((x) => Category.fromMap(x))),
    kinds: json["kinds"],
    stock: json["stock"],
    notesAndComments: json["notesAndComments"],
    abuses: json["abuses"],
  );

  Map<String, dynamic> toMap() => {
    "createdAt": createdAt?.toIso8601String(),
    "deleted": deleted,
    "deletedAt": deletedAt,
    "id": id,
    "isActive": isActive,
    "lastUpdated": lastUpdated,
    "shopId": shopId,
    "quantity": quantity,
    "price": price,
    "name": name?.toMap(),
    "description": description?.toMap(),
    "kindsIds": kindsIds,
    "stockIds": stockIds,
    "notesAndCommentsIds": notesAndCommentsIds,
    "abusesIds": abusesIds,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
    "mainCategoryId": mainCategoryId,
    "otherCategoryIds": otherCategoryIds == null ? [] : List<dynamic>.from(otherCategoryIds!.map((x) => x)),
    "shop": shop?.toMap(),
    "mainCategory": mainCategory?.toMap(),
    "otherCategories": otherCategories == null ? [] : List<dynamic>.from(otherCategories!.map((x) => x)),
    "kinds": kinds,
    "stock": stock,
    "notesAndComments": notesAndComments,
    "abuses": abuses,
  };

  bool get isPublish => isActive ?? false;

  String get createdAtFormat => DateFormat("dd LLLL yyy", "fr_FR").format(createdAt!);

  String get pathImage =>
      (images ?? []).firstOrNull ??
      "https://ui-avatars.com/api/?background=FCF6F1&color=FE7B3F&size=80&name=${name?.lang!.split(' ').join("+")}";

  Image get networkImage => Image.network(pathImage);
}
