part of 'order_bloc.dart';

@immutable
abstract class OrderEvent {}

class FetchListOrdersEvent extends OrderEvent {}

class FetchOneOrderEvent extends OrderEvent {
  final String id;

  FetchOneOrderEvent({required this.id});
}

class AssignDeliveryManEvent extends OrderEvent {
  final String orderId;
  final String deliveryManId;
  final String deliveryDate;

  AssignDeliveryManEvent({
    required this.orderId,
    required this.deliveryManId,
    required this.deliveryDate,
  });
}

class ChangerStatusOrderEvent extends OrderEvent {
  final UpdateStatusOrderParams data;

  ChangerStatusOrderEvent({required this.data});
}

class FetchStatsShop extends OrderEvent {}
