part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class OnLoginButtonPressed extends AuthEvent {
  final String email;
  final String password;

  OnLoginButtonPressed({required this.email, required this.password});
}

class OnLogoutButtonPressed extends AuthEvent {}
