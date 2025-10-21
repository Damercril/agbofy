class AppConstants {
  // Textes d'onboarding
  static const String appName = 'Agbofy';
  static const String welcomeTitle = 'Bienvenue sur Agbofy';
  static const String welcomeDescription = 'Vendez vos produits en ligne et gérez votre boutique facilement';
  
  // Messages
  static const String phoneVerificationTitle = 'Vérification du numéro';
  static const String phoneVerificationDescription = 'Nous allons vous envoyer un code par SMS pour vérifier votre numéro de téléphone';
  static const String pinVerificationTitle = 'Entrez le code PIN';
  static const String pinVerificationDescription = 'Entrez le code à 4 chiffres que nous avons envoyé au numéro ';
  
  // Secteurs d'activité
  static const List<String> businessSectors = [
    'Alimentation',
    'Mode et Vêtements',
    'Électronique',
    'Beauté et Cosmétiques',
    'Maison et Décoration',
    'Santé et Bien-être',
    'Artisanat',
    'Services',
    'Autre'
  ];
  
  // Forfait
  static const double subscriptionPrice = 50000;
  static const double basicPlanPrice = 50000;
  static const double premiumPlanPrice = 50000;
  static const String currency = 'FCFA';
  
  // Routes
  static const String welcomeRoute = '/onboarding/welcome';
  static const String phoneVerificationRoute = '/onboarding/phone-verification';
  static const String pinVerificationRoute = '/onboarding/pin-verification';
  static const String businessSectorRoute = '/onboarding/business-sector';
  static const String businessTypeRoute = '/onboarding/business-type';
  static const String shopLogoQuestionRoute = '/onboarding/shop-logo-question';
  static const String shopLogoUploadRoute = '/onboarding/shop-logo-upload';
  static const String shopNameDescriptionRoute = '/onboarding/shop-name-description';
  static const String shopLocationRoute = '/onboarding/shop-location';
  static const String shopPhoneRoute = '/onboarding/shop-phone';
  static const String shopNameRoute = '/onboarding/shop-name';
  static const String shopDescriptionRoute = '/onboarding/shop-description';
  static const String shopAddressRoute = '/onboarding/shop-address';
  static const String shopEmailRoute = '/onboarding/shop-email';
  static const String shopLogoRoute = '/onboarding/shop-logo';
  static const String productImageQuestionRoute = '/onboarding/product-image-question';
  static const String productImageUploadRoute = '/onboarding/product-image-upload';
  static const String addAnotherProductRoute = '/onboarding/add-another-product';
  static const String productNameRoute = '/onboarding/product-name';
  static const String productDescriptionRoute = '/onboarding/product-description';
  static const String productPriceRoute = '/onboarding/product-price';
  static const String productCategoriesRoute = '/onboarding/product-categories';
  static const String addMoreProductsRoute = '/onboarding/add-more-products';
  static const String appPreviewRoute = '/onboarding/app-preview';
  static const String pricingRoute = '/onboarding/pricing';
  static const String developmentPlanRoute = '/onboarding/development-plan';
  static const String paymentRoute = '/onboarding/payment';
  static const String paymentConfirmationRoute = '/onboarding/payment-confirmation';
}
