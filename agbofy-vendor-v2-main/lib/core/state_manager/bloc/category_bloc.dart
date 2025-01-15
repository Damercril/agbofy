import 'dart:async';

import 'package:bloc/bloc.dart' show Bloc, Emitter;
import "package:flutter/foundation.dart" show immutable;

import '../../models/Category.dart';
import '../../models/data_response.dart';
import '../../network/api_provider.dart';
import '../../params/CreateCategoryParams.dart';
import '../../params/UpdateCategoryParams.dart';

part '../events/category_event.dart';

part '../state/category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> { 
  CategoryBloc() : super(CategoryInitial()) {
    on<SubmitCreateCategoryEvent>(_CreateCategoryEvent);
    on<FetchCategoriesEvent>(_FetchCategoriesEvent);
    on<FetchDropdownCategoriesEvent>(_DropdownCategoriesEvent);
  }

  Future<FutureOr<void>> _CreateCategoryEvent(
      SubmitCreateCategoryEvent event, Emitter<CategoryState> emit) async {
    try {
      emit(CategoryLoading());

      print('event.data.toMap() ${event.data.toMap()}');
      DataResponse<dynamic> response =
          await ApiProvider().createCategory(event.data.toMultipart());

      if (!response.hasErrorStatusCode) {
        emit(CreateCategorySuccess(
            data: response.data ?? response.statusMessage ?? "",
            message: 'Sauvegarde reussite'));
      } else {
        emit(
          CreateCategoryError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la sauvegarde",
          ),
        );
      }
    } catch (e) {
      emit(CreateCategoryError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _FetchCategoriesEvent(
      FetchCategoriesEvent event, Emitter<CategoryState> emit) async {
    try {
      emit(CategoryLoading());

      DataResponse<dynamic> response = await ApiProvider().getCategories(); 

      if (response.hasOk) {
        List<Category> items = (response.data['items'] ?? List)
            .map<Category>((e) => Category.fromMap(e))
            .toList();
        emit(CategoriesLoaded(data: items));
      } else {
        emit(
          CreateCategoryError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la sauvegarde",
          ),
        );
      }
    } catch (e) {
      emit(CreateCategoryError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _DropdownCategoriesEvent(
      FetchDropdownCategoriesEvent event, Emitter<CategoryState> emit) async {
    try {
      emit(CategoryLoading());

      DataResponse<dynamic> response = await ApiProvider().getCategories();

      if (response.hasOk) {
        List<Category> items = (response.data['items'] ?? List)
            .map<Category>((e) => Category.fromMap(e))
            .toList();
        emit(DropdownCategoriesLoaded(data: items));
      } else {
        emit(DropdownCategoriesLoaded(data: []));
      }
    } catch (e) {
      emit(DropdownCategoriesLoaded(data: []));
    }
  }
}
