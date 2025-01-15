part of '../agbofy.dart';


class Localized<V> {
  static const String  _defaultCountry = "GA";
  static const String  _defaultLanguageCode = "fr";
  static String get currentCountry => currentLocale.countryCode ?? _defaultCountry;
  static Locale get currentLocale => currentLocaleNotifier.value;
  static set currentLocale(Locale locale) => currentLocaleNotifier.value = locale;
  static ValueNotifier<Locale> currentLocaleNotifier = ValueNotifier(const Locale(_defaultLanguageCode, _defaultCountry));
  static void setCurrentLocale(Locale locale) => currentLocale = Locale(locale.languageCode, locale.countryCode ?? currentCountry);



  final Locale _locale;
  final V? _defaultValue;
  final Map<String,V?> _value;
  Localized({Locale? locale, Map<String,V?>? value, V? defaultValue}) :
    _defaultValue = defaultValue,
    _locale = locale ?? currentLocale,
    _value = { (locale?.languageCode ?? currentLocale.languageCode) : defaultValue, ...(value ?? const {})};

  @override
  String toString(){
    return  "${_value[_locale.languageCode] ?? _value[currentLocale.languageCode] ?? _defaultValue ?? ""}";
  }
  void set(V value, [String? languageCode]){
    this[languageCode ?? _locale.languageCode] = value;
  }
  V? get([String? languageCode]){
    return _value[_locale.languageCode] ?? _value[currentLocale.languageCode] ?? _defaultValue;
  }
  V? toValue(){
    return _value[_locale.languageCode] ?? _value[currentLocale.languageCode] ?? _defaultValue;
  }
  static Localized<V> fromValue<V>(dynamic value, {Locale? locale, V? defaultValue}){
    var fieldValue = (value is String ? {Localized.currentLocale.languageCode : value} : (value is Map ? value : {}));
    fieldValue.removeWhere((key, value) => value is! V);;
    return Localized<V>(value:fieldValue.map<String, V>((key, value) => MapEntry("$key", value ?? defaultValue)));
  }

  Map<String, V?> get translations => _value;

  V?  operator[](String languageCode){
    return _value[languageCode];
  }
  void operator[]=(String languageCode, V value){
    _value[languageCode]  = value;
  }
  
}
