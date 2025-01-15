part of '../bloc/delivery_man_bloc.dart';

@immutable
abstract class DeliveryManEvent {}

class SubmitCreateDeliveryManEvent extends DeliveryManEvent {
  final CreateDeliveryManParams data;

  SubmitCreateDeliveryManEvent({required this.data});
}


class UpdateDeliveryManEvent extends DeliveryManEvent {
  final CreateDeliveryManParams data;
  final String id;

  UpdateDeliveryManEvent({required this.data, required this.id});

}

class FetchListDeliveryManEvent extends DeliveryManEvent {}

class SubmitDeletedDeliveryManEvent extends DeliveryManEvent {
  final String id;

  SubmitDeletedDeliveryManEvent({required this.id});
}

class FetchOneDeliveryManEvent extends DeliveryManEvent {
  final String id;

  FetchOneDeliveryManEvent({required this.id});
}
