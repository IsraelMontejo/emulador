import 'package:mercadita_4b/modelo/categoria.dart';
import 'package:flutter/material.dart';

class ViewCategorias extends StatefulWidget {
  const ViewCategorias({super.key, required this.title});

  final String title;

  @override
  State<ViewCategorias> createState() => _ViewCategorias();
}

class _ViewCategorias extends State<ViewCategorias> {
  List<Categoria> categorias = Categoria.all();

  @override
  Widget build(BuildContext context) {
    return Text("CATEGORIAS");
  }
}