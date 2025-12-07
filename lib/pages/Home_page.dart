import 'package:cafe/pages/varietyfood.dart';
import 'package:flutter/material.dart';

// ------------------ PAGE PLACEHOLDERS & EXTRA SCREENS ------------------
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../feature/presentative/auth_cubit.dart';
import 'bestdeal.dart';
import 'cartpage.dart';
import 'homecontent.dart';
import 'profile_page.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Edit Profile')),
    body: const Center(child: Text('Edit Profile UI Coming Soon...')),
  );
}

class AddressManagementPage extends StatelessWidget {
  const AddressManagementPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Manage Address')),
    body: const Center(child: Text('Address Management UI Coming Soon...')),
  );
}

class UPILinkPage extends StatelessWidget {
  const UPILinkPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Link UPI')),
    body: const Center(child: Text('UPI Linking Screen Coming Soon...')),
  );
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final pages = const [
    HomeContentPage(),
    BestDealsPage(),
    VarietyFoodPage(),
    CartPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => setState(() => currentIndex = i),
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Deals'),
          BottomNavigationBarItem(icon: Icon(Icons.fastfood), label: 'Variety'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
