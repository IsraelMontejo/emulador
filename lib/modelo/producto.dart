class Producto {
  int id;
  int categoriaId;
  String nombre;
  String descripcion;
  double precio;
  String productor;
  String municipio;
  bool destacado;

  Producto({
    required this.id,
    required this.categoriaId,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.productor,
    required this.municipio,
    required this.destacado,
  });

  static final List<Producto> _todos = _crearProductos();

  static List<Producto> _crearProductos() {
    List<Producto> prods = List.empty(growable: true);
    prods.add(
      Producto(
        id: 1,
        categoriaId: 2,
        nombre: "Collar de ámbar",
        descripcion: "Pieza artesanal de ámbar de Chiapas",
        precio: 350,
        productor: "Taller Los Altos",
        municipio: "Simojovel",
        destacado: true,
      ),
    );
    prods.add(
      Producto(
        id: 2,
        categoriaId: 2,
        nombre: "Jarrón de barro",
        descripcion: "Barro pintado a mano",
        precio: 220,
        productor: "Doña Rosa",
        municipio: "Amatenango del Valle",
        destacado: false,
      ),
    );
    prods.add(
      Producto(
        id: 3,
        categoriaId: 3,
        nombre: "Huipil bordado",
        descripcion: "Tejido en telar de cintura",
        precio: 900,
        productor: "Cooperativa Mujeres Tejedoras",
        municipio: "Zinacantán",
        destacado: true,
      ),
    );
    prods.add(
      Producto(
        id: 4,
        categoriaId: 3,
        nombre: "Bolsa tejida",
        descripcion: "Bolsa de lana de borrego",
        precio: 280,
        productor: "Don Manuel",
        municipio: "Chamula",
        destacado: false,
      ),
    );
    prods.add(
      Producto(
        id: 5,
        categoriaId: 4,
        nombre: "Café de altura",
        descripcion: "Bolsa de 250 g, tostado artesanal",
        precio: 120,
        productor: "Finca El Chavito",
        municipio: "Chenalhó",
        destacado: true,
      ),
    );
    prods.add(
      Producto(
        id: 6,
        categoriaId: 4,
        nombre: "Miel de bumblebe",
        descripcion: "Frasco de 500 ml",
        precio: 150,
        productor: "Apiario San Juan",
        municipio: "Teopisca",
        destacado: false,
      ),
    );
    prods.add(
      Producto(
        id: 7,
        categoriaId: 4,
        nombre: "Hortalizas frescas",
        descripcion: "Paquete de verduras de temporada",
        precio: 60,
        productor: "Huerto Familiar",
        municipio: "San Cristóbal de las Casas",
        destacado: false,
      ),
    );

    return prods;
  }

  // La categoría 1(Destacados) solo muestra los productos destacados...
  static List<Producto> deCategoria(int categoriaId) {
    List<Producto> lista = List.empty(growable: true);
    for (Producto p in _todos) {
      if (categoriaId == 1) {
        if (p.destacado) {
          lista.add(p);
        }
      } else if (p.categoriaId == categoriaId) {
        lista.add(p);
      }
    }

    return lista;
  }
}