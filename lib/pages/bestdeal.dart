import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../feature/models/product_model.dart';
import '../feature/presentative/cart_cubit.dart';
import '../service/cart_service.dart';

class BestDealsPage extends StatelessWidget {
  const BestDealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Special offer items for café
    final List<Product> deals = [
      Product(
        id: "bd1",
        name: "Hot Coffee Combo",
        image:
        "https://images.pexels.com/photos/374885/pexels-photo-374885.jpeg",
        price: 99, // discount price
      ),
      Product(
        id: "bd2",
        name: "Sandwich + Coke",
        image:
        "https://images.pexels.com/photos/1600711/pexels-photo-1600711.jpeg",
        price: 129,
      ),
      Product(
        id: "bd3",
        name: "Chocolate Donut Pack",
        image:
        "https://images.pexels.com/photos/209339/pexels-photo-209339.jpeg",
        price: 79,
      ),
      Product(
        id: "bd4",
        name: "French Fries Box",
        image:
        "https://images.pexels.com/photos/1583884/pexels-photo-1583884.jpeg",
        price: 59,
      ),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: deals.length,
          itemBuilder: (context, index) {
            final item = deals[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 3))
                ],
              ),
              child: Row(
                children: [
                  // Product image
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(14)),
                    child: Image.network(
                      item.image,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Product info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "₹${item.price}",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.brown,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 10),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.brown,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 22, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
            CartService().addToCart({
                            context.read<CartCubit>().addToCart(item),

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                Text("${item.name} added to cart!"),
                                backgroundColor: Colors.brown,
                              ),
                            )
            } as Map<String, dynamic>);},
                          child: const Text("Add to Cart"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
