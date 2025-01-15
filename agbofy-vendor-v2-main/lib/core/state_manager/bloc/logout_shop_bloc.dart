import 'dart:async';

import 'package:agbofy_merchant_app/core/repositories/app_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/data_response.dart';
import '../../network/api_provider.dart';

part '../events/logout_shop_event.dart';

part '../state/logout_shop_state.dart';

class LogoutShopBloc extends Bloc<LogoutShopEvent, LogoutShopState> {
  LogoutShopBloc() : super(LogoutShopInitial()) {
    on<SubmitLogoutShopEvent>(_SubmitLogoutShopEvent);
  }

  Future<FutureOr<void>> _SubmitLogoutShopEvent(
      SubmitLogoutShopEvent event, Emitter<LogoutShopState> emit) async {
    try {
      emit(LogoutShopInitial());

      DataResponse<dynamic> response = await ApiProvider().logoutShop();

      if (response.hasOk) {
        AppRepository().persistToken(response.data);
        emit(LogoutShopSuccess(token: response.data));
      } else {
        emit(
          LogoutShopError(
            message: response.statusMessage ??
                "Une erreur est survenue lors de la tentative deconnexion",
          ),
        );
      }
    } catch (e) {
      emit(LogoutShopError(message: "Une erreur est survenue"));
    }
  }
}
