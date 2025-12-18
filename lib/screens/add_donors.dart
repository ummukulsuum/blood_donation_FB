import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddDonorPage extends StatelessWidget {
  const AddDonorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final bloodController = TextEditingController();
    final phoneController = TextEditingController();

    Future<void> saveDonor() async {
      await FirebaseFirestore.instance.collection('donors').add({
        'name': nameController.text.trim(),
        'bloodGroup': bloodController.text.trim(),
        'phone': phoneController.text.trim(),
      });

      Navigator.pop(context);
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 249, 239),
      appBar: AppBar(
        backgroundColor:  Color.fromARGB(255, 207, 222, 236),
        title: const Text(
          'Add Donor',
          style: TextStyle(color: Color.fromARGB(255, 1, 43, 77)),
        ),
        elevation: 3,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(12),
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 207, 222, 236),
                  labelText: 'Donor Name',
                  labelStyle: const TextStyle(
                    color: Color.fromARGB(255, 108, 124, 137),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Material(
  elevation: 2,
  borderRadius: BorderRadius.circular(12),
  child: DropdownButtonFormField<String>(
    decoration: InputDecoration(
      filled: true,
      fillColor: const Color.fromARGB(255, 207, 222, 236), // same background
      labelText: 'Blood Group',
      labelStyle: const TextStyle(
        color: Color.fromARGB(255, 108, 124, 137), // label color
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 16,
      ),
    ),
    value: null,
    items: const [
      DropdownMenuItem(value: 'A+', child: Text('A+')),
      DropdownMenuItem(value: 'A-', child: Text('A-')),
      DropdownMenuItem(value: 'B+', child: Text('B+')),
      DropdownMenuItem(value: 'B-', child: Text('B-')),
      DropdownMenuItem(value: 'AB+', child: Text('AB+')),
      DropdownMenuItem(value: 'AB-', child: Text('AB-')),
      DropdownMenuItem(value: 'O+', child: Text('O+')),
      DropdownMenuItem(value: 'O-', child: Text('O-')),
    ],
    onChanged: (value) {
      bloodController.text = value!;
    },
  ),
),

            const SizedBox(height: 12),

            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(12),
              child: TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color.fromARGB(255, 207, 222, 236),
                  labelText: 'Phone Number',
                  labelStyle: const TextStyle(
                    color: Color.fromARGB(255, 108, 124, 137),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:  Color.fromARGB(255, 207, 222, 236),
                  elevation: 2,
                ),
                onPressed: saveDonor,
                child: const Text(
                  'Save Donor',
                  style: TextStyle(
                    color: Color.fromARGB(255, 1, 30, 53),
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
