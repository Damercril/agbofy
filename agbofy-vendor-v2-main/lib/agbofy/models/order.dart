part of '../agbofy.dart';
// ignore_for_file: constant_identifier_names

class OrderStatusState extends ParseObject implements ParseCloneable  {
  OrderStatusState.clone(): this();
  /// Mimic a clone due to Flutter not using reflection
  @override clone(Map map) => OrderStatusState.clone()..fromJson(map.map((key, value) => MapEntry(key.toString(), value)));
    AgbofyStream<OrderStatusState>? _watch;
AgbofyStream<OrderStatusState> watch(){
    return _watch ??= Agbofy.watch<OrderStatusState>(parseClassName, objectId: objectId).transform<OrderStatusState>(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        if(data != null){
          sink.add(data);
        }
      },
    ));
  }
  ParseObject? get link => get<ParseObject>("link");
  set link(ParseObject? link) => set<ParseObject?>("link", link);
  ParseObject? get ref => get<ParseObject>("ref");
  set ref(ParseObject? ref) => set<ParseObject?>("ref", ref);

  ParseObject? get shop => get<ParseObject>("shop");
  set shop(ParseObject? shop) => set<ParseObject?>("shop", shop);

  OrderStatusStateType get status {
    return OrderStatusStateType.values.firstWhere(
        (status) => status.name == (get<String>("status") ?? "UNKNOW"));
  }

  set status(OrderStatusStateType status) => set<String>("status", status.name);

  String get comment => get<String>("comment") ?? "";
  set comment(String comment) => set<String>("comment", comment);

  OrderStatusState() : super("OrderStatusState");

  static Future<OrderStatusState> read(String uuid) async {
    var item = await OrderStatusState().getObject(uuid);
    if (item.success) {
      return item.result as OrderStatusState;
    } else {
      throw item.error!.message;
    }
  }
}

class Order extends ParseObject implements ParseCloneable  {
  Order.clone(): this();
  /// Mimic a clone due to Flutter not using reflection
  @override clone(Map map) => Order.clone()..fromJson(map.map((key, value) => MapEntry(key.toString(), value)));
    AgbofyStream<Order>? _watch;
AgbofyStream<Order> watch(){
    return _watch ??= Agbofy.watch<Order>(parseClassName, objectId: objectId).transform<Order>(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        if(data != null){
          sink.add(data);
        }
      },
    ));
  }
  late final Records<OrderStatusState> states;
  String? get otp => get<String>("otp");
  ParseUser? get owner => get<ParseUser>("owner");
  set owner(ParseUser? owner) => set<ParseUser?>("owner", owner);
  ParseObject? get driver => get<ParseObject>("driver");
  String get driverName => ((driver?.get("firstName") ?? "") +
          " " +
          (driver?.get("lastName") ?? ""))
      .toString()
      .trim();

  ParseGeoPoint? get position => get<ParseGeoPoint>("position");
  set position(ParseGeoPoint? position) =>
      set<ParseGeoPoint?>("position", position);
  ParseObject? get shop => get<ParseObject>("shop");
  set shop(ParseObject? shop) => set<ParseObject?>("shop", shop);

  Map<String, dynamic>? _address;
  set address(Map<String, dynamic> address) {
    _address ??= address;
    _address?.remove("className");
    _address?.remove("objectId");
    _address?.remove("owner");
    set<Map<String, dynamic>>("address", _address!);
  }

  Map<String, dynamic> get address {
    var add = get("address");
    _address ??= add is ParseObject
        ? add.toJson()
        : (add is Map
            ? add.map(
                (key, value) => MapEntry("$key", value),
              )
            : {});
    _address?.remove("className");
    _address?.remove("objectId");
    _address?.remove("owner");
    return _address!;
  }

  Address? get addressObject =>
      (_address ?? {}).isNotEmpty ? Address().fromJson(_address!) : null;

  OrderStatus get status {
    return OrderStatus.values.firstWhere(
        (status) => status.name == (get<String>("status") ?? "UNKNOW"));
  }

  set status(OrderStatus status) => set<String>("status", status.name);

  double? get deliveryFee => get<num>("deliveryFee")?.toDouble();
  set deliveryFee(double? deliveryFee) => set<double>("deliveryFee", deliveryFee?? 0 );

  String get coupon => get<String>("coupon") ?? "";
  set coupon(String coupon) => set<String>("coupon", coupon);

  String get paiment => get<String>("paiment") ?? "";
  set paiment(String paiment) => set<String>("paiment", paiment);

  Map<String, dynamic> get payload =>
      get<Map<String, dynamic>>("payload") ?? {};
  set payload(Map<String, dynamic> payload) =>
      set<Map<String, dynamic>>("payload", payload);

  Order(): super("Order") {
    states = Records<OrderStatusState>("OrderStatusState", (query) {
      query.whereEqualTo("ref", this);
      return query;
    });
  }
  @override
  Map<String, dynamic> toJson({
    bool full = false,
    bool forApiRQ = false,
    bool allowCustomObjectId = false,
  }) {
    var data = super.toJson(
        full: full,
        forApiRQ: forApiRQ,
        allowCustomObjectId: allowCustomObjectId);
    if (get("address") != null) {
      data["address"] = address;
    }
    if (get("status") != null) {
      data["status"] = status.name;
    }
    return data;
  }

  static Order? fromValue(value) {
    if(value is ParseObject)
      return Order().fromJsonForManualObject(value.toJson());
    return value is Order
        ? value
        : ((value is ParseObject || value is Map)
            ? Order()
                .fromJson((value).map((key, value) => MapEntry("$key", value)))
            : null);
  }

  Future<ParseResponse> register() async {
    bool created = false;
    if (status == OrderStatus.UNKNOW || objectId == null) {
      status = OrderStatus.CREATED;
      created = true;
    }
    if (([
      OrderStatus.ACCEPTED,
      OrderStatus.PREPARED,
      OrderStatus.PICKUP,
      OrderStatus.ONGOING
    ].contains(status))
        // && (otp == null || otp!.length < 4)
        ) {
      set("otp", (1000 + Random().nextInt(8999)).toString());
    }
    // if(objectId != null)
    // await fetch();
    if (address.isNotEmpty) {
      set("address", address);
    }
    var ret = await save();
    if (ret.success && created) {
      OrderStatusState()
        ..comment = "Création de la commande "
        ..ref = this
        ..shop = shop
        ..status = OrderStatusStateType.CREATED
        ..save();
    }
    return ret;
  }

  static Future<Order> read(String uuid) async {
    var item = await Order().getObject(uuid);
    if (item.success) {
      return item.result as Order;
    } else {
      throw item.error!.message;
    }
  }

  Future<bool> cancel(
    ParseUser user,[
      String? comment
    ]
  ) async {
    if (!([OrderStatus.DELIVRED]
        .contains(status))) {
      status = OrderStatus.CANCEL;
      set("cancelNote", "Annulée ${comment ?? "par ${user.username}"}");
      await register();
      OrderStatusState()
        ..comment = get<String>("cancelNote")!
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.CANCEL
        ..save();
      return true;
    }
    return false;
  }

  Future<bool> accepted(ParseUser user, double deliveryFee) async {
    if ([OrderStatus.UNKNOW, OrderStatus.CREATED].contains(status)) {
      status = OrderStatus.ACCEPTED;
      this.deliveryFee = deliveryFee;
      await register();
      OrderStatusState()
        ..comment = "Acceptée par ${user.username} (Livraison: ${Price(deliveryFee).toString()})"
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.ACCEPTED
        ..save();
      return true;
    }
    return false;
  }

  Future<bool> prepared(ParseUser user) async {
    if ([OrderStatus.UNKNOW, OrderStatus.ACCEPTED].contains(status)) {
      status = OrderStatus.PREPARED;
      await register();
      OrderStatusState()
        ..comment = "Préparée par ${user.username}"
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.PREPARED
        ..save();
      return true;
    }
    return false;
  }

  Future<bool> pickup(ParseUser user) async {
    if ([OrderStatus.UNKNOW, OrderStatus.PREPARED].contains(status)) {
      if (driver == null) return false;
      status = OrderStatus.PICKUP;
      await register();
      OrderStatusState()
        ..comment = "$driverName a récupérée la commande "
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.PICKUP
        ..save();
      return true;
    }
    return false;
  }

  Future<bool> ongoing(ParseUser user) async {
    if ([OrderStatus.UNKNOW, OrderStatus.PICKUP].contains(status)) {
      if (driver == null) return false;
      status = OrderStatus.ONGOING;
      await register();
      OrderStatusState()
        ..comment = "$driverName En livraison"
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.ONGOING
        ..save();
      return true;
    }
    return false;
  }

  Future<bool> delivred(ParseUser user, String otp) async {
    if ([OrderStatus.UNKNOW, OrderStatus.ONGOING].contains(status)) {
      if (driver == null && this.otp == null || otp != this.otp) return false;
      status = OrderStatus.DELIVRED;
      await register();
      OrderStatusState()
        ..comment =
            "Délivrée par $driverName ${addressObject?.telephone == null ? (" à ${addressObject?.telephone}") : ""}"
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.DELIVRED
        ..save();
      return true;
    }
    return false;
  }

  Future<bool> assignDriver(ParseUser user, ParseObject driver) async {
    if ([OrderStatus.UNKNOW, OrderStatus.PREPARED].contains(status) && (this.driver?.objectId == null || driver.objectId != this.driver!.objectId) ) {
      set("driver", driver);
      await register();
      Localized;
      OrderStatusState()
        ..comment = "Assignée par ${user.username} à $driverName"
        ..ref = this
        ..link = user
        ..shop = shop
        ..status = OrderStatusStateType.ASSIGN_DRIVER
        ..save();
      return true;
    }
    return false;
  }
}

enum OrderStatus {
  CREATED,
  ACCEPTED,
  PREPARED,
  PICKUP,
  ONGOING,
  DELIVRED,
  CANCEL,
  UNKNOW,
}

enum OrderStatusStateType {
  CREATED,
  ACCEPTED,
  PREPARED,
  ASSIGN_DRIVER,
  PICKUP,
  ONGOING,
  DELIVRED,
  CANCEL,
  RECEIPT,
  OTP_FAIL,
  CASH_PAID,
  MOBILE_PAID,
  ONLINE_PAID,
  UNKNOW
}
