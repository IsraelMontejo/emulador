import 'package:flutter/material.dart';
import 'package:mercadita_4b/estilo.dart';

AppBar appbar(BuildContext context, String title) {
  return AppBar(
    backgroundColor: Estilo.colorVerdeFuerte,
    foregroundColor: Estilo.colorBlancoSuave,
    title: Text(title),
    actions: [
      IconButton(
        icon: Icon(Icons.person),
        onPressed: () {
          Navigator.pushNamed(context,'/login');
        }
      ),
    ],
  );
}