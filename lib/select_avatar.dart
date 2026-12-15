/*
[X] TODO: Añadir elementos y estilos de la cabecera. 
[X] TODO: Crear y añadir elementos y estilos de un personaje. 
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[X] TODO: Mostrar el mensaje cuando se selecciona un personaje. 
[X] TODO: Funcionalidad del botón de la parte superior derecha.
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
import 'package:flutter_application_cat_game/opponents.dart';

class SelectAvatar extends StatefulWidget {
  // Recibimos el número de rivales elegidos en la pantalla anterior
  final int numRivales;

  const SelectAvatar({Key? key, required this.numRivales}) : super(key: key);

  @override
  State<SelectAvatar> createState() => _SelectAvatarState();
}

class _SelectAvatarState extends State<SelectAvatar> {
  // Guardamos el id del único avatar seleccionado (null si no hay ninguno)
  int? _avatarSeleccionadoId;

  // Método para construir cada círculo de avatar
  Widget _crearItemAvatar(Map<String, dynamic> avatar) {
    final int id = avatar['id'];
    final String nombreCompleto =
        '${avatar['first_name']} ${avatar['last_name']}';
    final bool estaSeleccionado = (_avatarSeleccionadoId == id);

    return GestureDetector(
      // Pulsación larga: seleccionamos este avatar y mostramos un mensaje
      onLongPress: () {
        setState(() {
          _avatarSeleccionadoId = id;
        });

        // Limpiamos mensajes anteriores para que no se acumulen
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Has seleccionado a $nombreCompleto'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      // Doble toque: quitamos la selección si este avatar estaba seleccionado
      onDoubleTap: () {
        if (estaSeleccionado) {
          setState(() {
            _avatarSeleccionadoId = null;
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // Color diferente según esté seleccionado o no
          color: estaSeleccionado
              ? const Color.fromRGBO(176, 32, 77, 1)
              : const Color.fromRGBO(14, 83, 98, 1),
        ),
        child: Center(
          child: Image.asset(
            'assets/avatars/avatar_$id.png',
            width: 64,
          ),
        ),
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
        title: const Text('Choose your avatar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sports_mma, size: 35),
            onPressed: () {
              // Solo dejamos avanzar si el usuario ha elegido un avatar
              if (_avatarSeleccionadoId == null) {
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Mantén pulsado un avatar para seleccionarlo',
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Opponents(
                      numRivales: widget.numRivales,
                      miAvatarId: _avatarSeleccionadoId!,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      // GridView con tamaño máximo de 128px por elemento y separación de 10px
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 128,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: DataAvatar.rawData.length,
        itemBuilder: (context, index) {
          return _crearItemAvatar(DataAvatar.rawData[index]);
        },
      ),
    );
  }
}
