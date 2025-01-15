part of '../bloc/delivery_man_bloc.dart';

@immutable
abstract class DeliveryManState {}

class DeliveryManInitial extends DeliveryManState {}

class DeliveryManLoading extends DeliveryManState {}

class DeliveryManSuccess extends DeliveryManState {
  final String message;

  DeliveryManSuccess({required this.message});
}

class DeliveryManError extends DeliveryManState {
  final String message;

  DeliveryManError({required this.message});
}

class ListDeliveryManLoaded extends DeliveryManState {
  final List<DeliveryMan> data;

  ListDeliveryManLoaded({required this.data});
}

class DeliveryManDeleted extends DeliveryManState {
  final String message;

  DeliveryManDeleted({required this.message});
}

class OneDeliveryManLoaded extends DeliveryManState {
  final DeliveryMan data;

  OneDeliveryManLoaded({required this.data});
}

class UpdateDeliveryManSuccess extends DeliveryManState {
  final String message;

  UpdateDeliveryManSuccess({required this.message});
}
