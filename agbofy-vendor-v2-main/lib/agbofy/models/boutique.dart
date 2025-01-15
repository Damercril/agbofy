part of '../agbofy.dart';

class Boutique extends ParseObject implements ParseCloneable {
  late final Records<Category> categories;
  late final Records<DeliveryMan> deliveryMan;
  late final Records<Favorites> favoris;
  late final Records produits;
  late final Records<Order> orders;
  late final Records<OrderStatusState> orderStates;
  Boutique(): super("Boutique") {
    categories = Records("Category", (query) {
      query.whereEqualTo("owner", this);
      return query;
    });
    deliveryMan = Records("DeliveryMan", (query) {
      query.whereEqualTo("owner", this);
      return query;
    });
    favoris = Records("Favorites", (query) {
      query.whereEqualTo("shop", this);
      return query;
    });
    orders = Records("Order", (query) {
      query.whereEqualTo("shop", this);
      return query;
    });
    orderStates = Records("OrderStatusState", (query) {
      query.whereEqualTo("ref", this);
      return query;
    });
    produits = Records("produts", (query) {
      query.whereEqualTo("owner", this);
      return query;
    });
  }
  Boutique.clone(): this();
  /// Mimic a clone due to Flutter not using reflection
  @override clone(Map map) => Boutique.clone()..fromJson(map.map((key, value) => MapEntry(key.toString(), value)));
  AgbofyStream<Boutique>? _watch;
AgbofyStream<Boutique> watch(){
    return _watch ??= _watch ??= Agbofy.watch<Boutique>(parseClassName, objectId: objectId).transform<Boutique>(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        if(data != null){
          sink.add(data);
        }
      },
    ));
  }
  // Methode
  void select(){
    Agbofy.currentBoutique = this;
    print("SYSTEM UI ${
      (get<Map>("colors")?[brightness.name.toLowerCase()]?["primary"] as String?)?.isCssColor()
    }");
    if(
      get<Map>("colors") != null && 
      get<Map>("colors")!.containsKey(brightness.name.toLowerCase()) && 
      get<Map>("colors")![brightness.name.toLowerCase()] is Map &&
      (get<Map>("colors")![brightness.name.toLowerCase()] as Map).containsKey("primary") &&
      get<Map>("colors")![brightness.name.toLowerCase()]["primary"] is String &&
      (get<Map>("colors")![brightness.name.toLowerCase()]["primary"] as String).isCssColor()
    ) {
      SystemChrome.setSystemUIOverlayStyle((get<Map>("colors")![brightness.name.toLowerCase()]["primary"] as String).fromCssColor()!.overlayStyle);
    }else {
      SystemChrome.setSystemUIOverlayStyle(Agbofy.primaryColor.overlayStyle);
    }
  }

  @override
  T? get<T>(String key, {T? defaultValue}){
    var e = super.get(key);
    return (e == null  || e is! T  ? null : e) ?? defaultValue;
  }
  // Properties
  Brightness get brightness => PlatformDispatcher.instance.platformBrightness;
  MaterialColor? get primaryColor => (get<Map>("colors")?[brightness.name.toLowerCase()]?["primary"] as String?)?.fromCssColor()?.materialColor;
  String get description => Localized.fromValue(get("description")).toString();
  set description (String value){
    var v = Localized.fromValue<String>(get("description"));
    v.set(value);
    set("description",v.translations);
  }
  String get name => Localized.fromValue(get("name")).toString();
  set name (String value){
    var v = Localized.fromValue<String>(get("name"));
    v.set(value);
    set("name", v.translations);
  }
  Image? get picture => 
      get("splash") != null &&
      get("splash") is Map && 
      (get("splash") as Map).containsKey("image") && 
      (get("splash") as Map)["image"] != null && 
      (get("splash") as Map)["image"] is String && 
      ((get("splash") as Map)["image"] as String).isEmptyOrWhitespace == false
     ? 
      Image.network((get("splash") as Map)["image"] as String, width: 96, height: 96,) : 
      null ;
}
