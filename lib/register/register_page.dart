import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'register_cubit.dart';
import 'register_state.dart';

class RegisterPage extends StatelessWidget {

  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Inscription'),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              // Password
              BlocSelector<RegisterCubit, RegisterState, bool>(
                selector: (state) => state.showPassword,

                builder: (context, showPassword) {

                  print('Password rebuilt');

                  return TextField(
                    obscureText: !showPassword,

                    decoration: InputDecoration(
                      labelText: 'Password',

                      suffixIcon: IconButton(
                        icon: Icon(
                          showPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),

                        onPressed: () {
                          context
                              .read<RegisterCubit>()
                              .togglePassword();
                        },
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // Confirm Password
              BlocSelector<RegisterCubit, RegisterState, bool>(
                selector: (state) =>
                    state.showConfirmPassword,

                builder: (context, showConfirmPassword) {

                  print('ConfirmPassword rebuilt');

                  return TextField(
                    obscureText: !showConfirmPassword,

                    decoration: InputDecoration(
                      labelText: 'Confirm Password',

                      suffixIcon: IconButton(
                        icon: Icon(
                          showConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),

                        onPressed: () {
                          context
                              .read<RegisterCubit>()
                              .toggleConfirmPassword();
                        },
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}