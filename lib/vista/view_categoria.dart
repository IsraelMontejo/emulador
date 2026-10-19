import 'package:flutter/material.dart';
import 'package:emulador/modelo/categoria.dart';
import 'package:emulador/modelo/evento.dart';
import 'package:emulador/vista/item_evento.dart';

class ViewCategoria extends StatefulWidget {
  const ViewCategoria({super.key, required this.c});

  final Categoria c;

  @override
  State<ViewCategoria> createState() => _ViewCategoriaState();
}

class _ViewCategoriaState extends State<ViewCategoria> {
  final List<Evento> _eventos = Evento.all();

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _body(), floatingActionButton: _button());
  }

  Widget _body() {
    return Column(children: [_titulo(), _lista()]);
  }

  Widget _titulo() {
    return Text(
      widget.c.nombre,
      style: TextStyle(color: Color(widget.c.color), fontSize: 30),
    );
  }

  Widget _button() {
    return IconButton(
      onPressed: null,
      icon: Icon(Icons.add, color: Colors.white, size: 30),
      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.grey)),
    );
  }

  Widget _lista() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: _eventos.length,
      itemBuilder: (context, index) {
        Evento e = _eventos.elementAt(index);
        return ItemEvento(evento: e);
      },
    );
  }
}
