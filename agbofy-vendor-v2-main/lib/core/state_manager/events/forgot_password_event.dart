part of '../bloc/forgot_password_bloc.dart';

@immutable
abstract class ForgotPasswordEvent {}

class RequestPasswordEvent extends ForgotPasswordEvent {
  final String login;

  RequestPasswordEvent({required this.login});
}

class UpdatePasswordEvent extends ForgotPasswordEvent {
  final UpdatePasswordParams data;

  UpdatePasswordEvent({required this.data});
}
