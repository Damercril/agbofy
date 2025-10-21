class OnboardingData {
  String? phoneNumber;
  String? pinCode;
  String? businessSector;
  ShopInfo? shopInfo;
  List<Product> products = [];
  bool isShopFinalized = false;
  bool hasCompletedPayment = false;
  String? paymentMethod;
  String? planName;
  double? planPrice;

  OnboardingData({
    this.phoneNumber,
    this.pinCode,
    this.businessSector,
    this.shopInfo,
    List<Product>? products,
    this.isShopFinalized = false,
    this.hasCompletedPayment = false,
    this.paymentMethod,
    this.planName,
    this.planPrice,
  }) {
    this.products = products ?? [];
  }

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'pinCode': pinCode,
      'businessSector': businessSector,
      'shopInfo': shopInfo?.toJson(),
      'products': products.map((product) => product.toJson()).toList(),
      'isShopFinalized': isShopFinalized,
      'hasCompletedPayment': hasCompletedPayment,
      'paymentMethod': paymentMethod,
      'planName': planName,
      'planPrice': planPrice,
    };
  }

  factory OnboardingData.fromJson(Map<String, dynamic> json) {
    return OnboardingData(
      phoneNumber: json['phoneNumber'],
      pinCode: json['pinCode'],
      businessSector: json['businessSector'],
      shopInfo: json['shopInfo'] != null ? ShopInfo.fromJson(json['shopInfo']) : null,
      products: json['products'] != null
          ? List<Product>.from(json['products'].map((x) => Product.fromJson(x)))
          : [],
      isShopFinalized: json['isShopFinalized'] ?? false,
      hasCompletedPayment: json['hasCompletedPayment'] ?? false,
      paymentMethod: json['paymentMethod'],
      planName: json['planName'],
      planPrice: json['planPrice'] != null ? json['planPrice'].toDouble() : null,
    );
  }
}

class ShopInfo {
  String name;
  String description;
  String? logoUrl;
  String? address;
  String? contactEmail;

  ShopInfo({
    required this.name,
    required this.description,
    this.logoUrl,
    this.address,
    this.contactEmail,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'logoUrl': logoUrl,
      'address': address,
      'contactEmail': contactEmail,
    };
  }

  factory ShopInfo.fromJson(Map<String, dynamic> json) {
    return ShopInfo(
      name: json['name'],
      description: json['description'],
      logoUrl: json['logoUrl'],
      address: json['address'],
      contactEmail: json['contactEmail'],
    );
  }
}

class Product {
  String name;
  String description;
  double price;
  List<String> imageUrls;
  int stock;
  List<String> categories;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrls,
    required this.stock,
    required this.categories,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'imageUrls': imageUrls,
      'stock': stock,
      'categories': categories,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      imageUrls: List<String>.from(json['imageUrls']),
      stock: json['stock'],
      categories: List<String>.from(json['categories']),
    );
  }
}
