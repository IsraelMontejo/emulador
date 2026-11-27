// lib/vista/item_producto.dart
import 'package:flutter/material.dart';
import 'package:mercadita_4b/estilo.dart';
import 'package:mercadita_4b/modelo/producto.dart';

class ItemProducto extends StatefulWidget {
  final Producto producto;

  const ItemProducto({super.key, required this.producto});

  @override
  State<ItemProducto> createState() => _ItemProductoState();
}

class _ItemProductoState extends State<ItemProducto> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      color: Estilo.colorMarronRojizo, // Fondo sólido
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(
          color: Estilo.colorAmarilloMostaza,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Ícono del producto con contenedor
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Estilo.colorVerdeFuerte,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.storefront,
                color: Estilo.colorAmarilloMostaza,
                size: 32,
              ),
            ),
            const SizedBox(width: 14),

            // Información principal
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.producto.nombre,
                    style: Estilo.textoNormal.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.producto.descripcion,
                    style: Estilo.textoChico,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // Productor y Municipio
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14, color: Estilo.colorAmarilloMostaza),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          "${widget.producto.productor} · ${widget.producto.municipio}",
                          style: Estilo.textoChico.copyWith(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Precio
                  Text(
                    "\$${widget.producto.precio.toStringAsFixed(2)}",
                    style: Estilo.textoPrecio.copyWith(fontSize: 18),
                  ),
                ],
              ),
            ),

            // Botón de Destacado / Favorito
            IconButton(
              onPressed: () {
                setState(() {
                  widget.producto.destacado = !widget.producto.destacado;
                });
              },
              icon: Icon(
                widget.producto.destacado ? Icons.star : Icons.star_border,
                color: Estilo.colorAmarilloMostaza,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }
}