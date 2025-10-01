import 'package:flutter/material.dart';
import '../widgets/destino_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> destinos = const [
    {'nome': 'Angra dos Reis', 'img': 'assets/images/angra.jpg', 'valord': 384, 'valorp': 70},
    {'nome': 'Jericoacoara', 'img': 'assets/images/jeri.jpg', 'valord': 571, 'valorp': 75},
    {'nome': 'Arraial do Cabo', 'img': 'assets/images/arraial.jpg', 'valord': 534, 'valorp': 65},
    {'nome': 'Florianópolis', 'img': 'assets/images/flori.jpg', 'valord': 348, 'valorp': 85},
    {'nome': 'Madri', 'img': 'assets/images/madri.jpg', 'valord': 401, 'valorp': 85},
    {'nome': 'Paris', 'img': 'assets/images/paris.jpg', 'valord': 546, 'valorp': 95},
    {'nome': 'Orlando', 'img': 'assets/images/orlando.jpg', 'valord': 616, 'valorp': 105},
    {'nome': 'Las Vegas', 'img': 'assets/images/lasvegas.jpg', 'valord': 504, 'valorp': 110},
    {'nome': 'Roma', 'img': 'assets/images/roma.jpg', 'valord': 478, 'valorp': 85},
    {'nome': 'Chile', 'img': 'assets/images/chile.jpg', 'valord': 446, 'valorp': 95},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('S&M Hotel'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Ir para o checkout',
            onPressed: () {
              Navigator.pushNamed(context, '/checkout');
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: destinos.length,
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, index) {
          final d = destinos[index];
          return Destino(d['nome'], d['img'], d['valord'], d['valorp']);
        },
      ),
    );
  }
}
