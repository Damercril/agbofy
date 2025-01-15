import 'dart:async';

import 'package:agbofy_merchant_app/core/repositories/app_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

import '../../models/Profile.dart';
import '../../models/data_response.dart';
import '../../network/api_provider.dart';

part '../events/profile_user_event.dart';

part '../state/profile_user_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileInitial()) {
    on<FetchProfileUserShopEvent>(_ProfileUserEvent);
  }

  Future<FutureOr<void>> _ProfileUserEvent(
      FetchProfileUserShopEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ProfileLoading());
      DataResponse<dynamic> response = await ApiProvider().profileUser();

      if (response.hasOk) {
        Profile profile = Profile.fromMap(response.data);
        AppRepository().persistUser(profile);
        emit(ProfileSuccess(data: profile = Profile.fromMap(response.data)));
      } else {
        emit(
          ProfileFailed(
            message: response.statusMessage ?? "",
            code: response.statusCode ?? 500,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(ProfileFailed(message: "Échec du chargement du profil", code: 500));
    }
  }
}
