class OrderState {
  final List<MenuModel> cart;
  final int total;
  final int discount;
  final int grandTotal;

  OrderState({
    this.cart = const [],
    this.total = 0,
    this.discount = 0,
    this.grandTotal = 0,
  });

  OrderState copyWith({
    List<MenuModel>? cart,
    int? total,
    int? discount,
    int? grandTotal,
  }) {
    return OrderState(
      cart: cart ?? this.cart,
      total: total ?? this.total,
      discount: discount ?? this.discount,
      grandTotal: grandTotal ?? this.grandTotal,
    );
  }
}
