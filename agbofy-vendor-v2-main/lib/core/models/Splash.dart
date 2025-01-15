import 'dart:convert';

import 'package:hive/hive.dart';

import 'Description.dart';

part 'Splash.g.dart';

@HiveType(typeId: 6)
class Splash {
  @HiveField(1)
  final dynamic image;
  @HiveField(2)
  final String? text;
  @HiveField(3)
  final String? surface;
  @HiveField(4)
  final Description? copyRight;

  Splash({
    this.image,
    this.text,
    this.surface,
    this.copyRight,
  });

  Splash copyWith({
    dynamic image,
    String? text,
    String? surface,
    Description? copyRight,
  }) =>
      Splash(
        image: image ?? this.image,
        text: text ?? this.text,
        surface: surface ?? this.surface,
        copyRight: copyRight ?? this.copyRight,
      );

  factory Splash.fromJson(String str) => Splash.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Splash.fromMap(Map<String, dynamic> json) => Splash(
        image: json["image"],
        text: json["text"],
        surface: json["surface"],
        copyRight: json["copyRight"] == null
            ? null
            : Description.fromMap(json["copyRight"]),
      );

  Map<String, dynamic> toMap() => {
        "image": image,
        "text": text,
        "surface": surface,
        "copyRight": copyRight?.toMap(),
      };
}
