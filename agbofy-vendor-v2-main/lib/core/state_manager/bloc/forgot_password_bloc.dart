import 'dart:async';

import 'package:agbofy_merchant_app/core/params/UpdatePasswordParams.dart';
import 'package:agbofy_merchant_app/core/repositories/app_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/data_response.dart';
import '../../network/api_provider.dart';

part '../events/forgot_password_event.dart';

part '../state/forgot_password_state.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc() : super(ForgotPasswordInitial()) {
    on<RequestPasswordEvent>(_RequestPasswordEvent);
    on<UpdatePasswordEvent>(_UpdatePasswordEvent);
  }

  Future<FutureOr<void>> _RequestPasswordEvent(
      RequestPasswordEvent event, Emitter<ForgotPasswordState> emit) async {
    try {
      emit(ForgotPasswordLoading());

      DataResponse<dynamic> response =
          await ApiProvider().requestChangePassword({
        "login": event.login,
      });

      if (response.hasOk) {
        AppRepository().persistToken(response.data);
        emit(RequestPasswordSuccess(
          token: response.data,
          message: response.statusMessage ??
              "Un code de vérification vous a été envoyé par mail",
        ));
      } else {
        emit(
          RequestPasswordError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de l'envoi du code de vérification",
          ),
        );
      }
    } catch (e) {
      emit(RequestPasswordError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _UpdatePasswordEvent(
      UpdatePasswordEvent event, Emitter<ForgotPasswordState> emit) async {
    try {
      emit(ForgotPasswordLoading());

      AppRepository().persistToken(null);
      DataResponse<dynamic> response =
          await ApiProvider().changePasswordWithCode(event.data.toJson());

      if (response.hasOk) {
        emit(UpdatePasswordSuccess(
            message: response.statusMessage ??
                "Le mot de passe a été modifier avec succes"));
      } else {
        emit(
          UpdatePasswordError(
            message: response.statusMessage ??
                "Erreur lors de la modification du mot de passe",
          ),
        );
      }
    } catch (e) {
      emit(UpdatePasswordError(message: "Une erreur est survenue"));
    }
  }
}
