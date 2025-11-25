import 'package:bloc_tutorial/bloc/auth_bloc.dart';
import 'package:bloc_tutorial/login_screen.dart';
import 'package:bloc_tutorial/widgets/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Use BlocBuilder to avoid recompose
    //final authState = context.watch<AuthBloc>().state as AuthSuccess;

    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthInitial) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return LoginScreen();
                },
              ),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          if (state is AuthInitial) {
            return Center(child: CircularProgressIndicator());
          }
          return Center(
            child: Column(
              children: [
                Text((state as AuthSuccess).userId),
                GradientButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(OnLogoutButtonPressed());
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
