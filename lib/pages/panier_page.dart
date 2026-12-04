import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vetement.dart';
import '../widgets/image_vetement.dart';

class PanierPage extends StatelessWidget {
  final String userId;
  const PanierPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final panierRef = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('panier');

    return Scaffold(
      appBar: AppBar(title: const Text('Panier'), centerTitle: true),
      body: StreamBuilder<QuerySnapshot>(
        stream: panierRef.snapshots(),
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
                  itemCount: vetements.length,
                  itemBuilder: (context, i) {
                    final v = vetements[i];
                    return ListTile(
                      leading: ImageVetement(image: v.image),
                      title: Text(v.titre),
                      subtitle: Text('Taille : ${v.taille} - ${v.prix} DH'),
                      trailing: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => panierRef.doc(v.id).delete(),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Total : ${total.toStringAsFixed(2)} DH',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}