// lib/datos_prueba.dart
import 'package:mercadita_4b/modelo/producto.dart';

final Map<String, String> usuariosPrueba = {
  'angel': '123456',
  'artesano': '123456',
  'admin@mercadita.com': '123456',
};

List<Producto> productosPrueba = [
  Producto(
    id: 1,
    categoriaId: 1, // <- Agregado para cumplir con el requisito del modelo
    nombre: "Collar de ámbar",
    descripcion: "Pieza artesanal de ámbar de Chiapas",
    precio: 350.00,
    productor: "Taller Los Altos",
    municipio: "Simojovel",
    destacado: true,
  ),
  Producto(
    id: 2,
    categoriaId: 1, // <- Agregado para cumplir con el requisito del modelo
    nombre: "Jarrón de barro",
    descripcion: "Barro pintado a mano",
    precio: 220.00,
    productor: "Doña Rosa",
    municipio: "Amatenango del Valle",
    destacado: false,
  ),
];