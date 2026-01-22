import 'package:flutter_bloc/flutter_bloc.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderState());

  void addToCart(MenuModel item) {
    final updatedCart = [...state.cart, item];
    _calculate(updatedCart);
  }

  void removeFromCart(MenuModel item) {
    final updatedCart = List<MenuModel>.from(state.cart)..remove(item);
    _calculate(updatedCart);
  }

  void applyDiscount(int percent) {
    final discountValue = (state.total * percent ~/ 100);
    emit(state.copyWith(
      discount: discountValue,
      grandTotal: state.total - discountValue,
    ));
  }

  void _calculate(List<MenuModel> cart) {
    final total = cart.fold(0, (sum, item) => sum + item.price);
    final grand = total - state.discount;

    emit(state.copyWith(
      cart: cart,
      total: total,
      grandTotal: grand,
    ));
  }
}
