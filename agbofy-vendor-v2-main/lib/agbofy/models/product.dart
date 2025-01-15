part of '../agbofy.dart';

class Product extends ParseObject implements ParseCloneable {
  ImageProvider? get picture =>  image != null ? Image.network(image!).image : null; 
  String? get image =>  get("image") != null  && get("image") is String && RegExp("^https?://").hasMatch(get("image"))  ? get("image"): null; 
  set image (String? image) =>  set("image", image != null && RegExp("^https?://").hasMatch(image) ? image: null); 

  List<Variant> get variants => List<Variant>.from(
                (get("variants") ?? []).map((x) => Variant.fromMap(x)));
  Map<String, PrixVariant> get prixVariants => Map.from((get("prixVariants") ?? {})).map(
            (k, v) => MapEntry<String, PrixVariant>(k, PrixVariant.fromMap(v)));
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
  List<Category>? get categories => (get("collection") as List).map((e){
    Category cat = e is Category ? e : Category().fromJsonForManualObject((e as ParseObject).toJson());
    cat.fetch(); // load data
    return cat;
  }).toList();

  String get id => objectId ?? "";
  double get rating => 0;
  double get reviews => 0;
  bool get isFavorite => false;
  double get price => (prixVariants.values ?? {})
      .firstWhere((element) => element.prix > 0,
          orElse: () => PrixVariant(disponible: 0, prix: 0))
      .prix;
  double get quantity => (prixVariants?.values ?? {}).map((element) => element.disponible.toDouble()).reduce((value, element) => value + element);

  Product() : super("produts");

  List<String> optionsLabels(List<String> labels) {
    return labels
        .map((e) {
          var ids = e.split("~");
          Variant? variant = variants.where((Variant variant) {
            return variant.id == ids.first;
          }).firstOrNull;
          Option? option = variant?.options.where((Option option) {
            return option.id == ids.last;
          }).firstOrNull;
          if (option != null && variant != null) {
            return variant.id != 'default' ? option.value : variant.type;
          }
          return null;
        })
        .whereType<String>()
        .toSet()
        .toList();
  }

  Map<String, PrixVariant> allAvaiableOptions([Map<String, Option>? options]) {
    if (options == null || options.isEmpty) return prixVariants;
    var format = prixVariants.entries.map((element) {
      var nFound = options.entries
          .where((entry) =>
              element.value.label.contains("${entry.key}~${entry.value.id}"))
          .isNotEmpty;
      return (
        element,
        nFound
            ? element.value.label.map((e) => e.split("~").last).toList()
            : <String>[]
      );
    });
    return Map.fromEntries(
      format
          .where((element) =>
              options.length ==
              options.values
                  .where((option) => element.$2.contains(option.id))
                  .length)
          .map((e) => e.$1)
          .toList(),
    );
  }

  List<String> allPriceAvaiableOptions([Map<String, Option>? options]) {
    var avaiablePrice = allAvaiableOptions(options)
        .values
        .map((value) => value.price().toString())
        .toList(growable: false)
        .toSet()
        .toList(growable: false);
    avaiablePrice.sort();
    print("avaiablePrice $avaiablePrice");
    return avaiablePrice;
  }

  bool optionIsAvaiable(Option option, [Map<String, Option>? options]) {
    var avaiableOptions = allAvaiableOptions(options);
    if (options == null || options.isEmpty) return true;
    return avaiableOptions.values
        .where((element) =>
            element.label.map((e) => e.split("~").last).contains(option.id))
        .isNotEmpty;
  }

  (PrixVariant?, bool) getSelectedVariant([Map<String, Option>? options]) {
    if (options == null || options.isEmpty)
      // ignore: curly_braces_in_flow_control_structures
      return (prixVariants["default"], true);
    List<(int, String, PrixVariant, bool)> founds = prixVariants.entries
        .map((element) {
          var nFound = options.entries
              .where((entry) => element.value.label
                  .contains("${entry.key}~${entry.value.id}"))
              .length;
          return (
            nFound,
            element.key,
            element.value,
            element.value.label.length == nFound && options.length == nFound,
          );
        })
        .where((element) => element.$4)
        .toList();
    founds.sort((a, b) => b.$1.compareTo(a.$1));
    // print("PRIX ${prixVariants["default"]!.toMap()} ${prixVariants["default"]?.price()}");
    return (founds.firstOrNull?.$3, founds.firstOrNull?.$4 ?? false);
  }

  (Price, bool) getPrice([Map<String, Option>? options]) {
    var p = getSelectedVariant(options);
    return (p.$1?.price() ?? Price(0), p.$2);
  }
}

class PrixVariant {
  final List<String> label;
  final double prix;
  final double disponible;
  final PriceCurrency currency;
  final String sku;
  final String code;

  PrixVariant({
    List<String>? label,
    required this.prix,
    double? disponible,
    String? currency,
    String? sku,
    String? code,
  })  : label = label ?? [],
        sku = sku ?? "",
        code = code ?? "",
        currency = Price.currencyFromValue(currency),
        disponible = disponible ?? 0;

  PrixVariant copyWith({
    List<String>? label,
    double? prix,
    double? disponible,
    String? currency,
    String? sku,
    String? code,
  }) =>
      PrixVariant(
        label: label ?? this.label,
        prix: prix ?? this.prix,
        disponible: disponible ?? this.disponible,
        currency: currency ?? this.currency.name,
        sku: sku ?? this.sku,
        code: code ?? this.code,
      );

  factory PrixVariant.fromJson(String str) =>
      PrixVariant.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory PrixVariant.fromMap(Map<String, dynamic> json) => PrixVariant(
        label: List<String>.from((json["label"] ?? []).map((x) => x)),
        prix: double.tryParse("${json["prix"]}") ?? 0,
        disponible: double.tryParse("${json["prix"]}"),
        currency: json["currency"],
        sku: json["sku"],
        code: json["code"],
      );

  Map<String, dynamic> toMap() => {
        "label": List<String>.from(label.map((x) => "$x")),
        "prix": prix,
        "disponible": disponible,
        "currency": currency,
        "sku": sku,
        "code": code,
      };
  Price price() {
    return Price(prix);
  }
}

class Variant {
  final String id;
  final List<Option> options;
  final String? type;

  Variant({
    required this.id,
    required this.options,
    this.type,
  });

  Variant copyWith({
    String? id,
    List<Option>? options,
    String? type,
  }) =>
      Variant(
        id: id ?? this.id,
        options: options ?? this.options,
        type: type ?? this.type,
      );

  factory Variant.fromMap(Map<String, dynamic> json) => Variant(
        id: json["uuid"] ?? "",
        options:
            List<Option>.from(json["options"].map((x) => Option.fromMap(x))),
        type: json["type"],
      );

  Map<String, dynamic> toMap() => {
        "uuid": id,
        "options": List<dynamic>.from(options.map((x) => x.toMap())),
        "type": type,
      };
}

class Option {
  final String id;
  final String value;

  Option({
    required this.id,
    String? value,
  }) : value = value ?? "";

  Option copyWith({
    String? id,
    String? value,
  }) =>
      Option(
        id: id ?? this.id,
        value: value ?? this.value,
      );

  factory Option.fromMap(Map<String, dynamic> json) => Option(
        id: json["uuid"] ?? Random().nextDouble().toString(),
        value: json["value"],
      );

  Map<String, dynamic> toMap() => {
        "uuid": id,
        "value": value,
      };
}
