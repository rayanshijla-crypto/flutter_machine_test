import 'package:flutter/material.dart';
import 'package:flutter_machine_test/product_list/model/product_model.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(product.image, height: 200),
            const SizedBox(height: 10),
            Text(product.title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('₹${product.price}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text(product.description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => cart.addToCart(product),
              child: const Text('Add to Cart'),
            )
          ],
        ),
      ),
    );
  }
}
