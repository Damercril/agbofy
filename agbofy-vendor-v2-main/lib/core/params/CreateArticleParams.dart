import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class CreateArticleParams {
  String name;
  String categoryId;
  String? description;
  int? price;
  int? quantity;
  List<String>? otherCategories;
  List<MultipartFile>? multipartFiles;
  List<XFile>? images;

  CreateArticleParams({
    required this.name,
    required this.categoryId,
    this.description,
    this.price,
    this.quantity,
    this.otherCategories,
    this.multipartFiles,
    this.images,
  });

  Map<String, dynamic> toMap() {
    Map<String, dynamic> json = {
      'name': name,
      'category': categoryId,
    };
    if (otherCategories != null && otherCategories!.isNotEmpty) {
      json['otherCategories'] = otherCategories;
    }
    if (multipartFiles != null && multipartFiles!.isNotEmpty) {
      json['images'] = multipartFiles;
    }
    if (description != null) {
      json['description'] = description;
    }
    if (price != null && price! > 0) {
      json['price'] = price;
    }
    if (quantity != null && quantity! > 0) {
      json['quantity'] = quantity;
    }
    return json;
  }

  toMultipart() {
    return FormData.fromMap(toMap());
  }
}
