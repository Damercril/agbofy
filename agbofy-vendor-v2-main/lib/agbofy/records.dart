part of './agbofy.dart';


class Records<Collection extends ParseObject> {
  final String _collection;
  final QueryBuilder<Collection> Function(QueryBuilder<Collection> query)? _where;
  Records(this._collection, this._where);
  Future<Collection?> object({
    String? objectId,
    QueryBuilder<Collection> Function(QueryBuilder<Collection> query)? where
  }){
    return Agbofy.object<Collection>(_collection, where: (query) {
      return this._where?.call(where?.call(query) ?? query) ?? query;
    },objectId: objectId);
  }
  Future<List<Collection>> objects({QueryBuilder<Collection> Function(QueryBuilder<Collection> query)? where}){
    return Agbofy.objects<Collection>(_collection, where: (query) {
      return this._where?.call(where?.call(query) ?? query) ?? query;
    });

  }
  AgbofyStream<Collection?> watch({
    String? objectId,
    QueryBuilder<Collection> Function(QueryBuilder<Collection> query)? where
  }){
    return Agbofy.watch<Collection>(_collection, where: (query) {
      return this._where?.call(where?.call(query) ?? query) ?? query;
    },objectId: objectId);

  }
  AgbofyStream<List<Collection>> live({QueryBuilder<Collection> Function(QueryBuilder<Collection> query)? where}){
    return Agbofy.live<Collection>(_collection, where: (query) {
      return this._where?.call(where?.call(query) ?? query) ?? query;
    });
  }
}
