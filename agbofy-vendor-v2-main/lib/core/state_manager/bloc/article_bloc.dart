import 'dart:async';

import 'package:agbofy_merchant_app/core/models/Article.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/data_response.dart';
import '../../network/api_provider.dart';
import '../../params/CreateArticleParams.dart';
import '../../params/UpdateArticleParams.dart';

part '../events/article_event.dart';

part '../state/article_state.dart';

class ArticleBloc extends Bloc<ArticleEvent, ArticleState> {
  ArticleBloc() : super(ArticleInitial()) {
    on<SubmitCreateArticleEvent>(_SubmitCreateArticleEvent);
    on<FetchListArticlesEvent>(_FetchListArticlesEvent);
    on<FetchOneArticleEvent>(_FetchOneArticleEvent);
    on<SubmitDeleteArticleEvent>(_SubmitDeleteArticleEvent);
  }

  Future<FutureOr<void>> _SubmitCreateArticleEvent(
      SubmitCreateArticleEvent event, Emitter<ArticleState> emit) async {
    try {
      emit(ArticleLoading());

      print('event.data.toMap() ${event.data.toMap()}');
      DataResponse<dynamic> response =
          await ApiProvider().createArticle(event.data.toMultipart());

      if (!response.hasErrorStatusCode) {
        emit(CreateArticleSuccess(
          message: response.statusMessage ?? 'Sauvegarde reussite',
        ));
      } else {
        emit(
          CreateArticleError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la sauvegarde",
          ),
        );
      }
    } catch (e) {
      emit(CreateArticleError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _FetchListArticlesEvent(
      FetchListArticlesEvent event, Emitter<ArticleState> emit) async {
    try {
      emit(ArticleLoading());

      DataResponse<dynamic> response =
          await ApiProvider().getArticles(query: event.filter ?? "");

      if (response.hasOk) {
        List<Article> items = (response.data['items'] ?? List)
            .map<Article>((e) => Article.fromMap(e))
            .toList();
        emit(ArticlesLoaded(data: items));
      } else {
        emit(
          ArticleError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la récuparation",
          ),
        );
      }
    } catch (e) {
      emit(ArticleError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _FetchOneArticleEvent(
      FetchOneArticleEvent event, Emitter<ArticleState> emit) async {
    try {
      emit(ArticleLoading());

      DataResponse<dynamic> response =
          await ApiProvider().getOneArticle(id: event.id);

      if (response.hasOk) {
        emit(ArticleLoadedSuccess(data: Article.fromMap(response.data)));
      } else {
        emit(
          ArticleError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la récuperation",
          ),
        );
      }
    } catch (e) {
      emit(ArticleError(message: "Une erreur est survenue"));
    }
  }

  Future<FutureOr<void>> _SubmitDeleteArticleEvent(
      SubmitDeleteArticleEvent event, Emitter<ArticleState> emit) async {
    try {
      emit(ArticleLoading());

      DataResponse<dynamic> response =
          await ApiProvider().deleteArticle(id: event.id);

      if (!response.hasErrorStatusCode) {
        emit(DeleteArticleSuccess(message: "Article supprimé"));
      } else {
        emit(
          DeleteArticleError(
            message: response.data ??
                response.statusMessage ??
                "Erreur lors de la suprression",
          ),
        );
      }
    } catch (e) {
      emit(DeleteArticleError(message: "Une erreur est survenue"));
    }
  }
}
