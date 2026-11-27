import 'package:flutter/material.dart';
import 'package:mercadita_4b/modelo/evento.dart';

class ItemEvento extends StatefulWidget {
  final Evento evento;

  const ItemEvento({super.key, required this.evento});

  @override
  State<ItemEvento> createState() => _ItemEventoState();
}

class _ItemEventoState extends State<ItemEvento> {
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(widget.evento.id.toString()),
      background: Container(color: Colors.red),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        SnackBar snackBar = SnackBar(
          content: Text("El evento ha sido eliminado"),
          backgroundColor: Colors.teal,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      },
      child: _listtile(),
    );
  }

  Widget _listtile() {
    return ListTile(
      leading: Radio(value: false),
      title: Text(widget.evento.nombre),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.evento.descripcion),
          widget.evento.fechaInicio != null
              ? Row(
                  children: [
                    Icon(Icons.calendar_month),
                    Text(_fecha(widget.evento.fechaInicio!)),
                  ],
                )
              : Text(""),
        ],
      ),
      trailing: IconButton(
        onPressed: () {
          setState(() {
            widget.evento.destacado = !widget.evento.destacado;
          });
        },
        icon: Icon(widget.evento.destacado ? Icons.star : Icons.star_border),
      ),
    );
  }

  String _fecha(DateTime f) {
    return "${f.day}/${f.month}/${f.year}";
  }
}
