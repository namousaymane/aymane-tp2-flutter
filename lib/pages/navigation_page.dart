import 'package:flutter/material.dart';
import 'liste_vetements_page.dart';
import 'panier_page.dart';
import 'profil_page.dart';

class NavigationPage extends StatefulWidget {
  final String userId;
  const NavigationPage({super.key, required this.userId});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _index = 0; 

  @override
  Widget build(BuildContext context) {
    final pages = [
      ListeVetementsPage(userId: widget.userId),
      PanierPage(userId: widget.userId),
      ProfilPage(userId: widget.userId),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.orange, 
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Acheter'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_basket), label: 'Panier'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}