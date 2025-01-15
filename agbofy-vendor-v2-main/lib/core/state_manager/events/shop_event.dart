part of '../bloc/shop_bloc.dart';

abstract class ShopEvent extends Equatable {
  const ShopEvent();
}

class FetchProfileShopEvent extends ShopEvent {
  @override
  List<Object?> get props => [];
}
