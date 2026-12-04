import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vetement.dart';
import '../theme.dart';
import '../widgets/image_vetement.dart';
import 'detail_vetement_page.dart';

class ListeVetementsPage extends StatelessWidget {
  final String userId;

  const ListeVetementsPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acheter')),
      body: FutureBuilder<QuerySnapshot>(
        // Critère #6 : la liste vient de la collection "clothes"
        future: FirebaseFirestore.instance.collection('clothes').get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun vêtement'));
          }

          final docs = snapshot.data!.docs;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              crossAxisSpacing: 14,
              mainAxisSpacing: 18,
              childAspectRatio: 0.72,
            ),
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final vetement = Vetement.fromMap(
                docs[i].id,
                docs[i].data() as Map<String, dynamic>,
              );

              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailVetementPage(
                        vetement: vetement,
                        userId: userId,
                      ),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ImageVetement(
                        image: vetement.image,
                        largeur: double.infinity,
                        hauteur: double.infinity,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Prix à gauche et taille discrète à droite
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${vetement.prix.toStringAsFixed(2)} €',
                          style: const TextStyle(
                            color: couleurPrincipale,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          vetement.taille,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    // Titre
                    Text(
                      vetement.titre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}