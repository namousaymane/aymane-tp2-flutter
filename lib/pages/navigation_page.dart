import 'package:flutter/material.dart';

class NavigationPage extends StatelessWidget {
  final String userId;
  const NavigationPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Connecté : $userId')));
  }
}