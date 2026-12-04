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

    // Une ligne "libellé gris / valeur en gras"
  Widget _ligne(String libelle, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(libelle, style: const TextStyle(color: Colors.grey)),
          Text(valeur, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // La flèche de retour est ajoutée automatiquement
      appBar: AppBar(title: Text(vetement.titre)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: ImageVetement(image: vetement.image, taille: 280)),
            const SizedBox(height: 24),
            Text(vetement.titre,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('${vetement.prix} DH',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            const Divider(),
            _ligne('Catégorie', vetement.categorie),
            _ligne('Taille', vetement.taille),
            _ligne('Marque', vetement.marque),
          ],
        ),
      ),
      // Bouton fixé en bas de l'écran
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: ElevatedButton(
            onPressed: () => _ajouterAuPanier(context),
            child: const Text('Ajouter au panier'),
          ),
        ),
      ),
    );
  }
}