import "./io.dart" as def;
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' show document;

String shopID(String id) {
  return document.querySelector("meta[name=shop]")?.attributes["content"] ?? def.shopID(id);
}

String domainID(String id) {
  return document.querySelector("meta[name=domain]")?.attributes["content"] ?? def.domainID(id);
}


String domainHost(String host) {
  return document.querySelector("meta[name=domain]")?.attributes["host"] ?? def.domainHost(host);
}