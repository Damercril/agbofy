import 'dart:convert';

import 'package:agbofy_merchant_app/core/enums/statusOrder.dart';
import 'package:agbofy_merchant_app/core/models/Description.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../constants.dart';
import 'Cart.dart';
import 'Client.dart';
import 'DeliveryMan.dart';
import 'Position.dart';
import 'Shop.dart';

class Order {
  final DateTime? createdAt;
  final bool? deleted;
  final dynamic deletedAt;
  final String? id;
  final bool? isActive;
  final DateTime? lastUpdated;
  final String? shopId;
  final dynamic couponCode;
  final String? paymentMethode;
  final dynamic name;
  final String? telephone;
  final dynamic localityId;
  final Description? address;
  final Description? cityName;
  final dynamic buildingName;
  final dynamic entry;
  final dynamic appartement;
  final Position? position;
  final dynamic note;
  final String? deliveryManId;
  final dynamic paymentId;
  final String? clientId;
  final dynamic deliveryManPosition;
  final dynamic pickupPosition;
  final dynamic dropPosition;
  final dynamic otp;
  final String? status;
  final dynamic statusStatesIds;
  final List<String>? articleCartIds;
  final String? kindUuid;
  final dynamic kindId;
  final int? deliveryFee;
  final dynamic cancelReason;
  final DateTime? deliveryDate;
  final dynamic reelDeliveryDate;
  final dynamic locality;
  final DeliveryMan? deliveryMan;
  final Client? client;
  final Shop? shop;
  final dynamic payment;
  final dynamic statusStates;
  final List<Cart>? articlesCartList;

  Order({
    this.createdAt,
    this.deleted,
    this.deletedAt,
    this.id,
    this.isActive,
    this.lastUpdated,
    this.shopId,
    this.couponCode,
    this.paymentMethode,
    this.name,
    this.telephone,
    this.localityId,
    this.address,
    this.cityName,
    this.buildingName,
    this.entry,
    this.appartement,
    this.position,
    this.note,
    this.deliveryManId,
    this.paymentId,
    this.clientId,
    this.deliveryManPosition,
    this.pickupPosition,
    this.dropPosition,
    this.otp,
    this.status,
    this.statusStatesIds,
    this.articleCartIds,
    this.kindUuid,
    this.kindId,
    this.deliveryFee,
    this.cancelReason,
    this.deliveryDate,
    this.reelDeliveryDate,
    this.locality,
    this.deliveryMan,
    this.client,
    this.shop,
    this.payment,
    this.statusStates,
    this.articlesCartList,
  });

  factory Order.fromJson(String str) => Order.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Order.fromMap(Map<String, dynamic> json) => Order(
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        deleted: json["deleted"],
        deletedAt: json["deletedAt"],
        id: json["id"],
        isActive: json["isActive"],
        lastUpdated: json["lastUpdated"] == null
            ? null
            : DateTime.parse(json["lastUpdated"]),
        shopId: json["shopId"],
        couponCode: json["couponCode"],
        paymentMethode: json["paymentMethode"],
        name: json["name"],
        telephone: json["telephone"],
        localityId: json["localityId"],
        address: json["address"] == null
            ? null
            : Description.fromMap(json["address"]),
        cityName: json["cityName"] == null
            ? null
            : Description.fromMap(json["cityName"]),
        buildingName: json["buildingName"],
        entry: json["entry"],
        appartement: json["appartement"],
        position: json["position"] == null
            ? null
            : Position.fromMap(json["position"]),
        note: json["note"],
        deliveryManId: json["deliveryManId"],
        paymentId: json["paymentId"],
        clientId: json["clientId"],
        deliveryManPosition: json["deliveryManPosition"],
        pickupPosition: json["pickupPosition"],
        dropPosition: json["dropPosition"],
        otp: json["otp"],
        status: json["status"],
        statusStatesIds: json["statusStatesIds"],
        articleCartIds: json["articleCartIds"] == null
            ? []
            : List<String>.from(json["articleCartIds"]!.map((x) => x)),
        kindUuid: json["kindUUID"],
        kindId: json["kindId"],
        deliveryFee: json["deliveryFee"],
        cancelReason: json["cancelReason"],
        deliveryDate: json["deliveryDate"] == null
            ? null
            : DateTime.parse(json["deliveryDate"]),
        reelDeliveryDate: json["reelDeliveryDate"],
        locality: json["locality"],
        deliveryMan: json["deliveryMan"] == null
            ? null
            : DeliveryMan.fromMap(json["deliveryMan"]),
        client: json["client"] == null ? null : Client.fromMap(json["client"]),
        shop: json["shop"] == null ? null : Shop.fromMap(json["shop"]),
        payment: json["payment"],
        statusStates: json["statusStates"],
        articlesCartList: json["articlesCartList"] == null
            ? []
            : List<Cart>.from(
                json["articlesCartList"]!.map((x) => Cart.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "createdAt": createdAt?.toIso8601String(),
        "deleted": deleted,
        "deletedAt": deletedAt,
        "id": id,
        "isActive": isActive,
        "lastUpdated": lastUpdated?.toIso8601String(),
        "shopId": shopId,
        "couponCode": couponCode,
        "paymentMethode": paymentMethode,
        "name": name,
        "telephone": telephone,
        "localityId": localityId,
        "address": address?.toMap(),
        "cityName": cityName?.toMap(),
        "buildingName": buildingName,
        "entry": entry,
        "appartement": appartement,
        "position": position?.toMap(),
        "note": note,
        "deliveryManId": deliveryManId,
        "paymentId": paymentId,
        "clientId": clientId,
        "deliveryManPosition": deliveryManPosition,
        "pickupPosition": pickupPosition,
        "dropPosition": dropPosition,
        "otp": otp,
        "status": status,
        "statusStatesIds": statusStatesIds,
        "articleCartIds": articleCartIds == null
            ? []
            : List<dynamic>.from(articleCartIds!.map((x) => x)),
        "kindUUID": kindUuid,
        "kindId": kindId,
        "deliveryFee": deliveryFee,
        "cancelReason": cancelReason,
        "deliveryDate": deliveryDate?.toIso8601String(),
        "reelDeliveryDate": reelDeliveryDate,
        "locality": locality,
        "deliveryMan": deliveryMan?.toMap(),
        "client": client?.toMap(),
        "shop": shop?.toMap(),
        "payment": payment,
        "statusStates": statusStates,
        "articlesCartList": articlesCartList == null
            ? []
            : List<dynamic>.from(articlesCartList!.map((x) => x.toMap())),
      };

  String get createdAtFormat =>
      DateFormat("dd LLLL yyyy", "fr_FR").format(createdAt ?? DateTime.now());

  String get deliveryDateFormat => DateFormat("EE dd LLL yyyy", "fr_FR")
      .format(deliveryDate ?? DateTime.now());

  String get statusOrderName {
    try {
      var status = STATUS_ORDER.values.byName(this.status ?? "");
      switch (status) {
        case STATUS_ORDER.CREATED:
          return "Nouvelle commande";
        case STATUS_ORDER.ACCEPTED:
          return "Commande acceptée";
        case STATUS_ORDER.PREPARED:
          return "Préparation de la commande";
        case STATUS_ORDER.PICKUP:
          return "Commande récupérée";
        case STATUS_ORDER.ONGOING:
          return "Commande en cours";
        case STATUS_ORDER.DELIVRED:
          return "Commande livrée";
        case STATUS_ORDER.CANCEL:
          return "Commande annulée";
        default:
          return "Commande en attente";
      }
    } catch (e) {
      return "Nouvelle commande";
    }
  }

  String get listChangeStatusOrderName {
    try {
      var status = STATUS_ORDER.values.byName(this.status ?? "");
      switch (status) {
        case STATUS_ORDER.CREATED:
          return "Nouvelle commande";
        case STATUS_ORDER.ACCEPTED:
          return "Commande acceptée";
        case STATUS_ORDER.PREPARED:
          return "Préparation de la commande";
        case STATUS_ORDER.PICKUP:
          return "Commande récupérée";
        case STATUS_ORDER.ONGOING:
          return "Commande en cours";
        case STATUS_ORDER.DELIVRED:
          return "Commande livrée";
        case STATUS_ORDER.CANCEL:
          return "Commande annulée";
        default:
          return "Commande en attente";
      }
    } catch (e) {
      return "Nouvelle commande";
    }
  }

  MaterialColor get statusOrderColor {
    try {
      var status = STATUS_ORDER.values.byName(this.status ?? "");
      switch (status) {
        case STATUS_ORDER.CREATED:
          return primaryColor;
        case STATUS_ORDER.ACCEPTED:
          return Colors.blue;
        case STATUS_ORDER.PREPARED:
          return Colors.amber;
        case STATUS_ORDER.PICKUP:
          return Colors.orange;
        case STATUS_ORDER.ONGOING:
          return Colors.lightGreen;
        case STATUS_ORDER.DELIVRED:
          return Colors.green;
        case STATUS_ORDER.CANCEL:
          return Colors.red;
        default:
          return Colors.amber;
      }
    } catch (e) {
      return primaryColor;
    }
  }

  STATUS_ORDER? get statusOrderEnum {
    try {
      return STATUS_ORDER.values.byName(status ?? "");
    } catch (e) {
      return null;
    }
  }
}
