// ignore_for_file: constant_identifier_names

part of '../agbofy.dart';

class Price {
  static NumberFormat getFormat(PriceCurrency currency,{
    String? locale,
    int? decimalDigits,
    String? pattern,
    bool turnOffGrouping = _turnOffGrouping,
  }) {
    var format = NumberFormat.currency(
      name: currency.name,
      locale: locale ?? Localized._defaultLanguageCode,
      symbol: currency.symbol,
      decimalDigits: decimalDigits ?? _defaultDecimalDigits,
      customPattern: pattern ?? (currency.right ? "#,###.# \u00a4":  "\u00a4 #,###.#"),
    );
    if(turnOffGrouping){
      format.turnOffGrouping();
    }
    return format;
  }
  NumberFormat get format => getFormat(
    currency,
    locale: locale,
    decimalDigits: decimalDigits,
    pattern: pattern,
    turnOffGrouping: turnOffGrouping,
  );

  static const int _defaultDecimalDigits = 0;
  static const bool _turnOffGrouping = false;
  static const PriceCurrency _defaultCurrency = PriceCurrency.XOF;


  /// Defaults `locale` is null.
  ///
  /// Put 'en' or 'es' for locale
  final String? _locale;
  String get locale => _locale ?? Localized._defaultLanguageCode;


  /// Defaults `symbol` is null.
  ///
  /// Put '\$' for symbol
  String get symbol => currency.symbol;

  /// Defaults `decimalDigits` is null.
  final int decimalDigits;

  /// Defaults `pattern` is null.
  ///
  /// Can be used to specify a particular format.
  /// This is useful if you have your own locale data which includes unsupported formats
  /// (e.g. accounting format for currencies.)
  final String? pattern;

  /// Defaults `turnOffGrouping` is false.
  ///
  /// Explicitly turn off any grouping (e.g. by thousands) in this format.
  /// This is used in compact number formatting, where we omit the normal grouping.
  /// Best to know what you're doing if you call it.
  final bool turnOffGrouping;

  Price(double price, {
    double? discount,
    PriceCurrency? currency,
    int? decimalDigits,
    this.pattern,
    this.turnOffGrouping = _turnOffGrouping,
    String? locale
  })
      : currency = currency ?? _defaultCurrency,
        _price = max(0, price),
        _locale = locale,
        _discount = discount != null ? max(0, discount) : null,
        decimalDigits = decimalDigits ?? 0;

  factory Price.fromMap(Map<String, dynamic> price) =>
      Price(double.tryParse("${price["price"] ?? 0}") ?? 0,
          discount: double.tryParse("${price["discount"]}"),
          currency: PriceCurrency.values.firstWhere(
            (element) => element.name == "${price["currency"]}".toUpperCase(),
            orElse: () => _defaultCurrency,
          ));

  static PriceCurrency get currentCurrency => PriceCurrency.values.firstWhere(
        (element) =>
            element.name ==
            _currentCurrencyNotifier.value.currencyName?.toUpperCase(),
        orElse: () => _defaultCurrency,
      );
  static set currentCurrency(PriceCurrency currency) {
    _currentCurrencyNotifier.value = getFormat(currency);
    currentCurrencyNotifier.value = currency;
  }

  static final ValueNotifier<NumberFormat> _currentCurrencyNotifier =
      ValueNotifier(
          getFormat(_defaultCurrency));
  static ValueNotifier<PriceCurrency> currentCurrencyNotifier =
      ValueNotifier(_defaultCurrency);
  static void setCurrency(PriceCurrency currency) => currentCurrency = currency;

  /// Prix
  double _price;

  /// Prix reduit
  double? _discount;

  /// Code de la monaie)
  PriceCurrency currency;

  double get price => _price;
  set price(double price) => _price = max(0, price);
  double? get discount => _discount;
  set discount(double? discount) =>
      _discount = discount != null ? max(0, discount) : null;
  // cout de l'article
  double get value => toValue();

  @override
  String toString() {
    return format.format(toValue());
  }

  double toValue() {
    return (discount ?? 0) > 0 ? discount! : price;
  }

  Map<String, dynamic> toMap() {
    return {
      "price": price,
      "discount": discount, // pas de de discount
      "currency": currency.name.toUpperCase() // Cfa afrique de l'ouest
    };
  }
  
  factory Price.fromValue(dynamic price) =>
    price is Map ? 
      Price.fromMap(price.map((key, value) => MapEntry("$key", value))) : (
        price is String ? 
          Price((num.tryParse(price) ?? 0).toDouble()) : (
            price is num ? Price(price.toDouble()
          ) : Price(0)
        )
      );
  static PriceCurrency currencyFromValue(dynamic value) =>
      PriceCurrency.values.firstWhere((currency) =>
          value is num && currency.index == value ||
          currency.name.toLowerCase() ==
              ((value is String ? value : null) ?? Price.currentCurrency.name).toLowerCase());
}

enum PriceCurrency implements Comparable<PriceCurrency> {
  AED("UAE Dirham","د.إ",784,2),
  AFN("Afghani","؋",971,2),
  ALL("Lek","L",8,2),
  AMD("Armenian Dram","֏",51,2),
  ANG("Netherlands Antillean Guilder","ƒ",532,2,false),
  AOA("Kwanza","Kz",973,2),
  ARS("Argentine Peso","\$",32,2,false),
  AUD("Australian Dollar","\$",36,2,false),
  AWG("Aruban Florin","ƒ",533,2,false),
  AZN("Azerbaijan Manat","₼",944,2,false),
  BAM("Convertible Mark","KM",977,2),
  BBD("Barbados Dollar","\$",52,2,false),
  BDT("Taka","৳",50,2,false),
  BGN("Bulgarian Lev","лв.",975,2),
  BHD("Bahraini Dinar",".د.ب",48,3),
  BIF("Burundi Franc","Fr",108,0),
  BMD("Bermudian Dollar","\$",60,2,false),
  BND("Brunei Dollar","\$",96,2,false),
  BOB("Boliviano","Bs.",68,2),
  BRL("Brazilian Real","R\$",986,2),
  BSD("Bahamian Dollar","\$",44,2,false),
  BTN("Ngultrum","Nu.",64,2),
  BWP("Pula","P",72,2),
  BYN("Belarusian Ruble","Br",933,2),
  BZD("Belize Dollar","\$",84,2,false),
  CAD("Canadian Dollar","\$",124,2,false),
  CDF("Congolese Franc","Fr",976,2),
  CHF("Swiss Franc","Fr.",756,2),
  CLP("Chilean Peso","\$",152,0,false),
  CNY("Yuan Renminbi","¥",156,2,false),
  COP("Colombian Peso","\$",170,2,false),
  CRC("Costa Rican Colon","₡",188,2,false),
  CUP("Cuban Peso","\$",192,2,false),
  CVE("Cabo Verde Escudo","\$",132,2,false),
  CZK("Czech Koruna","Kč",203,2),
  DJF("Djibouti Franc","Fr",262,0),
  DKK("Danish Krone","kr",208,2),
  DOP("Dominican Peso","RD\$",214,2, false),
  DZD("Algerian Dinar","د.ج",12,2),
  EGP("Egyptian Pound","£",818,2),
  ERN("Nakfa","Nfk",232,2),
  ETB("Ethiopian Birr","Br",230,2),
  EUR("Euro","€",978,2,false),
  FJD("Fiji Dollar","\$",242,2,false),
  FKP("Falkland Islands Pound","£",238,2,false),
  GBP("Pound Sterling","£",826,2,false),
  GEL("Lari","₾",981,2,false),
  GHS("Ghana Cedi","₵",936,2,false),
  GIP("Gibraltar Pound","£",292,2,false),
  GMD("Dalasi","D",270,2),
  GNF("Guinean Franc","Fr",324,0),
  GTQ("Quetzal","Q",320,2),
  GYD("Guyana Dollar","\$",328,2,false),
  HKD("Hong Kong Dollar","\$",344,2,false),
  HNL("Lempira","L",340,2),
  HRK("Kuna","kn",191,2),
  HTG("Gourde","G",332,2),
  HUF("Forint","Ft",348,2),
  IDR("Rupiah","Rp",360,2),
  ILS("New Israeli Sheqel","₪",376,2,false),
  INR("Indian Rupee","₹",356,2,false),
  IQD("Iraqi Dinar","ع.د",368,3),
  IRR("Iranian Rial","﷼",364,2),
  ISK("Iceland Krona","kr",352,0),
  JMD("Jamaican Dollar","\$",388,2,false),
  JOD("Jordanian Dinar","د.ا",400,3),
  JPY("Yen","¥",392,0,false),
  KES("Kenyan Shilling","Sh",404,2),
  KGS("Som","с",417,2),
  KHR("Riel","៛",116,2),
  KMF("Comorian Franc","Fr",174,0),
  KPW("North Korean Won","₩",408,2,false),
  KRW("Won","₩",410,0,false),
  KWD("Kuwaiti Dinar","د.ك",414,3),
  KYD("Cayman Islands Dollar","\$",136,2,false),
  KZT("Tenge","₸",398,2,false),
  LAK("Lao Kip","₭",418,2,false),
  LBP("Lebanese Pound","ل.ل",422,2),
  LKR("Sri Lanka Rupee","Rs",144,2),
  LRD("Liberian Dollar","\$",430,2,false),
  LSL("Loti","L",426,2),
  LYD("Libyan Dinar","ل.د",434,3),
  MAD("Moroccan Dirham","د.م.",504,2),
  MDL("Moldovan Leu","L",498,2),
  MGA("Malagasy Ariary","Ar",969,2),
  MKD("Denar","ден",807,2),
  MMK("Kyat","Ks",104,2),
  MNT("Tugrik","₮",496,2,false),
  MOP("Pataca","MOP\$",446,2, false),
  MRU("Ouguiya","UM",929,2),
  MUR("Mauritius Rupee","₨",480,2,false),
  MVR("Rufiyaa",".ރ",462,2),
  MWK("Malawi Kwacha","MK",454,2),
  MXN("Mexican Peso","\$",484,2,false),
  MYR("Malaysian Ringgit","RM",458,2),
  MZN("Mozambique Metical","MT",943,2),
  NAD("Namibia Dollar","\$",516,2,false),
  NGN("Naira","₦",566,2,false),
  NIO("Cordoba Oro","C\$",558,2,false),
  NOK("Norwegian Krone","kr",578,2),
  NPR("Nepalese Rupee","रू",524,2),
  NZD("New Zealand Dollar","\$",554,2,false),
  OMR("Rial Omani","ر.ع.",512,3),
  PAB("Balboa","B/.",590,2),
  PEN("Sol","S/.",604,2),
  PGK("Kina","K",598,2),
  PHP("Philippine Peso","₱",608,2,false),
  PKR("Pakistan Rupee","₨",586,2,false),
  PLN("Zloty","zł",985,2),
  PYG("Guarani","₲",600,0,false),
  QAR("Qatari Rial","ر.ق",634,2),
  RON("Romanian Leu","lei",946,2),
  RSD("Serbian Dinar","дин.",941,2),
  RUB("Russian Ruble","₽",643,2,false),
  RWF("Rwanda Franc","Fr",646,0),
  SAR("Saudi Riyal","﷼",682,2),
  SBD("Solomon Islands Dollar","\$",90,2,false),
  SCR("Seychelles Rupee","₨",690,2,false),
  SDG("Sudanese Pound","ج.س.",938,2),
  SEK("Swedish Krona","kr",752,2),
  SGD("Singapore Dollar","\$",702,2,false),
  SHP("Saint Helena Pound","£",654,2,false),
  SLL("Leone","Le",694,2),
  SOS("Somali Shilling","Sh",706,2),
  SRD("Surinam Dollar","\$",968,2,false),
  SSP("South Sudanese Pound","£",728,2,false),
  STN("Dobra","Db",930,2),
  SYP("Syrian Pound","£",760,2,false),
  SZL("Lilangeni","L",748,2),
  THB("Baht","฿",764,2,false),
  TJS("Somoni","с.",972,2),
  TMT("Turkmenistan New Manat","m.",934,2),
  TND("Tunisian Dinar","د.ت",788,3),
  TOP("Pa’anga","T\$",776,2,false),
  TRY("Turkish Lira","₺",949,2,false),
  TTD("Trinidad and Tobago Dollar","\$",780,2,false),
  TWD("New Taiwan Dollar","\$",901,2,false),
  TZS("Tanzanian Shilling","Sh",834,2),
  UAH("Hryvnia","₴",980,2,false),
  UGX("Uganda Shilling","Sh",800,0),
  USD("US Dollar","\$",840,2,false),
  UYU("Peso Uruguayo","\$",858,2,false),
  UZS("Uzbekistan Sum","Sʻ",860,2),
  VES("Bolívar Soberano","Bs.",928,2),
  VND("Dong","₫",704,0,false),
  VUV("Vatu","Vt",548,0),
  WST("Tala","WS\$",882,2,false),
  XAF("CFA Franc BEAC","Fcfa",950,0),
  XCD("East Caribbean Dollar","\$",951,2,false),
  XOF("CFA Franc BCEAO","cfa",952,0),
  XPF("CFP Franc","₣",953,0,false),
  YER("Yemeni Rial","﷼",886,2),
  ZAR("Rand","R",710,2),
  ZMW("Zambian Kwacha","ZK",967,2),
  ZWL("Zimbabwe Dollar","\$",932,2,false);

  const PriceCurrency(this.currency,this.symbol,this.numeric,this.precision, [this.right = true]);

  final bool right;
  final String symbol;
  final String currency;
  final int numeric;
  final int precision;

  @override
  int compareTo(PriceCurrency other) => name.compareTo(other.name);
}


class PriceInputFormatter extends TextInputFormatter {
  /// Builds an CurrencyTextInputFormatter with the following parameters.
  ///
  /// [locale] argument is used to locale of NumberFormat currency.
  ///
  /// [name] argument is used to locale of NumberFormat currency.
  ///
  /// [symbol] argument is used to symbol of NumberFormat currency.
  ///
  /// [decimalDigits] argument is used to decimalDigits of NumberFormat currency.
  ///
  /// [customPattern] argument is used to locale of NumberFormat currency.
  ///
  /// [turnOffGrouping] argument is used to locale of NumberFormat currency.
  PriceInputFormatter({
    this.locale,
    this.currency,
    this.symbol,
    this.decimalDigits,
    this.pattern,
    this.turnOffGrouping = Price._turnOffGrouping,
    this.enableNegative = true,
  });

  /// Defaults `locale` is null.
  ///
  /// Put 'en' or 'es' for locale
  final String? locale;

  /// Defaults `name` is null.
  ///
  /// the currency with that ISO 4217 name will be used.
  /// Otherwise we will use the default currency name for the current locale.
  /// If no [symbol] is specified, we will use the currency name in the formatted result.
  /// e.g. var f = NumberFormat.currency(locale: 'en_US', name: 'EUR') will format currency like "EUR1.23".
  /// If we did not specify the name, it would format like "USD1.23".
  final PriceCurrency? currency;

  /// Defaults `symbol` is null.
  ///
  /// Put '\$' for symbol
  final String? symbol;

  /// Defaults `decimalDigits` is null.
  final int? decimalDigits;

  /// Defaults `pattern` is null.
  ///
  /// Can be used to specify a particular format.
  /// This is useful if you have your own locale data which includes unsupported formats
  /// (e.g. accounting format for currencies.)
  final String? pattern;

  /// Defaults `turnOffGrouping` is false.
  ///
  /// Explicitly turn off any grouping (e.g. by thousands) in this format.
  /// This is used in compact number formatting, where we omit the normal grouping.
  /// Best to know what you're doing if you call it.
  final bool turnOffGrouping;

  /// Defaults `enableNegative` is true.
  ///
  /// Set to false if you want to disable negative numbers.
  final bool enableNegative;

  num _newNum = 0;
  String _newString = '';
  bool _isNegative = false;

  void _formatter(String newText) {
    _newNum = num.tryParse(newText) ?? 0;
    var format = Price(
      _newNum.toDouble(),
      currency : currency,
      decimalDigits : decimalDigits,
      pattern : pattern,
      turnOffGrouping : turnOffGrouping,
      locale: locale,
    ).format;

    if (format.decimalDigits! > 0) {
      _newNum /= pow(10, format.decimalDigits!);
    }
    _newString = (_isNegative ? '-' : '') + format.format(_newNum).trim();
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // final bool isInsertedCharacter =
    //     oldValue.text.length + 1 == newValue.text.length &&
    //         newValue.text.startsWith(oldValue.text);
    final bool isRemovedCharacter =
        oldValue.text.length - 1 == newValue.text.length &&
            oldValue.text.startsWith(newValue.text);
    // Apparently, Flutter has a bug where the framework calls
    // formatEditUpdate twice, or even four times, after a backspace press (see
    // https://github.com/gtgalone/currency_text_input_formatter/issues/11).
    // However, only the first of these calls has inputs which are consistent
    // with a character insertion/removal at the end (which is the most common
    // use case of editing the TextField - the others being insertion/removal
    // in the middle, or pasting text onto the TextField). This condition
    // fixes a problem where a character wasn't properly erased after a
    // backspace press, when this Flutter bug was present. This comes at the
    // cost of losing insertion/removal in the middle and pasting text.
    // if (!isInsertedCharacter && !isRemovedCharacter) {
    //   return oldValue;
    // }

    if (enableNegative) {
      _isNegative = newValue.text.startsWith('-');
    } else {
      _isNegative = false;
    }

    String newText = newValue.text.replaceAll(RegExp('[^0-9]'), '');

    // If the user wants to remove a digit, but the last character of the
    // formatted text is not a digit (for example, "1,00 €"), we need to remove
    // the digit manually.
    if (isRemovedCharacter && !_lastCharacterIsDigit(oldValue.text)) {
      final int length = newText.length - 1;
      newText = newText.substring(0, length > 0 ? length : 0);
    }

    _formatter(newText);

    if (newText.trim() == '' || newText == '00' || newText == '000') {
      return TextEditingValue(
        text: _isNegative ? '-' : '',
        selection: TextSelection.collapsed(offset: _isNegative ? 1 : 0),
      );
    }

    return TextEditingValue(
      text: _newString,
      selection: TextSelection.collapsed(offset: _newString.length),
    );
  }

  static bool _lastCharacterIsDigit(String text) {
    final String lastChar = text.substring(text.length - 1);
    return RegExp('[0-9]').hasMatch(lastChar);
  }

  /// Get String type value with format such as `$ 2,000.00`
  String getFormattedValue() {
    return _newString;
  }

  /// Get num type value without format such as `2000.00`
  num getUnformattedValue() {
    return _isNegative ? (_newNum * -1) : _newNum;
  }

  /// Method for formatting value.
  /// You can use initialValue with this method.
  String format(String value) {
    if (enableNegative) {
      _isNegative = value.startsWith('-');
    } else {
      _isNegative = false;
    }

    final String newText = value.replaceAll(RegExp('[^0-9]'), '');
    _formatter(newText);
    return _newString;
  }

  /// Method for formatting value.
  /// You can use initialValue(double) with this method.
  String formatDouble(double value) {
    if (enableNegative) {
      _isNegative = value.isNegative;
    } else {
      _isNegative = false;
    }

    final String newText = value
        .toStringAsFixed(decimalDigits ?? 0)
        .replaceAll(RegExp('[^0-9]'), '');
    _formatter(newText);
    return _newString;
  }
}