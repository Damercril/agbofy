part of '../agbofy.dart';

class DeliveryMan extends ParseObject implements ParseCloneable {
  late final Records<Order> orders;
  DeliveryMan() : super("DeliveryMan") {
    orders = Records<Order>("Order", (query) {
      query.whereEqualTo("driver", this);
      return query;
    });
  }
  DeliveryMan.clone() : this();

  /// Mimic a clone due to Flutter not using reflection
  @override
  clone(Map map) => DeliveryMan.clone()
    ..fromJson(map.map((key, value) => MapEntry(key.toString(), value)));
  AgbofyStream<DeliveryMan> watch() {
    return Agbofy.watch<DeliveryMan>(parseClassName, objectId: objectId)
        .transform<DeliveryMan>(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        if (data != null) {
          sink.add(data);
        }
      },
    ));
  }
  String get name => "$firstName ${get("lastName")}".trim();
  String get firstName => "${get("firstName")??""}".trim();
  String get lastName => "${get("lastName")??""}".trim();
  String get telephone => "${get("telephone")??""}".trim();
  String get email => "${get("email")??""}".trim();
  ImageProvider? get picture =>
      image != null ? Image.network(image!).image : null;
  String? get image => get("image") != null &&
          get("image") is String &&
          RegExp("^https?://").hasMatch(get("image"))
      ? get("image")
      : null;
  set image(String? image) => set("image",
      image != null && RegExp("^https?://").hasMatch(image) ? image : null);
}
