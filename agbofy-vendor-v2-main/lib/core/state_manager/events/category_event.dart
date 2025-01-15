part of '../bloc/category_bloc.dart';

@immutable
abstract class CategoryEvent {}

class FetchCategoriesEvent extends CategoryEvent { 


}
class FetchDropdownCategoriesEvent extends CategoryEvent {} 

class FetchOneCategoryEvent extends CategoryEvent {
  final String id;

  FetchOneCategoryEvent({required this.id});
}

class SubmitCreateCategoryEvent extends CategoryEvent {
  final CreateCategoryParams data;

  SubmitCreateCategoryEvent({required this.data});
}

class SubmitUpdateCategoryEvent extends CategoryEvent {
  final String id;
  final UpdateCategoryParams data;

  SubmitUpdateCategoryEvent({required this.id, required this.data});
}

class SubmitDeleteCategoryEvent extends CategoryEvent {
  final String id;

  SubmitDeleteCategoryEvent({required this.id});
}
