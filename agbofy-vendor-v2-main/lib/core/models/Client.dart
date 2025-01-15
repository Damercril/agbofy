import 'dart:convert';

class Client {
  final DateTime? createdAt;
  final bool? deleted;
  final dynamic deletedAt;
  final String? id;
  final bool? isActive;
  final DateTime? lastUpdated;
  final dynamic firstName;
  final dynamic lastName;
  final dynamic avatar;
  final dynamic gender;
  final dynamic email;
  final dynamic password;
  final String? phone;
  final bool? anonymous;
  final List<String>? addressIds;
  final dynamic shopsIds;
  final dynamic addresses;
  final dynamic shops;

  Client({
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
    this.anonymous,
    this.addressIds,
    this.shopsIds,
    this.addresses,
    this.shops,
  });

  factory Client.fromJson(String str) => Client.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Client.fromMap(Map<String, dynamic> json) => Client(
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
        firstName: json["firstName"],
        lastName: json["lastName"],
        avatar: json["avatar"],
        gender: json["gender"],
        email: json["email"],
        password: json["password"],
        phone: json["phone"],
        anonymous: json["anonymous"],
        addressIds: json["addressIds"] == null
            ? []
            : List<String>.from(json["addressIds"]!.map((x) => x)),
        shopsIds: json["shopsIds"],
        addresses: json["addresses"],
        shops: json["shops"],
      );

  Map<String, dynamic> toMap() => {
        "createdAt": createdAt?.toIso8601String(),
        "deleted": deleted,
        "deletedAt": deletedAt,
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
        "anonymous": anonymous,
        "addressIds": addressIds == null
            ? []
            : List<dynamic>.from(addressIds!.map((x) => x)),
        "shopsIds": shopsIds,
        "addresses": addresses,
        "shops": shops,
      };

  String get fullName => "${firstName ?? ''} ${lastName ?? ''}";

}
