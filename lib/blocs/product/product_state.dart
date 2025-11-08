// lib/blocs/product/product_state.dart
import 'package:equatable/equatable.dart';
import '../../models/product_model.dart';

abstract class ProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  final String selectedCategory;

  ProductLoaded({required this.products, required this.selectedCategory});

  @override
  List<Object?> get props => [products, selectedCategory];
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
