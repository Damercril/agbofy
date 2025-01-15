import 'dart:async';

import 'package:agbofy_merchant_app/core/params/CreateShopParams.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

import '../../models/Shop.dart';
import '../../models/data_response.dart';
import '../../network/api_provider.dart';
import '../../repositories/app_repository.dart';

part '../events/manage_shop_event.dart';

part '../state/manage_shop_state.dart';

class ManageShopBloc extends Bloc<ManageShopEvent, ManageShopState> {
  ManageShopBloc() : super(ManageShopInitial()) {
    on<FetchListShopEvent>(_FetchListShopEvent);
    on<DeleteShopEvent>(_DeleteShopEvent);
    on<SelectShopEvent>(_SelectShopEvent);
    on<CreateShopEvent>(_CreateShopEvent);
    on<UpdateShopEvent>(_UpdateShopEvent);
  }

  Future<FutureOr<void>> _FetchListShopEvent(
      FetchListShopEvent event, Emitter<ManageShopState> emit) async {
    try {
      emit(ListShopLoading());

      DataResponse<dynamic> response = await ApiProvider().getShops();

      if (response.hasOk) {
        List<Shop> items =
            (response.data ?? []).map<Shop>((e) => Shop.fromMap(e)).toList();
        emit(ListShopLoaded(data: items));
      } else {
        emit(
          ListShopError(
            message: response.statusMessage ?? "Échec du chargement",
            statusCode: response.statusCode ?? 500,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error: $e");

      emit(const ListShopError(
          message: "Une errreur est survenue", statusCode: 500));
    }
  }

  FutureOr<void> _DeleteShopEvent(
      DeleteShopEvent event, Emitter<ManageShopState> emit) async {
    try {
      emit(DeleteShopLoading());

      DataResponse<dynamic> response = await ApiProvider().deleteShop(event.id);

      if (response.hasOk) {
        emit(DeleteShopSuccess(
            message: response.statusMessage ?? "Boutique supprimée avec succès",
            statusCode: 200));
      } else {
        emit(DeleteShopError(
            message: response.statusMessage ?? "Échec de la suppression",
            statusCode: 500));
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(const DeleteShopError(
          message: "Une errreur est survenue", statusCode: 500));
    }
  }

  FutureOr<void> _SelectShopEvent(
      SelectShopEvent event, Emitter<ManageShopState> emit) async {
    try {
      emit(SelectShopLoading());

      DataResponse<dynamic> response = await ApiProvider().selectShop(event.id);

      if (response.hasOk) {
        AppRepository().persistToken(response.data);
        emit(SelectShopSuccess(
            message: response.statusMessage ?? "SUCCESS_OPERATION",
            statusCode: 200));
      } else {
        emit(SelectShopError(
            message: response.statusMessage ?? "Une errreur est survenue",
            statusCode: 500));
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(const SelectShopError(
          message: "Une errreur est survenue", statusCode: 500));
    }
  }

  Future<FutureOr<void>> _CreateShopEvent(
      CreateShopEvent event, Emitter<ManageShopState> emit) async {
    try {
      emit(CreateShopLoading());
      var toJson = event.data.toJson();
      if (event.data.logoImage == null) {
        toJson.remove("logoImage");
      }
      if (event.data.faviconImage == null) {
        toJson.remove("faviconImage");
      }
      if (event.data.splashScreenImage == null) {
        toJson.remove("splashScreenImage");
      }
      FormData data = FormData.fromMap(toJson);
      DataResponse<dynamic> response = await ApiProvider().createShop(data);

      if (response.hasOk) {
        emit(CreateShopSuccess(
            message: response.statusMessage ?? "Boutique créée avec succès"));
      } else {
        var statusMessage = response.statusMessage;
        if (response.data != null && response.data is Map) {
          statusMessage = (response.data as Map).values.firstOrNull[0];
        }
        emit(CreateShopError(
            message: statusMessage ?? "Création de la boutique échouée",
            statusCode: 500));
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(const CreateShopError(
          message: "Une errreur est survenue", statusCode: 500));
    }
  }

  Future<FutureOr<void>> _UpdateShopEvent(
      UpdateShopEvent event, Emitter<ManageShopState> emit) async {
    try {
      emit(ShopLoading());
      var toJson = event.data.toJson();
      /*if (event.data.logoImage == null) {
        toJson.remove("logoImage");
      }
      if (event.data.faviconImage == null) {
        toJson.remove("faviconImage");
      }
      if (event.data.splashScreenImage == null) {
        toJson.remove("splashScreenImage");
      }*/
      // FormData data = FormData.fromMap(toJson);
      DataResponse<dynamic> response =
          await ApiProvider().updateShop(event.data.toMultipart(), event.id);

      if (response.hasOk) {
        Shop shop = Shop.fromMap(response.data);
        AppRepository().persistShop(shop);
        emit(UpdateShopSuccess(
            message: response.statusMessage ?? "Boutique créée avec succès"));
      } else {
        var statusMessage = response.statusMessage;
        if (response.data != null && response.data is Map) {
          statusMessage = (response.data as Map).values.firstOrNull[0];
        }
        emit(CreateShopError(
            message: statusMessage ?? "Création de la boutique échouée",
            statusCode: 500));
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(const CreateShopError(
          message: "Une errreur est survenue", statusCode: 500));
    }
  }
}
