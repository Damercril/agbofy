part of '../bloc/forgot_password_bloc.dart';

@immutable
abstract class ForgotPasswordState {}

class ForgotPasswordInitial extends ForgotPasswordState {}

class ForgotPasswordLoading extends ForgotPasswordState {}

class RequestPasswordSuccess extends ForgotPasswordState {
  final String message;
  final String token;

  RequestPasswordSuccess({required this.message, required this.token});
}

class RequestPasswordError extends ForgotPasswordState {
  final String message;

  RequestPasswordError({required this.message});
}

class UpdatePasswordError extends ForgotPasswordState {
  final String message;

  UpdatePasswordError({required this.message});
}

class UpdatePasswordSuccess extends ForgotPasswordState {
  final String message;

  UpdatePasswordSuccess({required this.message});
}
