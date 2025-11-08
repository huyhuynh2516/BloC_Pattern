import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/product/product_bloc.dart';
import '../blocs/product/product_state.dart';
import '../blocs/product/product_event.dart';
import '../screens/cart_screen.dart';
import '../widgets/product_card.dart';
import '../../repositories/product_repository.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final repository = ProductRepository();
    context.read<ProductBloc>().add(LoadProducts());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0F7FA), Color(0xFFFFFDE7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // --- Custom AppBar ---
            Container(
              padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.blue.shade700, Colors.blue.shade400]),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 10, offset: const Offset(0, 5)),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tạp Hóa Huy Quý',
                    style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      // --- Filter Icon ---
                      BlocBuilder<ProductBloc, ProductState>(
                        builder: (context, state) {
                          String selected = 'All';

                          // Lấy danh sách categories từ allProducts
                          final bloc = context.read<ProductBloc>();
                          List<String> categories = ['All'];
                          if (bloc.allProducts.isNotEmpty) {
                            final uniqueCategories = bloc.allProducts
                                .map((p) => p.category)
                                .toSet()
                                .toList();
                            categories.addAll(uniqueCategories);
                          }

                          if (state is ProductLoaded) selected = state.selectedCategory;

                          return PopupMenuButton<String>(
                            icon: const Icon(Icons.filter_list, color: Colors.white),
                            onSelected: (category) {
                              context.read<ProductBloc>().add(FilterProducts(category: category));
                            },
                            itemBuilder: (_) {
                              return categories.map((category) {
                                return PopupMenuItem<String>(
                                  value: category,
                                  child: Row(
                                    children: [
                                      if (category == selected)
                                        const Icon(Icons.check, color: Colors.blue),
                                      const SizedBox(width: 8),
                                      Text(category, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                );
                              }).toList();
                            },
                          );
                        },
                      ),

                      // --- Cart Icon ---
                      IconButton(
                        icon: const Icon(Icons.shopping_cart, color: Colors.white),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const CartScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // --- Products Grid ---
            Expanded(
              child: BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ProductError) {
                    return Center(child: Text(state.message));
                  } else if (state is ProductLoaded) {
                    final products = state.products;
                    if (products.isEmpty) {
                      return const Center(child: Text('No products in this category'));
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: GridView.builder(
                        itemCount: products.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.68,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3))
                              ],
                            ),
                            child: ProductCard(product: product),
                          );
                        },
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
