part of '../bloc/logout_shop_bloc.dart';

@immutable
abstract class LogoutShopState {}

class LogoutShopInitial extends LogoutShopState {}

class LogoutShopLoading extends LogoutShopState {}

class LogoutShopSuccess extends LogoutShopState {
  final String token;

  LogoutShopSuccess({required this.token});
}

class LogoutShopError extends LogoutShopState {
  final String message;

  LogoutShopError({required this.message});
}
