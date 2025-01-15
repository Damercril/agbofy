import 'package:dio/dio.dart';

class CreateCategoryParams {
  final String name;
  String? description;
  MultipartFile? image;

  CreateCategoryParams({required this.name, this.description, this.image});

  @override
  String toString() {
    return 'CreateCategoryParams{name: $name, description: $description, image: $image}';
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> json = {'name': name, 'description': description};
    if (image != null) {
      json['image'] = image;
    }
    return json;
  }

  toMultipart() {
    return FormData.fromMap(toMap());
  }
}
