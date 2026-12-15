/*
[X] TODO: Añadir elementos y estilos de la cabecera. 
[X] TODO: Crear el layout correspondiente para mostrar todos los elementos que se observan sin funcionalidad.
[X] TODO: Añadir funcionalidad para que un cristal por fila sea fragil o resistente.
[X] TODO: Actualizar el foco y resaltar la siguiente fila a saltar.
[X] TODO: Calcular el número de intentos. 
[X] TODO: Actualizar el número de intentos según vayamos errando. 
[X] TODO: Mostrar mensaje cuando perdemos. 
[X] TODO: Navegar a la pantalla winner.dart si ganamos. 
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/winner.dart';

class GlassTileGame extends StatefulWidget {
  final int miAvatarId;
  final int numRivales;

  const GlassTileGame({
    Key? key,
    required this.miAvatarId,
    required this.numRivales,
  }) : super(key: key);

  @override
  State<GlassTileGame> createState() => _GlassTileGameState();
}

class _GlassTileGameState extends State<GlassTileGame> {
  // Número total de filas del tablero
  static const int _totalFilas = 8;

  // En cada fila guardamos 0 (izquierda) o 1 (derecha) para indicar cuál es el cristal sólido
  late List<int> _cristalSeguro;

  // Guardamos qué cristales frágiles se han roto ya para pintarlos de blanco (grey[200])
  late List<List<bool>> _cristalRoto;

  // Fila en la que le toca saltar al jugador (empieza en la 0, arriba del todo)
  int _filaActual = 0;

  // Número de vidas/intentos disponibles
  late int _intentos;

  // Indica si el jugador se ha quedado sin intentos
  bool _haPerdido = false;

  @override
  void initState() {
    super.initState();
    final random = Random();

    // Generamos aleatoriamente qué cristal es resistente (0 o 1) en cada una de las 8 filas
    _cristalSeguro = List.generate(_totalFilas, (_) => random.nextInt(2));

    // Al principio ningún cristal está roto
    _cristalRoto = List.generate(_totalFilas, (_) => [false, false]);

    // Número de intentos aleatorio entre 1 y el total de rivales (ambos inclusive)
    _intentos = random.nextInt(widget.numRivales) + 1;
  }

  // Lógica que se ejecuta al pulsar un cristal
  void _pulsarCristal(int fila, int columna) {
    // Si ya hemos perdido o pulsamos una fila que no es la actual, no hacemos nada
    if (_haPerdido || fila != _filaActual) {
      return;
    }

    // Comprobamos si el cristal pulsado es el resistente
    if (columna == _cristalSeguro[fila]) {
      setState(() {
        _filaActual++;
      });

      // Si ha superado las 8 filas, navegamos a la pantalla Winner
      if (_filaActual == _totalFilas) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const Winner(),
          ),
        );
      }
    } else {
      // Ha pulsado el cristal frágil: se rompe, pierde una vida y vuelve al principio
      setState(() {
        _cristalRoto[fila][columna] = true;
        _intentos--;
        _filaActual = 0;

        // Si nos quedamos sin intentos, marcamos la partida como perdida
        if (_intentos <= 0) {
          _haPerdido = true;
        }
      });
    }
  }

  // Construye un cristal individual usando TextButton (se adapta al tamaño de pantalla)
  Widget _crearCristal(int fila, int columna) {
    final bool estaRoto = _cristalRoto[fila][columna];
    final bool esFilaActiva = (fila == _filaActual && !_haPerdido);

    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          // Si está roto cambia a grey[200] (blanco/claro), si no es grey[500]
          backgroundColor: estaRoto ? Colors.grey[200] : Colors.grey[500],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            // La fila actual donde debemos saltar se resalta con borde rojo
            side: BorderSide(
              color: esFilaActiva ? Colors.red : Colors.black,
              width: esFilaActiva ? 2.0 : 1.5,
            ),
          ),
        ),
        onPressed: () => _pulsarCristal(fila, columna),
        child: const SizedBox.expand(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        centerTitle: true,
        title: const Text('Glass Tile games'),
      ),
      body: Padding(
        // Margen de 50px a izquierda y derecha como indica la documentación
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
        child: Column(
          children: [
            // Generamos las 8 filas de 2 cristales cada una
            for (int fila = 0; fila < _totalFilas; fila++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      _crearCristal(fila, 0),
                      const SizedBox(width: 16),
                      _crearCristal(fila, 1),
                    ],
                  ),
                ),
              ),

            // Zona inferior: imagen del avatar (32px) y vidas restantes (o "Looser")
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/avatars/avatar_${widget.miAvatarId}.png',
                    height: 32,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _haPerdido ? 'Looser' : '$_intentos',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
