part of '../agbofy.dart';
Map<String, ParseObject Function()> _registredClass ={};
Map<Type, ParseObject Function()> __registredTypes ={};
class _Base{
  static registerClass<Collection extends ParseObject>(String className, Collection Function() builder){
    _registredClass[className] = builder;
    __registredTypes[Collection] = builder;
  }
  static Collection getClass<Collection extends ParseObject>(String collection) {
    return (__registredTypes[Collection] ?? _registredClass[collection] ?? ()=>ParseObject(collection))() as Collection;
  }
}