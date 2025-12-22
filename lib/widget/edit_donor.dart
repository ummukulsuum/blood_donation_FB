import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void showEditDonorDialog(BuildContext context, DocumentSnapshot doc) {
  final nameController = TextEditingController(text: doc['name']);
  final bloodController = TextEditingController(text: doc['bloodGroup']);
  final phoneController = TextEditingController(text: doc['phone']);

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Edit Donor'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(12),
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 207, 222, 236),
                  labelText: 'Donor Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(12),
              child: DropdownButtonFormField<String>(
                initialValue: bloodController.text,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 207, 222, 236),
                  labelText: 'Blood Group',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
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
                  fillColor: const Color.fromARGB(255, 207, 222, 236),
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 207, 222, 236),
          ),
          onPressed: () async {
            await FirebaseFirestore.instance
                .collection('donors')
                .doc(doc.id)
                .update({
              'name': nameController.text.trim(),
              'bloodGroup': bloodController.text.trim(),
              'phone': phoneController.text.trim(),
            });

            Navigator.pop(context);
          },
          child: const Text(
            'Update',
            style: TextStyle(color: Color.fromARGB(255, 1, 30, 53)),
          ),
        ),
      ],
    ),
  );
}
