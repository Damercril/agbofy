import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/DeliveryMan.dart';
import '../../models/data_response.dart';
import '../../network/api_provider.dart';
import '../../params/CreateDeliveryManParams.dart';

part '../events/delivery_man_event.dart';

part '../state/delivery_man_state.dart';

class DeliveryManBloc extends Bloc<DeliveryManEvent, DeliveryManState> {
  DeliveryManBloc() : super(DeliveryManInitial()) {
    on<SubmitCreateDeliveryManEvent>(_SubmitCreateDeliveryManEvent);
    on<FetchListDeliveryManEvent>(_FetchListDeliveryManEvent);
    on<SubmitDeletedDeliveryManEvent>(_SubmitDeletedDeliveryManEvent);
    on<FetchOneDeliveryManEvent>(_FetchOneDeliveryManEvent);
    on<UpdateDeliveryManEvent>(_UpdateDeliveryManEvent);
  }

  Future<FutureOr<void>> _SubmitCreateDeliveryManEvent(
      SubmitCreateDeliveryManEvent event,
      Emitter<DeliveryManState> emit) async {
    try {
      emit(DeliveryManLoading());

      print('event.data.toMap() ${event.data.toMap()}');
      DataResponse<dynamic> response =
          await ApiProvider().createDeliveryMan(event.data.toMultipart());

      if (!response.hasErrorStatusCode) {
        emit(DeliveryManSuccess(
          message: response.statusMessage ?? 'Sauvegarde reussite',
        ));
      } else {
        emit(
          DeliveryManError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la sauvegarde",
          ),
        );
      }
    } catch (e) {
      emit(DeliveryManError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _FetchListDeliveryManEvent(
      FetchListDeliveryManEvent event, Emitter<DeliveryManState> emit) async {
    try {
      emit(DeliveryManLoading());

      DataResponse<dynamic> response = await ApiProvider().getDeliveryMan();

      if (response.hasOk) {
        List<DeliveryMan> items = (response.data['items'] ?? List)
            .map<DeliveryMan>((e) => DeliveryMan.fromMap(e))
            .toList();
        emit(ListDeliveryManLoaded(data: items));
      } else {
        emit(
          DeliveryManError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la récuparation",
          ),
        );
      }
    } catch (e) {
      emit(DeliveryManError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _SubmitDeletedDeliveryManEvent(
      SubmitDeletedDeliveryManEvent event,
      Emitter<DeliveryManState> emit) async {
    try {
      emit(DeliveryManLoading());

      DataResponse<dynamic> response =
          await ApiProvider().deleteDeleted(id: event.id);

      if (!response.hasErrorStatusCode) {
        emit(DeliveryManDeleted(message: "Livreur supprimé"));
      } else {
        emit(
          DeliveryManError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la suprression",
          ),
        );
      }
    } catch (e) {
      emit(DeliveryManError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _FetchOneDeliveryManEvent(
      FetchOneDeliveryManEvent event, Emitter<DeliveryManState> emit) async {
    try {
      emit(DeliveryManLoading());

      DataResponse<dynamic> response =
          await ApiProvider().getOneDeliveryMan(id: event.id);

      if (response.hasOk) {
        emit(OneDeliveryManLoaded(data: DeliveryMan.fromMap(response.data)));
      } else {
        emit(
          DeliveryManError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la récuperation",
          ),
        );
      }
    } catch (e) {
      emit(DeliveryManError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _UpdateDeliveryManEvent(
      event, Emitter<DeliveryManState> emit) async {
    try {
      emit(DeliveryManLoading());

      print('event.data.toMap() ${event.data.toMap()}');
      DataResponse<dynamic> response = await ApiProvider()
          .updateDeliveryMan(event.data.toMultipart(), event.id);

      if (!response.hasErrorStatusCode) {
        emit(UpdateDeliveryManSuccess(
          message: response.statusMessage ?? 'Mise à jour reussite',
        ));
      } else {
        emit(
          DeliveryManError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la mise à jour",
          ),
        );
      }
    } catch (e) {
      emit(DeliveryManError(message: "Une erreur est survenue"));
    }
  }
}
