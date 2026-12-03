import 'dart:convert';
import 'package:material_ui/material_ui.dart';

class ImageVetement extends StatelessWidget {
  final String image;
  final double taille;

  const ImageVetement({super.key, required this.image, this.taille = 60});

  @override
  Widget build(BuildContext context) {
    if (image.isEmpty) {
      return Icon(Icons.image, size: taille);
    }
    if (image.startsWith('http')) {
      return Image.network(
        image,
        width: taille,
        height: taille,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        errorBuilder: (context, error, stackTrace) =>
            Icon(Icons.broken_image, size: taille),
      );
    }
    return Image.memory(base64Decode(image),
        width: taille, height: taille, fit: BoxFit.cover);
  }
}