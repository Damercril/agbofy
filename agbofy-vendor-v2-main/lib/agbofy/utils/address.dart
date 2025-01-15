part of '../agbofy.dart';

class Address extends ParseObject implements ParseCloneable {
  ParseUser? get owner => get<ParseUser>("owner");
  set owner (ParseUser? owner) => set<ParseUser?>("owner", owner);

  String get name => get<String>("name") ?? "";
  set name(String name) => set<String>("name", name);
  List<String> get telephones => (get<List>("telephone") ?? []).map((e) => "$e").toList();
  String? get telephone => telephones.firstOrNull;
  List<String> get autresTelephone =>
      telephones.length > 1 ? telephones.sublist(1) : [];
  bool addTelephone(String tel) {
    if (tel.isPhoneNumber) {
      set("telephone", [...telephones, tel]);
      return true;
    }
    return false;
  }

  bool removeTelephone(String tel) {
    if (tel.isPhoneNumber) {
      if (telephones.contains(tel)) {
        telephones.remove(tel);
        set("telephone", telephones);
        return true;
      }
    }
    return false;
  }

  bool hasTelephone(String tel) {
    if (tel.isPhoneNumber) {
      return telephones.contains(tel);
    }
    return false;
  }

  String get note => get<String>("note") ?? "";
  set note(String note) => set<String>("note", note);

  String get address => get<String>("address") ?? "";
  set address(String address) => set<String>("address", address);

  Position? _position;
  Position? get position {
    if (_position != null) return _position;
    var pos = get("position");
    if (pos is Map) {
      _position =
          Position.fromMap(pos.map((key, value) => MapEntry("$key", value)));
    }
    return _position;
  }

  set position(Position? position) {
    var pos = set("position", position?.toMap());
    _position = position;
  }

  Address() : super("Address");
  Address.clone() : this();

  static Address? fromValue(value){
    if(value is Address)
      return Address().fromJsonForManualObject(value.toJson());

    return value is Address
                          ? value
                          : (value is Map? Address().fromJson((value).map((key, value) => MapEntry("$key", value))) : null);
  }

  /// Mimic a clone due to Flutter not using reflection
  @override
  clone(Map map) => Address.clone()
    ..fromJson(map.map((key, value) => MapEntry("$key", value)));

  static Future<Address> read(String uuid) async {
    var address = await Address().getObject(uuid);
    if (address.success) {
      return address.result as Address;
    } else {
      throw address.error!.message;
    }
  }

}

class Position {
  final DateTime? time;
  final double? lat;
  final double? lng;
  final double? alt;

  Position({
    this.time,
    this.lat,
    this.lng,
    this.alt,
  });

  Position copyWith({
    DateTime? time,
    double? lat,
    double? lng,
    double? alt,
  }) =>
      Position(
        time: time ?? this.time,
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
        alt: alt ?? this.alt,
      );

  factory Position.fromJson(String str) => Position.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Position.fromMap(Map<String, dynamic> json) => Position(
        time: json["time"] == null ? null : DateTime.parse(json["time"]),
        lat: json["lat"]?.toDouble(),
        lng: json["lng"]?.toDouble(),
        alt: json["alt"]?.toDouble(),
      );

  Map<String, dynamic> toMap() => {
        "time": (time ?? DateTime.now()).toIso8601String(),
        "lat": lat,
        "lng": lng,
        "alt": alt,
      };
}
