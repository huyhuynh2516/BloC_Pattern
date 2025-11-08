import 'package:equatable/equatable.dart';
import '../../models/product_model.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<Product> items; // các sản phẩm unique
  final Map<int, int> quantities; // id → số lượng

  CartUpdated(this.items, this.quantities);

  double get totalPrice {
    double sum = 0;
    for (final p in items) {
      sum += p.price * (quantities[p.id] ?? 1);
    }
    return sum;
  }

  @override
  List<Object?> get props => [items, quantities];
}

class CheckoutSuccess extends CartState {}
