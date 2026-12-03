import 'package:flutter/material.dart';
import '../models/vetement.dart';

class DetailVetementPage extends StatelessWidget {
  final Vetement vetement;
  final String userId;
  const DetailVetementPage(
      {super.key, required this.vetement, required this.userId});

  @override
  Widget build(BuildContext context) => const Scaffold();
}