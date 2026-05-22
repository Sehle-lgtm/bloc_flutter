
abstract class CartState {}

class CartInitial extends CartState {
  final double total;
  CartInitial(this.total);
}
class CartLoading extends CartState {}
class CartSuccess extends CartState {}
class CartError extends CartState {
  final String message;
  CartError(this.message);
}
