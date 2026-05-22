import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_cubit.dart';
import 'cart_state.dart';

class CartPage extends StatelessWidget {

  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartCubit(),
      child: BlocConsumer<CartCubit, CartState>(

        // SIDE EFFECTS
        listener: (context, state) {
          if (state is CartSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Commande réussie !'), backgroundColor: Colors.green),
            );
            Navigator.pushReplacementNamed(context, '/confirmation');
          } else if (state is CartError) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text('Erreur'),
                content: Text(state.message),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))
                ],
              ),
            );
          }
        },

        // UI
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: Text('Mon Panier')),
            body: Column(
              children: [
                // Liste de produits (simulée)
                ListTile(title: Text('Produit 1'), trailing: Text('19.99€')),
                ListTile(title: Text('Produit 2'), trailing: Text('30.00€')),
                Divider(),

                if (state is CartLoading)
                  CircularProgressIndicator()
                else if (state is CartInitial)
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(children: [
                      Text('Total : ${state.total}€', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => context.read<CartCubit>().commander(),
                        child: Text('Commander'),
                      ),
                    ]),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
