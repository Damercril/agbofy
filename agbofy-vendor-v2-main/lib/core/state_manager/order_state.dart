part of 'order_bloc.dart';

@immutable
abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class ListOrdersLoaded extends OrderState {
  final List<Order> orders;

  ListOrdersLoaded({required this.orders});
}

class OneOrderLoaded extends OrderState {
  final Order data;

  OneOrderLoaded({required this.data});
}

class OneOrderError extends OrderState {
  final String message;

  OneOrderError({required this.message});
}

class AssignDeliveryManError extends OrderState {
  final String message;

  AssignDeliveryManError({required this.message});
}

class AssignDeliveryManSuccess extends OrderState {
  final String message;

  AssignDeliveryManSuccess({required this.message});
}

class ChangerStatusSuccess extends OrderState {
  final String message;

  ChangerStatusSuccess({required this.message});
}

class ChangerStatusError extends OrderState {
  final String message;

  ChangerStatusError({required this.message});
}



class StatsShopSuccess extends OrderState {
  final StatsShop data;

  StatsShopSuccess({required this.data});
}

class StatsShopError extends OrderState {
  final String message;

  StatsShopError({required this.message});
}

class StatsShopLoading extends OrderState {}
