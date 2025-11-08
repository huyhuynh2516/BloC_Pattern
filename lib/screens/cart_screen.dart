import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_state.dart';
import '../blocs/cart/cart_event.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giỏ hàng của bạn')),
      body: BlocConsumer<CartBloc, CartState>(
        listener: (context, state) {
          if (state is CheckoutSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CheckoutScreen()),
            );
          }
        },
        builder: (context, state) {
          if (state is CartUpdated) {
            final items = state.items;
            final quantities = state.quantities; // Map<int, int>

            if (items.isEmpty) {
              return const Center(child: Text('Giỏ hàng của bạn trống.'));
            }

            return Column(
              children: [
                // --- Danh sách sản phẩm ---
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final product = items[index];
                      final qty = quantities[product.id] ?? 0;

                      return ListTile(
                        leading: Image.asset(
                          product.image,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(
                          product.name,
                          maxLines: 1, // luôn 1 dòng
                          overflow: TextOverflow.ellipsis, // dài quá hiện ...
                        ),
                        subtitle: Text(
                          'Số lượng: $qty, Thành tiền: ${(product.price * qty).toStringAsFixed(0)} VND',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => context
                                  .read<CartBloc>()
                                  .add(DecreaseQuantity(product)),
                            ),
                            Text('$qty'),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () =>
                                  context.read<CartBloc>().add(AddToCart(product)),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () =>
                                  context.read<CartBloc>().add(RemoveFromCart(product)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // --- Tổng tiền + Checkout ---
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: ${state.totalPrice.toStringAsFixed(0)} VND',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<CartBloc>().add(Checkout()),
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else {
            return const Center(child: Text('Your cart is empty.'));
          }
        },
      ),
    );
  }
}
