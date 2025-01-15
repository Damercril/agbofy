import 'package:dio/dio.dart';

class CreateShopParams {
  final String name;
  final String? about;
  final String? email;
  final String? phone;
  final String? currency;

  final MultipartFile? logoImage;
  final MultipartFile? faviconImage;
  final MultipartFile? splashScreenImage;
  final String? splashColorText;
  final String? splashColorSurface;
  final String? lightPrimaryColorText;
  final String? lightPrimaryColorSurface;
  final String? lightSecondaryColorText;
  final String? lightSecondaryColorSurface;
  final String? lightTernaryColorText;
  final String? lightTernaryColorSurface;
  final String? lightErrorColorText;
  final String? lightErrorColorSurface;

  final String? darkPrimaryColorText;
  final String? darkPrimaryColorSurface;
  final String? darkSecondaryColorText;
  final String? darkSecondaryColorSurface;
  final String? darkTernaryColorText;
  final String? darkTernaryColorSurface;
  final String? darkErrorColorText;
  final String? darkErrorColorSurface;
  final String? copyRightText;

  CreateShopParams({
    required this.name,
    this.about,
    this.email,
    this.phone,
    this.currency,
    this.logoImage,
    this.faviconImage,
    this.splashScreenImage,
    this.splashColorText,
    this.splashColorSurface,
    this.lightPrimaryColorText,
    this.lightPrimaryColorSurface,
    this.lightSecondaryColorText,
    this.lightSecondaryColorSurface,
    this.lightTernaryColorText,
    this.lightTernaryColorSurface,
    this.lightErrorColorText,
    this.lightErrorColorSurface,
    this.darkPrimaryColorText,
    this.darkPrimaryColorSurface,
    this.darkSecondaryColorText,
    this.darkSecondaryColorSurface,
    this.darkTernaryColorText,
    this.darkTernaryColorSurface,
    this.darkErrorColorText,
    this.darkErrorColorSurface,
    this.copyRightText,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "about": about,
        "email": email,
        "phone": phone,
        "currency": currency,
        "logoImage": logoImage,
        "faviconImage": faviconImage,
        "splashScreenImage": splashScreenImage,
        "splashColorText": splashColorText,
        "splashColorSurface": splashColorSurface,
        "lightPrimaryColorText": lightPrimaryColorText,
        "lightPrimaryColorSurface": lightPrimaryColorSurface,
        "lightSecondaryColorText": lightSecondaryColorText,
        "lightSecondaryColorSurface": lightSecondaryColorSurface,
        "lightTernaryColorText": lightTernaryColorText,
        "lightTernaryColorSurface": lightTernaryColorSurface,
        "lightErrorColorText": lightErrorColorText,
        "lightErrorColorSurface": lightErrorColorSurface,
        "darkErrorColorText": darkErrorColorText,
        "darkPrimaryColorText": darkPrimaryColorText,
        "darkPrimaryColorSurface": darkPrimaryColorSurface,
        "darkSecondaryColorText": darkSecondaryColorText,
        "darkSecondaryColorSurface": darkSecondaryColorSurface,
        "darkTernaryColorText": darkTernaryColorText,
        "darkTernaryColorSurface": darkTernaryColorSurface,
        "copyRightText": copyRightText,
      };

  FormData toMultipart() {
    Map<String, dynamic> data = toJson();
    if (logoImage == null) {
      data.remove("logoImage");
    }
    if (faviconImage == null) {
      data.remove("faviconImage");
    }
    if (splashScreenImage == null) {
      data.remove("splashScreenImage");
    }
    return FormData.fromMap(data);
  }

  @override
  String toString() {
    return 'CreateShopParams{name: $name, about: $about, email: $email, phone: $phone, currency: $currency, logoImage: $logoImage, faviconImage: $faviconImage, splashScreenImage: $splashScreenImage, splashColorText: $splashColorText, splashColorSurface: $splashColorSurface, lightPrimaryColorText: $lightPrimaryColorText, lightPrimaryColorSurface: $lightPrimaryColorSurface, lightSecondaryColorText: $lightSecondaryColorText, lightSecondaryColorSurface: $lightSecondaryColorSurface, lightTernaryColorText: $lightTernaryColorText, lightTernaryColorSurface: $lightTernaryColorSurface, lightErrorColorText: $lightErrorColorText, lightErrorColorSurface: $lightErrorColorSurface, darkPrimaryColorText: $darkPrimaryColorText, darkPrimaryColorSurface: $darkPrimaryColorSurface, darkSecondaryColorText: $darkSecondaryColorText, darkSecondaryColorSurface: $darkSecondaryColorSurface, darkTernaryColorText: $darkTernaryColorText, darkTernaryColorSurface: $darkTernaryColorSurface, darkErrorColorText: $darkErrorColorText, darkErrorColorSurface: $darkErrorColorSurface, copyRightText: $copyRightText}';
  }
}
