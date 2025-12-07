import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UPILinkPage extends StatefulWidget {
  const UPILinkPage({super.key});

  @override
  State<UPILinkPage> createState() => _UPILinkPageState();
}

class _UPILinkPageState extends State<UPILinkPage> {
  final upiCtrl = TextEditingController();

  Future<void> saveUPI() async {
    String upi = upiCtrl.text.trim();

    if (!upi.contains("@")) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid UPI ID")),
      );
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;

    await FirebaseFirestore.instance.collection("users").doc(uid).set({
      "upi": upi
    }, SetOptions(merge: true));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("UPI Linked Successfully")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Link UPI")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: upiCtrl,
              decoration: const InputDecoration(labelText: "Enter UPI ID"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveUPI,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
