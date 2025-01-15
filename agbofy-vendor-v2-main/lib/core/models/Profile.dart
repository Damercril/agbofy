import 'dart:convert';

import 'package:agbofy_merchant_app/core/models/User.dart';
import 'package:hive/hive.dart';

part 'Profile.g.dart';

@HiveType(typeId: 4)
class Profile {
  @HiveField(1)
  final List<dynamic>? shops;
  @HiveField(2)
  final User? user;

  Profile({
    this.shops,
    this.user,
  });

  factory Profile.fromJson(String str) => Profile.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Profile.fromMap(Map<String, dynamic> json) => Profile(
        shops: json["shops"] == null
            ? []
            : List<dynamic>.from(json["shops"]!.map((x) => x)),
        user: json["user"] == null ? null : User.fromMap(json["user"]),
      );

  Map<String, dynamic> toMap() => {
        "shops": shops == null ? [] : List<dynamic>.from(shops!.map((x) => x)),
        "user": user?.toMap(),
      };
}
