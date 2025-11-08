import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../models/product_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<Product> _cartItems = [];

  CartBloc() : super(CartInitial()) {
    // Khi thêm sản phẩm
    on<AddToCart>((event, emit) {
      _cartItems.add(event.product);
      emit(_buildCartUpdated());
    });

    // Khi giảm số lượng (xóa 1 đơn vị)
    on<DecreaseQuantity>((event, emit) {
      final index = _cartItems.indexWhere((p) => p.id == event.product.id);
      if (index != -1) {
        _cartItems.removeAt(index);
        emit(_buildCartUpdated());
      }
    });

    // Xóa toàn bộ 1 sản phẩm
    on<RemoveFromCart>((event, emit) {
      _cartItems.removeWhere((p) => p.id == event.product.id);
      emit(_buildCartUpdated());
    });

    // Xóa toàn bộ giỏ hàng
    on<ClearCart>((event, emit) {
      _cartItems.clear();
      emit(_buildCartUpdated());
    });

    // Thanh toán
    on<Checkout>((event, emit) {
      emit(CheckoutSuccess());
      _cartItems.clear();
    });
  }

  /// Gom các sản phẩm trùng ID và tính số lượng
  CartUpdated _buildCartUpdated() {
    final Map<int, int> quantities = {};
    final Map<int, Product> uniqueProducts = {};

    for (final p in _cartItems) {
      quantities[p.id] = (quantities[p.id] ?? 0) + 1;
      uniqueProducts[p.id] = p;
    }

    return CartUpdated(
      uniqueProducts.values.toList(),
      quantities,
    );
  }
}
