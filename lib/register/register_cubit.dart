import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState());

  void togglePassword() =>
      emit(state.copyWith(showPassword: !state.showPassword));

  void toggleConfirmPassword() =>
      emit(state.copyWith(showConfirmPassword: !state.showConfirmPassword));
}
