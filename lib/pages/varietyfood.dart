import 'package:flutter/material.dart';

import '../service/cart_service.dart';

class VarietyFoodPage extends StatelessWidget {
  const VarietyFoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foods = [
      {
        "name": "Veg Meals",
        "image": "https://via.placeholder.com/150",
        "price": 120,
        "description": "Tasty South Indian veg meals with sambar, rasam & poriyal."
      },
      {
        "name": "Chicken Biryani",
        "image": "https://via.placeholder.com/150",
        "price": 180,
        "description": "Hyderabadi style biryani with juicy chicken pieces."
      },
      {
        "name": "Parotta & Salna",
        "image": "https://via.placeholder.com/150",
        "price": 60,
        "description": "Soft parotta served with spicy salna."
      },
      {
        "name": "Paneer Butter Masala",
        "image": "https://via.placeholder.com/150",
        "price": 150,
        "description": "Rich and creamy paneer butter masala with naan."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Variety Foods"),
        backgroundColor: Theme.of(context).colorScheme.tertiary,
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.75),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FoodDetailsPage(
                    name: food["name"],
                    image: food["image"],
                    description: food["description"],
                    price: food["price"],
                  ),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      food["image"],
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    food["name"],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text("₹${food["price"]}",
                      style: const TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class FoodDetailsPage extends StatelessWidget {
  final String name;
  final String image;
  final String description;
  final int price;

  const FoodDetailsPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(image, height: 200, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            Text(name,
                style:
                const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(description,
                style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 20),
            Text("Price: ₹$price",
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green)),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                CartService().addToCart({
                  ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("$name added to cart!"))),
                } as Map<String, dynamic>); },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding:
                  const EdgeInsets.symmetric(vertical: 15, horizontal: 40)),
              child: const Text("Add to Cart", style: TextStyle(fontSize: 18)),
            )
          ],
        ),
      ),
    );
  }
}
