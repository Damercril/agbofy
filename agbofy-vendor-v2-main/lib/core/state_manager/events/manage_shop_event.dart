part of '../bloc/manage_shop_bloc.dart';

abstract class ManageShopEvent extends Equatable {
  const ManageShopEvent();
}

class FetchListShopEvent extends ManageShopEvent {
  const FetchListShopEvent();

  @override
  List<Object?> get props => [];
}

class FetchShopProfileEvent extends ManageShopEvent {
  const FetchShopProfileEvent();

  @override
  List<Object?> get props => [];
}

class DeleteShopEvent extends ManageShopEvent {
  final String id;

  const DeleteShopEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

class SelectShopEvent extends ManageShopEvent {
  final String id;

  const SelectShopEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

class CreateShopEvent extends ManageShopEvent {
  CreateShopParams data;

  CreateShopEvent({required this.data});

  @override
  List<Object?> get props => [data];
}

class UpdateShopEvent extends ManageShopEvent {
  CreateShopParams data;
  String id;

  UpdateShopEvent({required this.data, required this.id});

  @override
  List<Object?> get props => [data];
}
