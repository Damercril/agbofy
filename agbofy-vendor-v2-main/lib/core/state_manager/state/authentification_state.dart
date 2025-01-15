part of '../bloc/authentification_bloc.dart';

abstract class AuthentificationState extends Equatable {
  const AuthentificationState();
}

class AuthentificationInitial extends AuthentificationState {
  @override
  List<Object> get props => [];
}

class AuthLoading extends AuthentificationState {
  @override
  List<Object> get props => [];
}

class RegisterSuccess extends AuthentificationState {
  final String token;

  const RegisterSuccess({required this.token});

  @override
  List<Object> get props => [token];
}

class RegisterFailed extends AuthentificationState {
  final String message;
  final int code;

  const RegisterFailed({required this.message, required this.code});

  @override
  List<Object> get props => [message, code];
}

//

class LoginSuccess extends AuthentificationState {
  final dynamic data;

  const LoginSuccess({required this.data}); 

  @override
  List<Object> get props => [data];
}

class LoginFailed extends AuthentificationState {
  final String message;
  final int code;

  const LoginFailed({required this.message, required this.code});

  @override
  List<Object> get props => [message, code];
}
