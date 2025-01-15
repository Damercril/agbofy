import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

import 'dataRepresentation.dart';

part 'User.g.dart';

@HiveType(typeId: 9)
class User {
  @HiveField(1)
  final DateTime? createdAt;
  @HiveField(2)
  final bool? deleted;
  @HiveField(3)
  final String? id;
  @HiveField(4)
  final bool? isActive;
  @HiveField(5)
  final String? firstName;
  @HiveField(6)
  final DataRepresentation? dataRepresentation;
  @HiveField(7)
  final String? email;
  @HiveField(8)
  final bool? emailVerified;
  @HiveField(9)
  final String? phone;
  @HiveField(10)
  final String? verificationState;

  User({
    this.createdAt,
    this.deleted,
    this.id,
    this.isActive,
    this.firstName,
    this.dataRepresentation,
    this.email,
    this.emailVerified,
    this.phone,
    this.verificationState,
  });

  factory User.fromJson(String str) => User.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory User.fromMap(Map<String, dynamic> json) => User(
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        deleted: json["deleted"],
        id: json["id"],
        isActive: json["isActive"],
        firstName: json["firstName"],
        dataRepresentation: json["dataRepresentation"] == null
            ? null
            : DataRepresentation.fromMap(json["dataRepresentation"]),
        email: json["email"],
        emailVerified: json["emailVerified"],
        phone: json["phone"],
        verificationState: json["verificationState"],
      );

  Map<String, dynamic> toMap() => {
        "createdAt": createdAt?.toIso8601String(),
        "deleted": deleted,
        "id": id,
        "isActive": isActive,
        "firstName": firstName,
        "dataRepresentation": dataRepresentation?.toMap(),
        "email": email,
        "emailVerified": emailVerified,
        "phone": phone,
        "verificationState": verificationState,
      };

  get fullName => "$firstName ";

  get initialName => "${firstName!.substring(0, 2)}".toUpperCase();

  get gender => "";

  get verificationStateLabel =>
      verificationState == "APPROVED" ? "Approuvé" : "En attente";

  get createdAtFormatted =>
      DateFormat('EE LLL dd MM yy', 'fr').format(createdAt ?? DateTime.now());
}
