import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../app_init.dart';
import '../constants.dart';
import '../locator.dart';
import '../models/data_response.dart';
import '../navigation_service.dart';

class ApiProvider {
  final Dio _dio = Dio();
  String token = "";

  ApiProvider({String? jwt}) {
    NavigationService _navigationService = locator<NavigationService>();
    jwt = jwt ?? _navigationService.appRepository.token;
    if (jwt != null) {
      token = jwt;
    } else {
      var tokenPrefString = AppInit.hiveSettingBox
          .get(storageKey + storageTokenSuffix, defaultValue: null);
      // var countryCode = AppInit.hiveSettingBox.get(storageKey + storageCountrySuffix, defaultValue: "ci");
      // var language = translate.currentLanguage;

      if (tokenPrefString != null) {
        token = tokenPrefString;
      }
    }
    if (kDebugMode) {
      print("-----tokenPrefString-----");
      print(token);
    }

    _dio.options = BaseOptions(baseUrl: BASE_URL);
    _dio.interceptors.add(
      LogInterceptor(
          responseBody: true,
          responseHeader: true,
          requestHeader: true,
          request: true,
          requestBody: true),
    );
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, handler) {
          // If no token, request token firstly and lock this interceptor
          // to prevent other request enter this interceptor.
          //_dio.interceptors.requestLock.lock();
          // We use a new Dio(to avoid dead lock) instance to request token.
          options.headers["Authorization"] = "Bearer $token";
          handler.next(options);
        },
        onError: (DioException error, ErrorInterceptorHandler handler) async {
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
        },
      ),
    );
  }

  Future<DataResponse<dynamic>> register(dynamic data) async {
    try {
      Response response =
          await _dio.post("/shop/customer/customer-registration", data: data);
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("register",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> login(dynamic data) async {
    try {
      Response response =
          await _dio.post("/customer/security/auth", data: data);
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("login",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> profileUser() async {
    try {
      Response response = await _dio.get("/shop/manage/profile");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("profileShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> getShops() async {
    try {
      Response response = await _dio.get("/shop/manage/shops");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getShops",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> deleteShop(String id) async {
    try {
      Response response = await _dio.delete("/shop/manage/delete-shop/$id");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("deleteShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> selectShop(String id) async {
    try {
      Response response = await _dio.put("/shop/manage/select-shop/$id");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("selectShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> createShop(dynamic data) async {
    try {
      Response response =
          await _dio.post("/shop/manage/create-shop", data: data);
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse<dynamic>> profileShop() async {
    try {
      Response response = await _dio.get("/shop/manage/infos");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("profileShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> createCategory(dynamic data) async {
    try {
      Response response = await _dio.post("/shop/categories/new", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createCategory",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getCategories() async {
    try {
      Response response = await _dio.get("/shop/categories/all");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getCategories",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getArticles({String? query}) async {
    try {
      Response response = await _dio
          .get("/shop/articles/all", queryParameters: {"filter": query});
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getArticles",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> createArticle(dynamic data) async {
    try {
      Response response = await _dio.post("/shop/articles/new", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createArticle",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> dropdownCategories() async {
    try {
      Response response = await _dio.get("/shop/categories/drop-down");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("dropdownCategories",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getOneArticle({required String id}) async {
    try {
      Response response = await _dio.get("/shop/articles/one/$id");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getOneArticle",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> deleteArticle({required String id}) async {
    try {
      Response response = await _dio.delete("/shop/articles/$id");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("deleteArticle",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> createDeliveryMan(dynamic data) async {
    try {
      Response response = await _dio.post("/shop/delivery-men/new", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createDeliveryMan",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getDeliveryMan() async {
    try {
      Response response = await _dio.get("/shop/delivery-men/all");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getDeliveryMan",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> deleteDeleted({required String id}) async {
    try {
      Response response = await _dio.delete("/shop/delivery-men/$id");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("deleteDeleted",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getOneDeliveryMan({required String id}) async {
    try {
      Response response = await _dio.get("/shop/delivery-men/one/$id");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getOneDeliveryMan",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> updateDeliveryMan(dynamic data, String id) async {
    try {
      Response response =
          await _dio.put("/shop/delivery-men/edit/$id", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("updateDeliveryMan",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> updateShop(FormData data, String id) async {
    try {
      Response response =
          await _dio.post("/shop/manage/update-shop/$id", data: data);
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> requestChangePassword(dynamic data) async {
    try {
      Response response = await _dio
          .post("/customer/security/request-change-password", data: data);
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> changePasswordWithCode(dynamic data) async {
    try {
      Response response = await _dio
          .post("/customer/security/change-password-with-code", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> logoutShop() async {
    try {
      Response response = await _dio.post("/shop/manage/log-out-shop");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("createShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getOrdersShop() async {
    try {
      Response response = await _dio.get("/shop/orders/all");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getOrdersShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getOneOrderShop({required String id}) async {
    try {
      Response response = await _dio.get("/shop/orders/one/$id");
      if (response.data['data'] != null) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getOrdersShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> assignDeliveryMan(
      {required String id, required dynamic data}) async {
    try {
      Response response =
          await _dio.put("/shop/orders/assign-to-deliveryman/$id", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("assignDeliveryMan",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> changeStatusOrder(
      {required String id, required Map<String, dynamic> data}) async {
    try {
      Response response =
          await _dio.put("/shop/orders/change-status/$id", data: data);
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("changeStatusOrder",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }

  Future<DataResponse> getStatsShop() async {
    try {
      Response response = await _dio.get("/shop/manage/get-stats");
      if (response.data['statusCode'] == 200 ||
          response.data['statusCode'] == 2000) {
        return DataResponse.fromJson(response.data);
      } else {
        return DataResponse.withError(response.data['statusMessage']);
      }
    } catch (error, stacktrace) {
      log("getStatsShop",
          name: "Exception occured", error: error, stackTrace: stacktrace);
      return DataResponse.withError(error.toString());
    }
  }
}
