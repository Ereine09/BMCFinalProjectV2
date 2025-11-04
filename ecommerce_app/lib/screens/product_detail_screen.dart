import 'package:flutter/material.dart';
import 'package:ecommerce_app/providers/cart_provider.dart'; // 1. ADD THIS
import 'package:provider/provider.dart'; // 2. ADD THIS


// 1. This is a new StatelessWidget
class ProductDetailScreen extends StatelessWidget {

  // 2. We will pass in the product's data (the map)
  final Map<String, dynamic> productData;
  // 3. We'll also pass the unique product ID (critical for 'Add to Cart' later)
  final String productId;

  // 4. The constructor takes both parameters
  const ProductDetailScreen({
    super.key,
    required this.productData,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {
    // ... (extracting name, description, etc. is all the same)
    final String name = productData['name'];
    final double price = productData['price'];

    // 1. ADD THIS LINE: Get the CartProvider
    // We set listen: false because we are not rebuilding, just calling a function
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      // ... (AppBar is the same)
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ... (Image, Padding, Text... all the same)

            // 3. Find your "Add to Cart" button
            ElevatedButton.icon(
              onPressed: () {
                // 4. THIS IS THE NEW LOGIC!
                // Call the addItem function from our provider
                cart.addItem(productId, name, price);

                // 5. Show a confirmation pop-up
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Added to cart!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.shopping_cart_outlined),
              label: const Text('Add to Cart'),
              // ... (style is the same)
            ),
          ],
        ),
      ),
    );
  }

