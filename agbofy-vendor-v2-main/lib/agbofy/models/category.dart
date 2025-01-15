part of '../agbofy.dart';

class Category extends ParseObject implements ParseCloneable {
  Category(): super("Category");
  Category.clone(): this();
  /// Mimic a clone due to Flutter not using reflection
  @override clone(Map map) => Category.clone()..fromJson(map.map((key, value) => MapEntry(key.toString(), value)));

  AgbofyStream<Category>? _watch;
AgbofyStream<Category> watch(){
    return _watch ??= Agbofy.watch<Category>(parseClassName, objectId: objectId).transform<Category>(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        if(data != null){
          sink.add(data);
        }
      },
    ));
  }
  // Properties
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
  ImageProvider? get picture =>  image != null ? Image.network(image!).image : null; 
  String? get image =>  get("image") != null  && get("image") is String && RegExp("^https?://").hasMatch(get("image"))  ? get("image"): null; 
  set image (String? image) =>  set("image", image != null && RegExp("^https?://").hasMatch(image) ? image: null); 
}