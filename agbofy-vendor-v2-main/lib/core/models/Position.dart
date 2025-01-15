

import 'dart:convert';

import 'package:hive/hive.dart';

part 'Position.g.dart';

@HiveType(typeId: 3)
class Position {
  @HiveField(1)
  final dynamic time;
  @HiveField(2)
  final dynamic alt;
  @HiveField(3)
  final dynamic lat;
  @HiveField(4)
  final dynamic lng;

  Position({
    this.time,
    this.alt,
    this.lat,
    this.lng,
  });

  Position copyWith({
    dynamic time,
    dynamic alt,
    dynamic lat,
    dynamic lng,
  }) =>
      Position(
        time: time ?? this.time,
        alt: alt ?? this.alt,
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
      );

  factory Position.fromJson(String str) => Position.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Position.fromMap(Map<String, dynamic> json) => Position(
    time: json["time"],
    alt: json["alt"],
    lat: json["lat"],
    lng: json["lng"],
  );

  Map<String, dynamic> toMap() => {
    "time": time,
    "alt": alt,
    "lat": lat,
    "lng": lng,
  };
}