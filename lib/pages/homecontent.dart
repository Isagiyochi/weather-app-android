import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../feature/models/product_model.dart';
import '../feature/presentative/cart_cubit.dart';
import '../service/cart_service.dart';

class HomeContentPage extends StatelessWidget {
  const HomeContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        id: "1",
        name: "Cappuccino",
        image: "https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg",
        price: 120,
      ),
      Product(
        id: "2",
        name: "Cold Coffee",
        image: "https://www.cookwithmanali.com/wp-content/uploads/2022/04/Cold-Coffee-1014x1536.jpg",
        price: 150,
      ),
      Product(
        id: "3",
        name: "Mojito",
        image: "https://assets.malibudrinks.com/wp-content/uploads/2024/02/Malibu-Mojito-1x1-1-scaled.jpg?tr=q-80,w-1920",
        price: 90,
      ),
      Product(
        id: "4",
        name: "Choco Donut",
        image: "https://kreamz.in/wp-content/uploads/2023/12/chocolaste-donut.webp",
        price: 60,
      ),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 250,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final item = products[index];

            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.brown.withOpacity(0.2), blurRadius: 5),
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      item.image,
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Text("₹${item.price}",
                      style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                  const Spacer(),

                  // 🚀 ADD TO CART BUTTON (Correct)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      onPressed: () {
                        // 1️⃣ Add to CartService (global cart)
                        CartService().addToCart({
                          "name": item.name,
                          "price": item.price as num,
                          "image": item.image,
                        });

                        // 2️⃣ Update CartCubit (state management)
                        context.read<CartCubit>().addToCart(item);

                        // 3️⃣ Show a message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${item.name} added to cart!"),
                            backgroundColor: Colors.brown,
                          ),
                        );
                      },

                      child: const Text("Add to Cart"),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
