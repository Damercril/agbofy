part of '../bloc/profile_user_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
}

class FetchProfileUserShopEvent extends ProfileEvent {
  @override
  List<Object> get props => [];
}
