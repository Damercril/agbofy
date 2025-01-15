part of '../bloc/category_bloc.dart';

@immutable
abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

//
class CategoriesLoaded extends CategoryState { 
  final List<Category> data;

  CategoriesLoaded({required this.data});
}

class DropdownCategoriesLoaded extends CategoryState {
  final List<Category> data;

  DropdownCategoriesLoaded({required this.data});
}

class CategoriesError extends CategoryState {
  final String message;

  CategoriesError({required this.message});
}

//
class CreateCategoryError extends CategoryState {
  final String message;

  CreateCategoryError({required this.message});
}

class CreateCategorySuccess extends CategoryState {
  final dynamic data;
  final String message;

  CreateCategorySuccess({required this.data, required this.message});
}

//
class UpdateCategoryError extends CategoryState {
  final String message;

  UpdateCategoryError({required this.message});
}

class UpdateCategorySuccess extends CategoryState {
  final dynamic data;

  UpdateCategorySuccess({required this.data});
}

//
class DeleteCategoryError extends CategoryState {
  final String message;

  DeleteCategoryError({required this.message});
}

class DeleteCategorySuccess extends CategoryState {
  final dynamic data;

  DeleteCategorySuccess({required this.data});
}
