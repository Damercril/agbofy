part of '../agbofy.dart';

class Favorites extends ParseObject implements ParseCloneable {
  Favorites(): super("Favorites");
  Favorites.clone(): this();
  /// Mimic a clone due to Flutter not using reflection
  @override clone(Map map) => Favorites.clone()..fromJson(map.map((key, value) => MapEntry(key.toString(), value)));
    AgbofyStream<Favorites>? _watch;
AgbofyStream<Favorites> watch(){
    return _watch ??= Agbofy.watch<Favorites>(parseClassName, objectId: objectId).transform<Favorites>(StreamTransformer.fromHandlers(
      handleData: (data, sink) {
        if(data != null){
          sink.add(data);
        }
      },
    ));
  }
  
}