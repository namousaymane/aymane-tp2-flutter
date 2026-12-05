
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import '../theme.dart';

class AjoutVetementPage extends StatefulWidget {
  final String userId;

  const AjoutVetementPage({super.key, required this.userId});

  @override
  State<AjoutVetementPage> createState() => _AjoutVetementPageState();
}

class _AjoutVetementPageState extends State<AjoutVetementPage> {
  final titre = TextEditingController();
  final categorie = TextEditingController();
  final taille = TextEditingController();
  final marque = TextEditingController();
  final prix = TextEditingController();

  Uint8List? image;
  String image64 = '';
  bool chargement = false;

  @override
  void dispose() {
    titre.dispose();
    categorie.dispose();
    taille.dispose();
    marque.dispose();
    prix.dispose();
    super.dispose();
  }

  Future<void> choisirImage() async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 400,
      imageQuality: 60,
    );

    if (photo == null) return;

    final bytes = await photo.readAsBytes();

    setState(() {
      image = bytes;
      image64 = base64Encode(bytes);
    });

    detectionparia(photo.path);
  }

  Future<void> detectionparia(String chemin) async {
    setState(() => chargement = true);

    try {
      final ia = ImageLabeler(
        options: ImageLabelerOptions(confidenceThreshold: 0.5),
      );

      final result = await ia.processImage(
        InputImage.fromFilePath(chemin),
      );

      await ia.close();

      final labels = result.map((e) => e.label.toLowerCase()).toList();

      if (!mounted) return;

      setState(() {
        categorie.text = matchCategory(labels);
      });
    } catch (e) {
      debugPrint('$e');
    }

    if (mounted) {
      setState(() => chargement = false);
    }
  }

  String matchCategory(List<String> labels) {
    for (var mot in labels) {
      if (mot.contains('shoe') ||
          mot.contains('sneaker') ||
          mot.contains('boot') ||
          mot.contains('sandal')) {
        return 'Chaussures';
      }

      if (mot.contains('jeans') ||
          mot.contains('pants') ||
          mot.contains('trousers') ||
          mot.contains('shorts') ||
          mot.contains('skirt') ||
          mot.contains('leggings')) {
        return 'Bas';
      }

      if (mot.contains('shirt') ||
          mot.contains('jacket') ||
          mot.contains('coat') ||
          mot.contains('sweater') ||
          mot.contains('hoodie') ||
          mot.contains('top') ||
          mot.contains('sleeve') ||
          mot.contains('jersey')) {
        return 'Haut';
      }
    }

    return 'Autre';
  }

  Future<void> valider() async {
    if (titre.text.trim().isEmpty || image64.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erreur')),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection('clothes').add({
        'title': titre.text.trim(),
        'category': categorie.text,
        'size': taille.text.trim(),
        'brand': marque.text.trim(),
        'price': double.tryParse(prix.text) ?? 0,
        'image': image64,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ajouté')),
      );

      Navigator.pop(context);
    } catch (e) {
      debugPrint('Erreur : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajout de vetement'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                InkWell(
                  onTap: choisirImage,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: couleurFond,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFE8EAEE),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: image != null
                        ? Image.memory(image!, fit: BoxFit.cover)
                        : const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate_outlined,
                                size: 40,
                                color: Color.fromARGB(255, 0, 0, 0),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Choisir une image',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 0, 0, 0),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: titre,
                  decoration: const InputDecoration(
                    labelText: 'Titre',
                    prefixIcon: Icon(Icons.label_outline),
                  ),
                ),

                const SizedBox(height: 12),

                TextField(
                  controller: categorie,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Catégorie par IA',
                    prefixIcon: const Icon(Icons.category_outlined),
                    suffixIcon: chargement
                        ? const Padding(
                            padding: EdgeInsets.all(14),
                            child: SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                          )
                        : const Icon(Icons.auto_awesome, size: 18),
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: taille,
                        decoration: const InputDecoration(
                          labelText: 'Taille',
                          prefixIcon: Icon(Icons.straighten),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: TextField(
                        controller: prix,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Prix (DH)',
                          prefixIcon: Icon(Icons.payments_outlined),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                TextField(
                  controller: marque,
                  decoration: const InputDecoration(
                    labelText: 'Marque',
                    prefixIcon: Icon(Icons.storefront_outlined),
                  ),
                ),

                const SizedBox(height: 28),

                ElevatedButton(
                  onPressed: valider,
                  child: const Text('Valider'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
