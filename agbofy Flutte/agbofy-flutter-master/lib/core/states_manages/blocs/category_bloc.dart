import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:kabena/core/network_client/ApiProvider.dart';
import 'package:kabena/core/repositories/AppRepository.dart';
import 'package:kabena/models/DataResponse.dart';
import 'package:kabena/models/Category.dart';
import 'package:kabena/core/RestApiResponseCodes.dart';

part '../events/category_event.dart';

part '../states/category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryInitial()) {
    on<LoadCategoriesEvent>(_LoadCategoriesEvent);
  }

  Future<FutureOr<void>> _LoadCategoriesEvent(
      LoadCategoriesEvent event, Emitter<CategoryState> emit) async {
    try {
      emit(CategoryInitial());
      DataResponse<dynamic> response = await ApiProvider().getCategories();
      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        List<Category> _categories = [];
        _categories = (response.data as List)
            .map((e) => Category.fromJson(e))
            .toList(growable: false);

        AppRepository().categories = _categories;
        emit(CategoriesLoaded(_categories));
      } else {
        emit(CategoriesError(
            response.statusMessage ?? "Une erreur est survenue"));
      }
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }
}
