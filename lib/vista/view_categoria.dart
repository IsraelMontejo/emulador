import 'package:flutter/material.dart';
import 'package:mercadita_4b/estilo.dart';
import 'package:mercadita_4b/modelo/categoria.dart';
import 'package:mercadita_4b/modelo/producto.dart';
import 'package:mercadita_4b/vista/item_producto.dart';

class ViewCategoria extends StatefulWidget {
  const ViewCategoria({super.key, required this.c});

  final Categoria c;

  @override
  State<ViewCategoria> createState() => _ViewCategoriaState();
}

class _ViewCategoriaState extends State<ViewCategoria> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [_titulo(), Expanded(child: _lista())]);
  }

  Widget _titulo() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        widget.c.nombre,
        style: Estilo.textoTitulo.copyWith(color: Color(widget.c.color)),
      ),
    );
  }

  Widget _lista() {
    List<Producto> productos = Producto.deCategoria(widget.c.id);

    return ListView.builder(
      itemCount: productos.length,
      itemBuilder: (context, index) {
        Producto p = productos.elementAt(index);
        return ItemProducto(producto: p);
      },
    );
  }
}