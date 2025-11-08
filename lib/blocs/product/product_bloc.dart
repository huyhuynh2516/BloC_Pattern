// lib/blocs/product/product_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../../repositories/product_repository.dart';
import '../../models/product_model.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;
  List<Product> allProducts = [];
  ProductBloc(this.repository) : super(ProductLoading()) {
    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        allProducts = await repository.fetchProducts();
        emit(ProductLoaded(products: allProducts, selectedCategory: 'All'));
      } catch (e) {
        emit(ProductError('Failed to load products'));
      }
    });

    on<FilterProducts>((event, emit) {
      final filtered = event.category.toLowerCase() == 'all'
          ? allProducts
          : allProducts.where((p) => p.category.toLowerCase() == event.category.toLowerCase()).toList();
      emit(ProductLoaded(products: filtered, selectedCategory: event.category));
    });
  }
}
