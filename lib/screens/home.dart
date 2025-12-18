import 'package:firebase_pracitt/screens/add_donors.dart';
import 'package:firebase_pracitt/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  // ================= EDIT DONOR DIALOG =================
  void _showEditDialog(BuildContext context, DocumentSnapshot doc) {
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
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 108, 124, 137),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
                    fillColor: const Color.fromARGB(255, 207, 222, 236),
                    labelText: 'Blood Group',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 108, 124, 137),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  ),
                  value: bloodController.text,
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
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 108, 124, 137),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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

  // ================= MAIN UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 247, 234),

      // ================= APP BAR WITH LOGOUT =================
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 207, 222, 236),
        title: const Text(
          'Blood Donors',
          style: TextStyle(color: Color.fromARGB(255, 1, 30, 53)),
        ),
        centerTitle: true,
        elevation: 3,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout,
                color: Color.fromARGB(255, 1, 30, 53)),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      // ================= ADD BUTTON =================
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 236, 246, 255),
        foregroundColor: const Color.fromARGB(255, 1, 30, 53),
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddDonorPage()),
          );
        },
      ),

      // ================= BODY =================
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('donors').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final donors = snapshot.data!.docs;

          if (donors.isEmpty) {
            return const Center(
              child: Text(
                'No donors added',
                style: TextStyle(color: Color.fromARGB(255, 1, 30, 53)),
              ),
            );
          }

          return ListView.builder(
            itemCount: donors.length,
            itemBuilder: (context, index) {
              final data = donors[index];

              return Card(
                color: const Color.fromARGB(255, 207, 222, 236),
                margin:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        const Color.fromARGB(255, 251, 247, 234),
                    child: Text(
                      data['bloodGroup'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 1, 30, 53),
                      ),
                    ),
                  ),
                  title: Text(
                    data['name'],
                    style: const TextStyle(
                        color: Color.fromARGB(255, 1, 30, 53)),
                  ),
                  subtitle: Text(
                    data['phone'],
                    style: const TextStyle(
                        color: Color.fromARGB(255, 1, 30, 53)),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit,
                            color: Colors.blueGrey),
                        onPressed: () => _showEditDialog(context, data),
                      ),
                      IconButton(
                        icon:
                            const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          FirebaseFirestore.instance
                              .collection('donors')
                              .doc(data.id)
                              .delete();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
