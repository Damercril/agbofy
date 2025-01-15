part of '../bloc/profile_user_bloc.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();
}

class ProfileInitial extends ProfileState {
  @override
  List<Object> get props => [];
}

class ProfileLoading extends ProfileState {
  @override
  List<Object> get props => [];
}

class ProfileFailed extends ProfileState {
  final String message;
  final int code;

  ProfileFailed({required this.message, required this.code});

  @override
  List<Object> get props => [message, code];
}

class ProfileSuccess extends ProfileState {
  final Profile data;

  const ProfileSuccess({required this.data});

  @override
  List<Object> get props => [data];
}
