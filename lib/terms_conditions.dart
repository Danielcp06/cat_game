/*
[X] TODO: Añadir elementos y estilos de la cabecera. 
[X] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[X] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[X] TOOD: Funcionalidad del slider. 
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
import 'package:flutter_application_cat_game/select_avatar.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({Key? key}) : super(key: key);

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  // Controlador para detectar cuándo el usuario llega al final del texto
  final ScrollController _scrollController = ScrollController();

  // Texto de términos y condiciones generado con flutter_lorem
  late String _textoTerminos;

  // Indica si el usuario ha llegado hasta el final del scroll
  bool _haLeidoTodo = false;

  // Número de rivales seleccionados con el slider (empezamos en 1)
  double _numRivales = 1;

  // El máximo de rivales es el total de personajes menos 1 (el que elige el usuario)
  final int _maxRivales = DataAvatar.rawData.length - 1;

  @override
  void initState() {
    super.initState();

    // Generamos el texto una sola vez al crear la pantalla (10 párrafos, 1000 palabras)
    _textoTerminos = lorem(paragraphs: 10, words: 1000);

    // Escuchamos el movimiento del scroll
    _scrollController.addListener(() {
      // Si el usuario llega al final del contenido, mostramos el botón superior derecho
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 10) {
        if (!_haLeidoTodo) {
          setState(() {
            _haLeidoTodo = true;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    // Liberamos el controlador al salir de la pantalla
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        centerTitle: true,
        title: const Text('Terminos y condiciones'),
        actions: [
          // Solo mostramos el botón cuando el usuario haya leído todo el texto
          if (_haLeidoTodo)
            IconButton(
              icon: const Icon(
                Icons.gamepad,
                color: Color.fromRGBO(239, 56, 103, 1),
              ),
              onPressed: () {
                // Pasamos el número de rivales elegido a la pantalla de seleccionar avatar
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SelectAvatar(
                      numRivales: _numRivales.round(),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // Área con scroll que ocupa el espacio disponible para mostrar el texto
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              child: Text(
                _textoTerminos,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),

          // Zona inferior con el icono de usuarios y el slider para elegir rivales
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                const Icon(Icons.people, size: 30),
                Expanded(
                  child: Slider(
                    value: _numRivales,
                    min: 1,
                    max: _maxRivales.toDouble(),
                    divisions: _maxRivales - 1,
                    label: _numRivales.round().toString(),
                    activeColor: const Color.fromRGBO(14, 83, 98, 1),
                    inactiveColor: const Color.fromRGBO(176, 32, 77, 0.4),
                    thumbColor: const Color.fromRGBO(176, 32, 77, 1),
                    onChanged: (nuevoValor) {
                      setState(() {
                        _numRivales = nuevoValor;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
