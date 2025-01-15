import 'dart:async';

import 'package:agbofy_merchant_app/core/models/Shop.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/data_response.dart';
import '../../network/api_provider.dart';
import '../../repositories/app_repository.dart';

part '../events/shop_event.dart';

part '../state/shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  ShopBloc() : super(ShopInitial()) {
    on<FetchProfileShopEvent>(_ProfileShopEvent);
  }

  Future<FutureOr<void>> _ProfileShopEvent(
      FetchProfileShopEvent event, Emitter<ShopState> emit) async {
    try {
      emit(ProfileShopLoading());

      DataResponse<dynamic> response = await ApiProvider().profileShop();

      if (response.hasOk) {
        Shop shop = Shop.fromMap(response.data);
        AppRepository().persistShop(shop);
        emit(ProfileShopLoaded(data: shop));
      } else {
        emit(
          ProfileShopError(
            message: response.data ?? response.statusMessage ?? "",
            statusCode: response.statusCode ?? 500,
          ),
        );
      }
    } catch (e) {
      emit(
        const ProfileShopError(
          message: "Une erreur est survenue",
          statusCode: 500,
        ),
      );
    }
  }
}
