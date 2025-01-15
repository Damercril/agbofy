import 'dart:async';

import 'package:agbofy_merchant_app/core/models/StatsShop.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../models/Order.dart';
import '../models/data_response.dart';
import '../network/api_provider.dart';
import '../params/UpdateStatusOrderParams.dart';

part 'order_event.dart';

part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<FetchListOrdersEvent>(_fetchListOrders);
    on<FetchOneOrderEvent>(_FetchOneOrderEvent);
    on<AssignDeliveryManEvent>(_AssignDeliveryManEvent);
    on<ChangerStatusOrderEvent>(_ChangerStatusOrderEvent);
    on<FetchStatsShop>(_FetchStatsShop);
  }

  Future<FutureOr<void>> _fetchListOrders(
      FetchListOrdersEvent event, Emitter<OrderState> emit) async {
    try {
      emit(OrderLoading());

      DataResponse<dynamic> response = await ApiProvider().getOrdersShop();

      if (response.hasOk) {
        List<Order> items = (response.data['items'] ?? List)
            .map<Order>((e) => Order.fromMap(e))
            .toList();
        emit(ListOrdersLoaded(orders: items));
      } else {
        emit(ListOrdersLoaded(orders: []));
      }
    } catch (e) {
      emit(ListOrdersLoaded(orders: []));
    }
  }

  Future<FutureOr<void>> _FetchOneOrderEvent(
      FetchOneOrderEvent event, Emitter<OrderState> emit) async {
    try {
      emit(OrderLoading());

      DataResponse<dynamic> response =
          await ApiProvider().getOneOrderShop(id: event.id);

      if (response.hasOk) {
        emit(OneOrderLoaded(data: Order.fromMap(response.data)));
      } else {
        emit(
          OneOrderError(
            message: response.statusMessage ?? "Erreur lors de la récuparation",
          ),
        );
      }
    } catch (e) {
      emit(
        OneOrderError(message: "Une erreur est survenue"),
      );
    }
  }

  FutureOr<void> _AssignDeliveryManEvent(
      AssignDeliveryManEvent event, Emitter<OrderState> emit) async {
    try {
      emit(OrderLoading());
      dynamic data = {
        "deliveryManId": event.deliveryManId,
        "deliveryDate": event.deliveryDate
      };
      DataResponse<dynamic> response =
          await ApiProvider().assignDeliveryMan(id: event.orderId, data: data);

      if (!response.hasErrorStatusCode) {
        emit(AssignDeliveryManSuccess(message: "Assignation reussie"));
      } else {
        emit(
          AssignDeliveryManError(
            message: response.statusMessage ?? "Erreur lors de l'assignation",
          ),
        );
      }
    } catch (e) {
      emit(
        AssignDeliveryManError(message: "Une erreur est survenue"),
      );
    }
  }

  FutureOr<void> _ChangerStatusOrderEvent(
      ChangerStatusOrderEvent event, Emitter<OrderState> emit) async {
    try {
      emit(OrderLoading());

      DataResponse<dynamic> response = await ApiProvider().changeStatusOrder(
        id: event.data.orderId,
        data: event.data.toJson(),
      );

      if (!response.hasErrorStatusCode) {
        emit(ChangerStatusSuccess(message: "Statut changer avec succès"));
      } else {
        emit(
          ChangerStatusError(
            message:
                response.statusMessage ?? "Erreur lors du changement de statut",
          ),
        );
      }
    } catch (e) {
      emit(
        AssignDeliveryManError(message: "Une erreur est survenue"),
      );
    }
  }

  Future<FutureOr<void>> _FetchStatsShop(
      FetchStatsShop event, Emitter<OrderState> emit) async {
    try {
      emit(StatsShopLoading());

      DataResponse<dynamic> response = await ApiProvider().getStatsShop();

      if (!response.hasErrorStatusCode) {
        emit(StatsShopSuccess(data: StatsShop.fromMap(response.data)));
      } else {
        emit(
          StatsShopError(
            message:
                response.statusMessage ?? "Erreur lors du chargement des stats",
          ),
        );
      }
    } catch (e) {
      emit(
        StatsShopError(message: "Une erreur est survenue"),
      );
    }
  }
}
