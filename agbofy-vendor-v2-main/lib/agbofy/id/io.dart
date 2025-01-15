// ignore: constant_identifier_names
const String _ENV_NOT_FOUND = "ENV_VARIABLE_NOT_FOUND";

String shopID(String id) {
  var found = const String.fromEnvironment("APP_SHOP", defaultValue: _ENV_NOT_FOUND);
  return found == _ENV_NOT_FOUND ? id : found;
}

String domainID(String id) {
  var found = const String.fromEnvironment("APP_DOMAIN", defaultValue: _ENV_NOT_FOUND);
  return found == _ENV_NOT_FOUND ? id : found;
}


String domainHost(String host) {
  var found = const String.fromEnvironment("APP_HOST", defaultValue: _ENV_NOT_FOUND);
  return found == _ENV_NOT_FOUND ? host : found;
}
