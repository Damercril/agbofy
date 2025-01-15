part of '../bloc/article_bloc.dart';

@immutable
abstract class ArticleState {}

class ArticleInitial extends ArticleState {}
class ArticleLoading extends ArticleState {}
class ArticleError extends ArticleState {

  final String message;

  ArticleError({required this.message});
}

//
class ArticlesLoaded extends ArticleState {
  final List<Article> data;
  ArticlesLoaded({required this.data});
}

//
class CreateArticleError extends ArticleState {
  final String message;

  CreateArticleError({required this.message});
}

class CreateArticleSuccess extends ArticleState {
  final String message;

  CreateArticleSuccess({required this.message});
}

//
class UpdateArticleError extends ArticleState {
  final String message;

  UpdateArticleError({required this.message});
}

class UpdateArticleSuccess extends ArticleState {
  final dynamic data;

  UpdateArticleSuccess({required this.data});
}

//
class DeleteArticleError extends ArticleState {
  final String message;

  DeleteArticleError({required this.message});
}

class DeleteArticleSuccess extends ArticleState {
  final String message;

  DeleteArticleSuccess({required this.message});
}

class ArticleLoadedSuccess extends ArticleState {
  final Article data;

  ArticleLoadedSuccess({required this.data});
}


