import 'package:flutter/material.dart';
import 'package:mercadita_4b/estilo.dart';
import 'package:mercadita_4b/vista/appbar.dart';
import 'package:mercadita_4b/prueba.dart';
import 'package:mercadita_4b/modelo/sesion.dart';
class ViewLogin extends StatefulWidget {
  const ViewLogin({super.key});

  @override
  State<ViewLogin> createState() => _ViewLoginState();
}

class _ViewLoginState extends State<ViewLogin> {
  final _formKey = GlobalKey<FormState>();
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _iniciarSesion() {
    if (_formKey.currentState!.validate()) {
      String usuarioIngresado = _usuarioController.text.trim();
      String passwordIngresado = _passwordController.text.trim();

      // Verificamos si existe en nuestro mapa de prueba
      if (usuariosPrueba.containsKey(usuarioIngresado) &&
          usuariosPrueba[usuarioIngresado] == passwordIngresado) {
        
        Sesion.cambiarEstado(true);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("¡Bienvenido, $usuarioIngresado!"),
            backgroundColor: Estilo.colorVerdeLima,
          ),
        );

        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Usuario o contraseña incorrectos"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Estilo.colorLilaClasico,
      appBar: appbar(context, 'Iniciar Sesión'),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icon.png',
                    height: 90,
                    width: 90,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "La Mercadita",
                    style: Estilo.textoTitulo.copyWith(
                      color: Estilo.colorBlancoSuave,
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextFormField(
                    controller: _usuarioController,
                    style: TextStyle(color: Estilo.colorBlancoSuave),
                    decoration: InputDecoration(
                      labelText: 'Correo o Usuario',
                      labelStyle: TextStyle(
                        color: Estilo.colorBlancoSuave,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Estilo.colorBlancoSuave),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Estilo.colorVerdeFuerte, width: 2),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor ingresa tu usuario';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    style: TextStyle(color: Estilo.colorBlancoSuave),
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      labelStyle: TextStyle(
                        color: Estilo.colorBlancoSuave,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Estilo.colorBlancoSuave),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Estilo.colorVerdeFuerte, width: 2),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor ingresa tu contraseña';
                      }
                      if (value.length < 6) {
                        return 'La contraseña debe tener al menos 6 caracteres';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Estilo.colorVerdeFuerte,
                      foregroundColor: Estilo.colorBlancoSuave,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: _iniciarSesion,
                    child: Text('Entrar', style: Estilo.textoNormal),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}