import 'dart:convert';

import 'package:hive/hive.dart';

part 'ThemeError.g.dart';

@HiveType(typeId: 7)
class ThemeError {
  @HiveField(1)
  final String? text;
  @HiveField(2)
  final String? surface;

  ThemeError({
    this.text,
    this.surface,
  });

  ThemeError copyWith({
    String? text,
    String? surface,
  }) =>
      ThemeError(
        text: text ?? this.text,
        surface: surface ?? this.surface,
      );

  factory ThemeError.fromJson(String str) => ThemeError.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ThemeError.fromMap(Map<String, dynamic> json) => ThemeError(
        text: json["text"],
        surface: json["surface"],
      );

  Map<String, dynamic> toMap() => {
        "text": text,
        "surface": surface,
      };
}
