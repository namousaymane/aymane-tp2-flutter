# Aymane App : TP2 Flutter

Application mobile de vêtements développée avec Flutter et Firebase (Firestore).

## Utilisateurs de test

| Login        | Password        |
|--------------|-----------------|
| `aymane`   | `qwerty123`   |
| `test`   | `password`   |

## L'IA intégrée dans l'App

La catégorie d'un vêtement est détectée automatiquement avec **Google ML Kit Image Labeling** (package `google_mlkit_image_labeling`) qui s'exécute directement mobile.

1. L'utilisateur choisit une image dans la galerie.
2. ML Kit renvoie une liste de labels (par exemple `shirt`, `jeans`, `sneaker`) avec un score de confiance.
3. Une fonction (`matchCategory`) associe ces labels à une catégorie : **Haut**, **Bas**, **Chaussures** ou **Autre**.

Images utilisées pour tester l'IA : `assets\images\images_test` 
Elles sont aussi disponibles à partir de ses URL : 
- https://img01.ztat.net/article/spp-media-p1/3b9c193a3fb344dfa351a3e95a50fa02/b6f27bcf091249fbb576944d3dfeff57.jpg
- https://img01.ztat.net/article/spp-media-p1/d556fd7cab113cf885cfd942f9f94cc9/636f2d5f702e46a694cb380c9e972b19.jpg
- https://img01.ztat.net/article/spp-media-p1/0e1e31570b7b4bcd978c4ea6e8a9b70f/f3a30bc1e3c94c028126eb1142fef125.png

## Remarques

- Device utilisé : Android. La détection avec IA avec ML Kit ne fonctionne que sur mobile.