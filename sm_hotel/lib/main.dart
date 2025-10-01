import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/reserva_provider.dart';
import 'screens/login.dart';
import 'screens/homeScreen.dart';
import 'screens/checkout.dart';
import 'screens/cadastro.dart';  // Importa a tela cadastro

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReservaProvider()),
      ],
      child: const SMHotelApp(),
    ),
  );
}

class SMHotelApp extends StatelessWidget {
  const SMHotelApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'S&M Hotel',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/cadastro': (context) => const CadastroScreen(),  // Rota cadastro
      },
    );
  }
}
