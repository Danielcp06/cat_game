/*
[X] TODO: Añadir elementos y estilos de la cabecera. 
[X] TODO: Crear y añadir elementos y estilos de un personaje. 
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[X] TODO: Actualizar contador situado en la parte superior derecha. 
[X] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos. 
[X] TODO: Mostrar el boton para pasar a la siguiente pantalla. 
[X] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll. 
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
import 'package:flutter_application_cat_game/glass_tile_game.dart';

class Opponents extends StatefulWidget {
  final int numRivales;
  final int miAvatarId;

  const Opponents({
    Key? key,
    required this.numRivales,
    required this.miAvatarId,
  }) : super(key: key);

  @override
  State<Opponents> createState() => _OpponentsState();
}

class _OpponentsState extends State<Opponents> {
  // Lista de personajes disponibles (todos menos el que elegimos nosotros)
  late List<Map<String, dynamic>> _personajesDisponibles;

  // Guardamos aquí los IDs seleccionados para que al hacer scroll no se pierda el estilo
  final List<int> _rivalesSeleccionados = [];

  @override
  void initState() {
    super.initState();
    // Filtramos la lista original quitando nuestro propio avatar
    _personajesDisponibles = DataAvatar.rawData
        .where((personaje) => personaje['id'] != widget.miAvatarId)
        .toList();
  }

  // Construye la tarjeta de 300x300 de cada posible rival
  Widget _crearTarjetaRival(Map<String, dynamic> personaje) {
    final int id = personaje['id'];
    final bool estaSeleccionado = _rivalesSeleccionados.contains(id);

    return GestureDetector(
      // Un toque: seleccionamos al rival si todavía no hemos llegado al límite
      onTap: () {
        if (!estaSeleccionado) {
          if (_rivalesSeleccionados.length < widget.numRivales) {
            setState(() {
              _rivalesSeleccionados.add(id);
            });
          } else {
            // Si ya hemos elegido el máximo de rivales, mostramos un aviso
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Solo puedes seleccionar ${widget.numRivales} rivales',
                ),
                duration: const Duration(seconds: 2),
              ),
            );
          }
        }
      },
      // Doble toque: descartamos al rival
      onDoubleTap: () {
        if (estaSeleccionado) {
          setState(() {
            _rivalesSeleccionados.remove(id);
          });
        }
      },
      child: Container(
        width: 300,
        height: 300,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        // Cambia de color según esté seleccionado o no
        color: estaSeleccionado
            ? const Color.fromRGBO(176, 32, 77, 1)
            : const Color.fromRGBO(14, 83, 98, 1),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Nombre del personaje: "I'm Nombre"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                "I'm ${personaje['first_name']}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey[300],
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Apellido del personaje
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                '${personaje['last_name']}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.teal[500],
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Spacer(),

            // Parte inferior: imagen del avatar a la izquierda y trabajo + edad a la derecha
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/avatars/avatar_$id.png',
                  width: 160,
                  height: 160,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 5, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${personaje['job_title']}',
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${personaje['age']}',
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Comprobamos si ya se han elegido todos los rivales
    final bool todosSeleccionados =
        _rivalesSeleccionados.length == widget.numRivales;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        centerTitle: true,
        title: const Text('Choose yours opponents'),
        actions: [
          // Contador de rivales seleccionados arriba a la derecha (ej: 1/6)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${_rivalesSeleccionados.length}/${widget.numRivales}',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lista horizontal de tarjetas de 300px de alto
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _personajesDisponibles.length,
                itemBuilder: (context, index) {
                  return _crearTarjetaRival(_personajesDisponibles[index]);
                },
              ),
            ),

            const SizedBox(height: 10),

            // Botón con estilos por defecto que aparece al seleccionar todos los rivales
            if (todosSeleccionados)
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GlassTileGame(
                        miAvatarId: widget.miAvatarId,
                        numRivales: widget.numRivales,
                      ),
                    ),
                  );
                },
                child: const Text('Here we go!!'),
              ),
          ],
        ),
      ),
    );
  }
}
