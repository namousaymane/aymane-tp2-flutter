import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vetement.dart';
import '../widgets/image_vetement.dart';
import 'detail_vetement_page.dart';

class ListeVetementsPage extends StatelessWidget {
  final String userId;
  const ListeVetementsPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acheter'), centerTitle: true),
      body: FutureBuilder<QuerySnapshot>(
        future: FirebaseFirestore.instance.collection('clothes').get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun vêtement'));
          }

          final docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final vetement = Vetement.fromMap(
                  docs[i].id, docs[i].data() as Map<String, dynamic>);

              return ListTile(
                leading: ImageVetement(image: vetement.image),
                title: Text(vetement.titre),
                subtitle: Text('Taille : ${vetement.taille}'),
                trailing: Text('${vetement.prix} DH'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailVetementPage(
                          vetement: vetement, userId: userId),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}