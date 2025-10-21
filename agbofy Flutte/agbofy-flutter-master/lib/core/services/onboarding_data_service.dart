class OnboardingDataService {
  static final OnboardingDataService _instance = OnboardingDataService._internal();
  factory OnboardingDataService() => _instance;
  OnboardingDataService._internal();

  // Données utilisateur
  String? phoneNumber;
  String? pinCode;
  
  // Données secteur d'activité
  String? businessSector;
  String? businessType; // Produits ou Services
  
  // Données boutique
  String? shopName;
  String? shopDescription;
  String? shopAddress;
  String? shopEmail;
  String? shopPhone;
  bool? hasShopLogo;
  String? shopLogoPath;
  
  // Données produit/service
  bool? hasProductImage;
  String? productImagePath;
  String? productName;
  String? productDescription;
  double? productPrice;
  List<String>? productCategories;
  
  // Méthode pour réinitialiser toutes les données
  void reset() {
    phoneNumber = null;
    pinCode = null;
    businessSector = null;
    businessType = null;
    shopName = null;
    shopDescription = null;
    shopAddress = null;
    shopEmail = null;
    shopPhone = null;
    hasShopLogo = null;
    shopLogoPath = null;
    hasProductImage = null;
    productImagePath = null;
    productName = null;
    productDescription = null;
    productPrice = null;
    productCategories = null;
  }
  
  // Méthode pour imprimer toutes les données
  void printAllData() {
    print('\n========================================');
    print('📊 DONNÉES D\'ONBOARDING COMPLÈTES');
    print('========================================\n');
    
    print('👤 INFORMATIONS UTILISATEUR:');
    print('   • Numéro de téléphone: ${phoneNumber ?? "Non renseigné"}');
    print('   • Code PIN: ${pinCode ?? "Non renseigné"}');
    
    print('\n🏢 SECTEUR D\'ACTIVITÉ:');
    print('   • Secteur: ${businessSector ?? "Non renseigné"}');
    print('   • Type: ${businessType ?? "Non renseigné"}');
    
    print('\n🏪 INFORMATIONS BOUTIQUE:');
    print('   • Nom: ${shopName ?? "Non renseigné"}');
    print('   • Description: ${shopDescription ?? "Non renseigné"}');
    print('   • Adresse: ${shopAddress ?? "Non renseigné"}');
    print('   • Email: ${shopEmail ?? "Non renseigné"}');
    print('   • Téléphone: ${shopPhone ?? "Non renseigné"}');
    print('   • Logo: ${hasShopLogo == true ? "Oui" : "Non"}');
    if (hasShopLogo == true && shopLogoPath != null) {
      print('   • Chemin du logo: $shopLogoPath');
    }
    
    print('\n📦 INFORMATIONS PRODUIT/SERVICE:');
    print('   • Image: ${hasProductImage == true ? "Oui" : "Non"}');
    if (hasProductImage == true && productImagePath != null) {
      print('   • Chemin de l\'image: $productImagePath');
    }
    print('   • Nom: ${productName ?? "Non renseigné"}');
    print('   • Description: ${productDescription ?? "Non renseigné"}');
    print('   • Prix: ${productPrice != null ? "$productPrice FCFA" : "Non renseigné"}');
    print('   • Catégories: ${productCategories?.join(", ") ?? "Non renseigné"}');
    
    print('\n========================================');
    print('✅ FIN DES DONNÉES D\'ONBOARDING');
    print('========================================\n');
  }
  
  // Méthode pour obtenir un résumé JSON
  Map<String, dynamic> toJson() {
    return {
      'utilisateur': {
        'telephone': phoneNumber,
        'pin': pinCode,
      },
      'activite': {
        'secteur': businessSector,
        'type': businessType,
      },
      'boutique': {
        'nom': shopName,
        'description': shopDescription,
        'adresse': shopAddress,
        'email': shopEmail,
        'telephone': shopPhone,
        'logo': {
          'present': hasShopLogo,
          'chemin': shopLogoPath,
        },
      },
      'produit': {
        'image': {
          'present': hasProductImage,
          'chemin': productImagePath,
        },
        'nom': productName,
        'description': productDescription,
        'prix': productPrice,
        'categories': productCategories,
      },
    };
  }
}
