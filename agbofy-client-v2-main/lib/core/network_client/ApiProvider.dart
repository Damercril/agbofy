import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../constants.dart';
import '../../models/DataResponse.dart';
import '../AppInit.dart';
import '../NavigationService.dart';
import '../locator.dart';

class ApiProvider {
  final Dio dio = Dio();
  String token = "";

  ApiProvider({String? jwt, bool? withoutAuth}) {
    NavigationService _navigationService = locator<NavigationService>();
    jwt = jwt ?? _navigationService.appRepository.token;

    if (jwt != null) {
      token = jwt;
    } else {
      var tokenPrefString = AppInit.hiveSettingBox
          .get("$storageKey$storageTokenSuffix", defaultValue: null); 
      // var language = translate.currentLanguage;
      if (tokenPrefString != null) {
        token = tokenPrefString;
      }
    }
    if (kDebugMode) {
      print("-----tokenPrefString-----");
      print(token);

      dio.interceptors.add(LogInterceptor(
        responseBody: true,
        responseHeader: true,
        requestHeader: true,
        request: true,
        requestBody: true,
      ));
    }
    dio.interceptors
        .add(InterceptorsWrapper(onRequest: (RequestOptions options, handler) {
      if (withoutAuth == null || withoutAuth == false)
        options.headers["Authorization"] = "Bearer $token";
      handler.next(options);
    }, onError: (DioException error, ErrorInterceptorHandler handler) async {
      if (error.response != null && error.response?.statusCode == 401 ||
          error.response?.statusCode == 403) {
        /*
              disconnect USER here
             */
        _navigationService.logOut();
        //return dio.request(options.path, options: options);
      } else {
        handler.next(error);
      }
    }));
  }

  Future<DataResponse<dynamic>> login(dynamic data) async {
    try {
      Response response =
          await dio.post("$BASE_URL/mobile/client/account/login", data: data);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getShopConfig(String domainName) async {
    try {
      Response response =
          await dio.post("$BASE_URL/commons/retrieve-config", data: {
        "subDomain": domainName,
        "domaine": null,
      });
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getShopInfos() async {
    try {
      Response response = await dio.get("$BASE_URL/mobile/shop/infos");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getCategories() async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/shop-category/find");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getArticles({String? filter, String? categoryId}) async {
    try {
      Response response = await dio.get(
          "$BASE_URL/mobile/client/shop-article/find?filter=${filter ?? ""}&categoryId=${categoryId ?? ""}");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> sendCheckoutData(payload) async {
    try {
      print(payload);
      Response response = await dio
          .post("$BASE_URL/mobile/client/shop-order/new", data: payload);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> sendRegistrationData(payload) async {
    try {
      print(payload);
      Response response = await dio
          .post("$BASE_URL/mobile/client/account/register", data: payload);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getProfileData() async {
    try {
      Response response = await dio.get("$BASE_URL/mobile/client/profile");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> updateProfile(payload) async {
    try {
      Response response =
          await dio.put("$BASE_URL/mobile/client/profile", data: payload);
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getMyOrders({String? startDate, String? endDate}) async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/shop-order/find");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }
  Future<DataResponse> getMyAddress() async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/delivery-address/delivery-addresses");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }
  Future<DataResponse> deleteAddress({required String? id}) async {
    try {
      Response response =
          await dio.delete("$BASE_URL/mobile/client/delivery-address/delivery-address/$id");
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }

  Future<DataResponse> getClientNotifications({String? query}) async {
    try {
      Response response =
          await dio.get("$BASE_URL/mobile/client/profile/notifications", queryParameters: {"filter": query});
      return DataResponse.fromJson(response.data);
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print("Exception occured: $error stackTrace: $stacktrace");
      }
      return DataResponse.withError(error);
    }
  }
}
