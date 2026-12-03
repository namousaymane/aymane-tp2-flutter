import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/vetement.dart';
import '../widgets/image_vetement.dart';

class DetailVetementPage extends StatelessWidget {
  final Vetement vetement;
  final String userId;

  const DetailVetementPage(
      {super.key, required this.vetement, required this.userId});

  Future<void> _ajouterAuPanier(BuildContext context) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('panier')
          .add(vetement.toMap());

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ajouté au panierr')),
      );
    } catch (e) {
      print('Erreur: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vetement.titre), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: ImageVetement(image: vetement.image, taille: 200)),
            const SizedBox(height: 16),
            Text('Titre : ${vetement.titre}'),
            Text('Catégorie : ${vetement.categorie}'),
            Text('Taille : ${vetement.taille}'),
            Text('Marque : ${vetement.marque}'),
            Text('Prix : ${vetement.prix} DH'),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () => _ajouterAuPanier(context),
                child: const Text('Ajouter au panier'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}