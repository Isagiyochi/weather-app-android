import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddressManagementPage extends StatefulWidget {
  const AddressManagementPage({super.key});

  @override
  State<AddressManagementPage> createState() => _AddressManagementPageState();
}

class _AddressManagementPageState extends State<AddressManagementPage> {
  final addressCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final pinCtrl = TextEditingController();

  Future<void> saveAddress() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) return;

    await FirebaseFirestore.instance.collection("users").doc(uid).set({
      "address": addressCtrl.text.trim(),
      "city": cityCtrl.text.trim(),
      "pincode": pinCtrl.text.trim(),
    }, SetOptions(merge: true));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Address Updated")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Address Information")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: addressCtrl,
              decoration: const InputDecoration(labelText: "Address"),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: cityCtrl,
              decoration: const InputDecoration(labelText: "City"),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: pinCtrl,
              decoration: const InputDecoration(labelText: "Pincode"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveAddress,
              child: const Text("Save Address"),
            ),
          ],
        ),
      ),
    );
  }
}
