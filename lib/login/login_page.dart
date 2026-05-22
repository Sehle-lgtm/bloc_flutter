import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_cubit.dart';
import 'login_state.dart';

class LoginPage extends StatelessWidget {

  LoginPage({super.key});

  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (_) => LoginCubit(),

      child: BlocListener<LoginCubit, LoginState>(

        listener: (context, state) {

          // SIDE EFFECTS
          if (state is LoginSuccess) {

            Navigator.pushReplacementNamed(
              context,
              '/home',
            );

          } else if (state is LoginFailure) {

            ScaffoldMessenger.of(context)
                .showSnackBar(

              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },

        child: BlocBuilder<LoginCubit, LoginState>(

          builder: (context, state) {

            return Scaffold(
              appBar: AppBar(
                title: const Text('Login'),
              ),

              body: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: [

                    TextField(
                      controller: emailCtrl,

                      decoration: const InputDecoration(
                        labelText: 'Email',
                      ),
                    ),

                    TextField(
                      controller: passCtrl,
                      obscureText: true,

                      decoration: const InputDecoration(
                        labelText: 'Password',
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (state is LoginLoading)

                      const CircularProgressIndicator()

                    else

                      ElevatedButton(

                        onPressed: () {

                          context
                              .read<LoginCubit>()
                              .login(
                                emailCtrl.text,
                                passCtrl.text,
                              );
                        },

                        child: const Text(
                          'Se connecter',
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}