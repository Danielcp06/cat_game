import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Quitamos la etiqueta roja de DEBUG de la esquina
      debugShowCheckedModeBanner: false,
      title: 'Cat Game',
      // Usamos Material 2 para que los estilos coincidan con la documentación
      theme: ThemeData(
        useMaterial3: false,
      ),
      // Pantalla inicial de la aplicación
      home: const Home(),
    );
  }
}
