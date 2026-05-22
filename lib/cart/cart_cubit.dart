import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {

  CartCubit()
      : super(CartInitial(49.99));

  Future<void> commander() async {

    emit(CartLoading());

    await Future.delayed(
      const Duration(seconds: 2),
    );

    // Simulation succès / erreur
    if (DateTime.now().second % 2 == 0) {

      emit(CartSuccess());

    } else {

      emit(
        CartError(
          'Paiement refusé',
        ),
      );
    }
  }
}