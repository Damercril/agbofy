import 'dart:convert';

import 'package:hive/hive.dart';

part 'Description.g.dart';

@HiveType(typeId: 2)
class Description {
  @HiveField(1)
  final String? lang;

  Description({
    this.lang,
  });

  Description copyWith({
    String? lang,
  }) =>
      Description(
        lang: lang ?? this.lang,
      );

  factory Description.fromJson(String str) =>
      Description.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Description.fromMap(Map<String, dynamic> json) => Description(
        lang: json["fr"] == null || json["fr"] == "" ? null : json["fr"],
      );

  Map<String, dynamic> toMap() => {
        "lang": lang,
      };
}
