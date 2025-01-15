import 'package:dio/dio.dart';

class CreateDeliveryManParams {
  String lastName;
  String firstName;
  String phone;
  String? email;
  String? gender;
  MultipartFile? avatar;

  CreateDeliveryManParams({
    required this.lastName,
    required this.firstName,
    required this.phone,
    this.email,
    this.gender,
    this.avatar,
  });

  Map<String, dynamic> toMap() {
    Map<String, dynamic> json = {
      'lastName': lastName,
      'firstName': firstName,
      'phone': phone,
    };

    if (gender != null) {
      json['gender'] = gender;
    }
    if (email != null) {
      json['email'] = email;
    }
    if (avatar != null) {
      json['avatar'] = avatar;
    }
    return json;
  }

  toMultipart() {
    return FormData.fromMap(toMap());
  }
}
