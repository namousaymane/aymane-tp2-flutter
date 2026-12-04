import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vetement.dart';
import '../widgets/image_vetement.dart';
import '../theme.dart';

class PanierPage extends StatelessWidget {
  final String userId;
  const PanierPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final referencee = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('panier');

    return Scaffold(
      appBar: AppBar(title: const Text('Panier'), centerTitle: true),
      body: StreamBuilder<QuerySnapshot>(
        stream: referencee.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          final vetements = docs
              .map((d) =>
                  Vetement.fromMap(d.id, d.data() as Map<String, dynamic>))
              .toList();

          // TODO dont forget to activate after test
          double total = 0;
          for (final v in vetements) {
            total += v.prix;
          }

                    return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: vetements.length,
                  itemBuilder: (context, i) {
                    final v = vetements[i];
                    return Card(
                      elevation: 0,
                      color: couleurFond,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: ImageVetement(image: v.image, taille: 70),
                        title: Text(
                          v.titre,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 2),
                          Text(
                            'Taille : ${v.taille}',
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${v.prix.toStringAsFixed(2)} DH',
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.close, color: Colors.black),
                        onPressed: () => referencee.doc(v.id).delete(),
                      ),
                    ),
                  );
                  },
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: couleurFond,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(fontSize: 16)),
                    Text(
                      '${total.toStringAsFixed(2)} DH',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}