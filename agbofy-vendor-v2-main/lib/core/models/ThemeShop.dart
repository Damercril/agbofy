import 'dart:convert';

import 'package:agbofy_merchant_app/core/models/ThemeError.dart';
import 'package:hive/hive.dart';

part 'ThemeShop.g.dart';
@HiveType(typeId: 8)
class ThemeShop {
  @HiveField(1)
  final ThemeError? primary;
  @HiveField(2)
  final ThemeError? secondary;
  @HiveField(3)
  final ThemeError? ternary;
  @HiveField(4)
  final ThemeError? error;

  ThemeShop({
    this.primary,
    this.secondary,
    this.ternary,
    this.error,
  });

  ThemeShop copyWith({
    ThemeError? primary,
    ThemeError? secondary,
    ThemeError? ternary,
    ThemeError? error,
  }) =>
      ThemeShop(
        primary: primary ?? this.primary,
        secondary: secondary ?? this.secondary,
        ternary: ternary ?? this.ternary,
        error: error ?? this.error,
      );

  factory ThemeShop.fromJson(String str) => ThemeShop.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ThemeShop.fromMap(Map<String, dynamic> json) => ThemeShop(
    primary:
    json["primary"] == null ? null : ThemeError.fromMap(json["primary"]),
    secondary:
    json["secondary"] == null ? null : ThemeError.fromMap(json["secondary"]),
    ternary:
    json["ternary"] == null ? null : ThemeError.fromMap(json["ternary"]),
    error: json["error"] == null ? null : ThemeError.fromMap(json["error"]),
  );

  Map<String, dynamic> toMap() => {
    "primary": primary?.toMap(),
    "secondary": secondary?.toMap(),
    "ternary": ternary?.toMap(),
    "error": error?.toMap(),
  };
}