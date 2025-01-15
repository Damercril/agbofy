import 'package:agbofy_merchant_app/core/utils.dart';

class UpdatePasswordParams {
  final String login;
  final String code;
  final String password;

  UpdatePasswordParams({
    required this.login,
    required this.code,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        "login": login,
        "code": code,
        "password": StringUtil.hashValue(password),
        "passwordConfirmation": StringUtil.hashValue(password)
      };
}
