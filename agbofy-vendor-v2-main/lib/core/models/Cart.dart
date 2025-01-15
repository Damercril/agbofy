import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:agbofy_merchant_app/core/models/Description.dart';
import 'package:flutter/material.dart';

class Cart {
  final DateTime? createdAt;
  final bool? deleted;
  final dynamic deletedAt;
  final String? id;
  final bool? isActive;
  final dynamic lastUpdated;
  final String? articleId;
  final int? quantity;
  final int? price;
  final int? totalPrice;
  final Description? articleName;
  final List<String>? articleImage;

  Cart({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.articleId,
    this.quantity,
    this.price,
    this.totalPrice,
    this.articleName,
    this.articleImage,
  });

  factory Cart.fromJson(String str) => Cart.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Cart.fromMap(Map<String, dynamic> json) => Cart(
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    deleted: json["deleted"],
    deletedAt: json["deletedAt"],
    id: json["id"],
    isActive: json["isActive"],
    lastUpdated: json["lastUpdated"],
    articleId: json["articleId"],
    quantity: json["quantity"],
    price: json["price"],
    totalPrice: json["totalPrice"],
    articleName: json["articleName"] == null ? null : Description.fromMap(json["articleName"]),
    articleImage: json["articleImage"] == null ? [] : List<String>.from(json["articleImage"]!.map((x) => x)),
  );

  Map<String, dynamic> toMap() => {
    "createdAt": createdAt?.toIso8601String(),
    "deleted": deleted,
    "deletedAt": deletedAt,
    "id": id,
    "isActive": isActive,
    "lastUpdated": lastUpdated,
    "articleId": articleId,
    "quantity": quantity,
    "price": price,
    "totalPrice": totalPrice,
    "articleName": articleName?.toMap(),
    "articleImage": articleImage == null ? [] : List<dynamic>.from(articleImage!.map((x) => x)),
  };


  String get createdAtFormat => DateFormat("dd-MM-yyyy",).format(createdAt!);

  String get pathImage =>
      (articleImage ?? []).firstOrNull ??
          "https://ui-avatars.com/api/?background=FCF6F1&color=FE7B3F&size=80&name=${articleName?.lang!.split(' ').join("+")}";

  Image get networkImage => Image.network(pathImage);
}


