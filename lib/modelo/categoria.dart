class Categoria {
  int id;
  String nombre;
  int color;
  String descripcion;

  Categoria({required this.id, required this.nombre, required this.color, required this.descripcion});

  static List<Categoria> all() {
    List<Categoria> cats = List.empty(growable: true);
    cats.add(Categoria(id: 1, nombre: "Medicina", color: 0xFFF2AE2E, descripcion:"Medicina tradicional" ));
    cats.add(Categoria(id: 2, nombre: "Artesanías", color: 0xFFC8A2C8, descripcion:"Bordados"));

    return cats;
  }
}