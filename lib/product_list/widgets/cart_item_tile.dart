import 'package:flutter/material.dart';
import 'package:flutter_machine_test/product_list/model/product_model.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartItemTile extends StatelessWidget {
  final ProductModel product;
  final int quantity;

  const CartItemTile({
    super.key,
    required this.product,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return ListTile(
      leading: Image.network(product.image, width: 50),
      title: Text(product.title),
      subtitle: Text('₹${product.price} x $quantity'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
              onPressed: () => cart.decrease(product.id),
              icon: const Icon(Icons.remove)),
          IconButton(
              onPressed: () => cart.increase(product.id),
              icon: const Icon(Icons.add)),
        ],
      ),
    );
  }
}
