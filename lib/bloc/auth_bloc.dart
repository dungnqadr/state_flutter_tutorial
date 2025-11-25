import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<OnLoginButtonPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        final email = event.email;
        final password = event.password;

        if (email.isEmpty || password.isEmpty) {
          return emit(AuthFailure(errorMessage: "Email or password is empty"));
        }

        if (password.length < 6) {
          return emit(
            AuthFailure(errorMessage: "Password cannot be less than 6"),
          );
        }

        await Future.delayed(Duration(seconds: 1), () {
          return emit(AuthSuccess(userId: "$email - $password"));
        });
      } catch (e) {
        emit(AuthFailure(errorMessage: "${e.toString()}"));
      }
      ;
    });
  }
}
