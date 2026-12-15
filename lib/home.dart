/*
[X] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[X] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Estilo de los campos de entrada cambian cuando tienen el foco. 
[X] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre 
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre 
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
    debe estar comprendida entre 18 y 100 ambos inclusive. 
    El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir funcionalidad al botón.
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/terms_conditions.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Clave global para poder validar todo el formulario a la vez
  final _formKey = GlobalKey<FormState>();

  // Función auxiliar para no repetir el estilo de los 3 campos de texto
  InputDecoration _estiloCampo(String etiqueta) {
    return InputDecoration(
      labelText: etiqueta,
      labelStyle: const TextStyle(color: Colors.black),
      // Cuando NO tiene el foco se muestra como una caja con borde negro
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 1.5),
      ),
      // Cuando SÍ tiene el foco cambia a solo una línea inferior
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 1.5),
      ),
      // Bordes cuando hay un error de validación
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      // Center + SingleChildScrollView para centrar todo y evitar overflow con el teclado
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logotipo principal de la aplicación
              Image.asset(
                'assets/images/logo.png',
                width: 250,
              ),

              // Grupo de los 3 campos de entrada y el botón con margen de 50px en todos los lados
              Padding(
                padding: const EdgeInsets.all(50),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Campo 1: First Name
                      TextFormField(
                        keyboardType: TextInputType.name,
                        decoration: _estiloCampo('First Name'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Introduce tu nombre';
                          }
                          // Según la documentación debe tener entre 3 y 10 caracteres
                          if (value.trim().length < 3 ||
                              value.trim().length > 10) {
                            return 'Debe tener entre 3 y 10 caracteres';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 10),

                      // Campo 2: Last Name
                      TextFormField(
                        keyboardType: TextInputType.name,
                        decoration: _estiloCampo('Last Name'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Introduce tu apellido';
                          }
                          // Según la documentación debe tener entre 3 y 10 caracteres
                          if (value.trim().length < 3 ||
                              value.trim().length > 10) {
                            return 'Debe tener entre 3 y 10 caracteres';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 10),

                      // Campo 3: Age
                      TextFormField(
                        keyboardType: TextInputType.number,
                        decoration: _estiloCampo('Age'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Introduce tu edad';
                          }
                          // Intentamos convertir el texto a número entero
                          final edad = int.tryParse(value.trim());
                          if (edad == null) {
                            return 'Introduce un número válido';
                          }
                          if (edad < 18 || edad > 100) {
                            return 'La edad debe estar entre 18 y 100';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Botón Go!! para validar y pasar a la siguiente pantalla
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromRGBO(239, 56, 103, 1),
                          foregroundColor: Colors.black,
                        ),
                        icon: const Icon(
                          Icons.gamepad,
                          color: Colors.blueAccent,
                        ),
                        label: const Text('Go!!'),
                        onPressed: () {
                          // Si todos los campos son válidos, navegamos a Términos y condiciones
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const TermsConditions(),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
