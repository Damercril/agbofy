import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:kabena/core/RestApiResponseCodes.dart';
import 'package:kabena/core/repositories/AppRepository.dart';
import 'package:kabena/models/DataResponse.dart';
import 'package:kabena/core/network_client/ApiProvider.dart';

part '../events/profile_event.dart';

part '../states/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileInitial()) {
    on<LoadProfileDataEvent>(_LoadProfileDataEvent);
  }

  Future<FutureOr<void>> _LoadProfileDataEvent(
      LoadProfileDataEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());

    try {
      DataResponse response = await ApiProvider().getProfileData();
      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        await AppRepository().persistUser(response.data);
        emit(ProfileSuccess(profile: response.data));
      } else {
        emit(
          ProfileError(
            error: response.statusMessage ?? "Une erreur est survenue",
          ),
        );
      }
    } catch (e) {

      AppRepository().logOut();
      emit(
        ProfileError(
          error: "Une erreur est survenue, veuillez réessayer plus tard",
        ),
      );
    }
  }
}
