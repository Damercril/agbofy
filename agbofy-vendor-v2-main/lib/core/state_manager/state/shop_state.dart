part of '../bloc/shop_bloc.dart';

abstract class ShopState extends Equatable {
  const ShopState();
}

class ShopInitial extends ShopState {
  @override
  List<Object> get props => [];
}

class ProfileShopLoading extends ShopState {
  @override
  List<Object> get props => [];
}
class ProfileShopLoaded extends ShopState {
  final Shop data;

  const ProfileShopLoaded({required this.data});

  @override
  List<Object> get props => [];
}

class ProfileShopError extends ShopState {
  final String message;
  final int? statusCode;

  const ProfileShopError({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode ?? 0];
}
