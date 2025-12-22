import 'package:firebase_pracitt/screens/add_donors.dart';
import 'package:firebase_pracitt/screens/login.dart';
import 'package:firebase_pracitt/widget/edit_donor.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 247, 234),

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
            icon: const Icon(
              Icons.logout_rounded,
              color: Color.fromARGB(255, 1, 30, 53),
            ),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 236, 246, 255),
        foregroundColor: Color.fromARGB(255, 1, 30, 53),
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDonorPage()),
          );
        },
      ),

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
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 251, 247, 234),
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
                      color: Color.fromARGB(255, 1, 30, 53),
                    ),
                  ),
                  subtitle: Text(
                    data['phone'],
                    style: TextStyle(color: Color.fromARGB(255, 1, 30, 53)),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blueGrey),
                        onPressed: () => showEditDonorDialog(context, data),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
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
