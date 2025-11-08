import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_event.dart';
import '../blocs/cart/cart_state.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Image.asset(product.image, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text('${product.price.toStringAsFixed(0)} đ'),

          // BlocBuilder theo dõi trạng thái giỏ hàng
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              int quantity = 0;

              // Lấy số lượng thực tế từ state.quantities
              if (state is CartUpdated) {
                quantity = state.quantities[product.id] ?? 0;
              }

              // Nếu chưa có sản phẩm trong giỏ
              if (quantity == 0) {
                return ElevatedButton(
                  onPressed: () {
                    context.read<CartBloc>().add(AddToCart(product));
                  },
                  child: const Text('Thêm vào giỏ '),
                );
              }

              // Nếu đã có trong giỏ -> hiển thị + / - để tăng giảm
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () {
                      context.read<CartBloc>().add(DecreaseQuantity(product));
                    },
                  ),
                  Text('$quantity', style: const TextStyle(fontSize: 16)),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      context.read<CartBloc>().add(AddToCart(product));
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
