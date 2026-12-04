import 'dart:convert';
import 'package:flutter/material.dart';
import '../theme.dart';

class ImageVetement extends StatelessWidget {
  final String image;
  final double taille;
  final double? largeur;
  final double? hauteur;

  const ImageVetement({
    super.key,
    required this.image,
    this.taille = 60,
    this.largeur,
    this.hauteur,
  });

  Widget _remplacement() {
    final double ref = largeur ?? taille;
    final double tailleIcone = ref.isFinite ? ref * 0.4 : 40;

    return Container(
      color: couleurFond,
      alignment: Alignment.center,
      child: Icon(Icons.checkroom, size: tailleIcone, color: Colors.grey),
    );
  }

  Widget _contenu() {
    if (image.isEmpty) {
      return _remplacement();
    }

    if (image.startsWith('http')) {
      return Image.network(
        image,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        errorBuilder: (context, error, stackTrace) => _remplacement(),
      );
    }

    return Image.memory(
      base64Decode(image),
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: largeur ?? taille,
        height: hauteur ?? taille,
        child: _contenu(),
      ),
    );
  }
}