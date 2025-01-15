part of '../bloc/manage_shop_bloc.dart';

abstract class ManageShopState extends Equatable {
  const ManageShopState();
}

class ManageShopInitial extends ManageShopState {
  @override
  List<Object> get props => [];
}

class ShopLoading extends ManageShopState {
  @override
  List<Object> get props => [];
}


class ListShopLoading extends ManageShopState {
  @override
  List<Object> get props => [];
}

class CreateShopLoading extends ManageShopState {
  @override
  List<Object> get props => [];
}

class ListShopLoaded extends ManageShopState {
  final List<Shop> data;

  const ListShopLoaded({required this.data});

  @override
  List<Object> get props => [data];
}

class ListShopError extends ManageShopState {
  final String message;
  final int statusCode;

  const ListShopError({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}

//

class DeleteShopLoading extends ManageShopState {
  @override
  List<Object> get props => [];
}

class DeleteShopSuccess extends ManageShopState {
  final String message;
  final int statusCode;

  const DeleteShopSuccess({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}

class DeleteShopError extends ManageShopState {
  final String message;
  final int statusCode;

  const DeleteShopError({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}

//

class SelectShopLoading extends ManageShopState {
  @override
  List<Object> get props => [];
}

class SelectShopSuccess extends ManageShopState {
  final String message;
  final int statusCode;

  const SelectShopSuccess({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}

class SelectShopError extends ManageShopState {
  final String message;
  final int statusCode;

  const SelectShopError({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}

//
class CreateShopError extends ManageShopState {
  final String message;
  final int statusCode;

  const CreateShopError({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}

class CreateShopSuccess extends ManageShopState {
  String message;

  CreateShopSuccess({required this.message});

  @override
  List<Object> get props => [message];
}


//

class ProfileShopLoading extends ManageShopState {
  @override
  List<Object> get props => [];
}

class ProfileShopSuccess extends ManageShopState {
  final Shop data;

  ProfileShopSuccess({required this.data});

  @override
  List<Object> get props => [data];
}

class UpdateShopSuccess extends ManageShopState {
  String message;

  UpdateShopSuccess({required this.message});

  @override
  List<Object> get props => [message];
}