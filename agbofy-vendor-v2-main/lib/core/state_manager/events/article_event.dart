part of '../bloc/article_bloc.dart';

@immutable
abstract class ArticleEvent {}

class FetchOneArticleEvent extends ArticleEvent {
  final String id;

  FetchOneArticleEvent({required this.id});
}

class FetchListArticlesEvent extends ArticleEvent {
  final String? filter;

  FetchListArticlesEvent({required this.filter});
}

class SubmitCreateArticleEvent extends ArticleEvent {
  final CreateArticleParams data;

  SubmitCreateArticleEvent({required this.data});
}

class SubmitUpdateArticleEvent extends ArticleEvent {
  final String id;
  final UpdateArticleParams data;

  SubmitUpdateArticleEvent({required this.id, required this.data});
}

class SubmitDeleteArticleEvent extends ArticleEvent {
  final String id;

  SubmitDeleteArticleEvent({required this.id});
}
