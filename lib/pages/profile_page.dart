import 'package:cafe/pages/upi_link_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../feature/presentative/auth_cubit.dart';
import 'address_info_page.dart';
import 'edit_profile.dart';
import 'settings.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () {
              final authCubit = context.read<AuthCubit>();
              authCubit.logout();
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ---------------- USER INFO ----------------
          Row(
            children: [
              const CircleAvatar(radius: 35, child: Icon(Icons.person, size: 40)),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user?.displayName ?? 'Unknown User',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(user?.email ?? 'No Email'),
                ],
              )
            ],
          ),

          const SizedBox(height: 25),
          const Divider(),

          // ---------------- PROFILE OPTIONS ----------------
          const SizedBox(height: 10),
          const Text('Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('Edit Profile'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EditProfilePage()),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.location_on),
            title: const Text('Address Information'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddressManagementPage()),
            ),
          ),

          const Divider(),
          const SizedBox(height: 10),
          const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('App Settings'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            ),
          ),

          const Divider(),
          const SizedBox(height: 10),
          const Text('Payment Options', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          // ---------------- PAYMENT GRID WITH ICONS ----------------
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2.6,
            children: [
              _paymentCard(Icons.account_balance, 'Link UPI', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const UPILinkPage()));
              }),
              _paymentCard(Icons.credit_card, 'Credit / Debit Card', () {}),
              _paymentCard(Icons.shopping_bag, 'Order', () {}),
              _paymentCard(Icons.account_balance_wallet, 'Wallets', () {}),
            ],
          ),

          const Divider(),
        ],
      ),
    );
  }

  Widget _paymentCard(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: Colors.redAccent),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
