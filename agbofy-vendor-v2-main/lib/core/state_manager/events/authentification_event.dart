part of '../bloc/authentification_bloc.dart';

abstract class AuthentificationEvent extends Equatable {
  const AuthentificationEvent();
}

class SubmitRegisterShopEvent extends AuthentificationEvent {
  final String name;
  final String email;
  final String password;
  final String phone;

  const SubmitRegisterShopEvent( 
      {required this.name,
      required this.email,
      required this.password,
      required this.phone});

  @override
  List<Object> get props => [name, email, password, phone];
}

class SubmitLoginShopEvent extends AuthentificationEvent {
  final String login;
  final String password;
  final bool rememberMe;

  const SubmitLoginShopEvent({
    required this.login,
    required this.password,
    required this.rememberMe,
  });

  @override
  List<Object> get props => [login, password, rememberMe];
}
