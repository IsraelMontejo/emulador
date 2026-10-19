class Categoria {
  int id;
  String nombre;
  int color;

  Categoria({required this.id, required this.nombre, required this.color});

  static List<Categoria> all() {
    List<Categoria> cats = List.empty(growable: true);
    cats.add(Categoria(id: 1, nombre: "Destacados", color: 0xFFB13366));
    cats.add(Categoria(id: 2, nombre: "Casa", color: 0xFF57A693));
    cats.add(Categoria(id: 3, nombre: "Trabajo", color: 0xFF1212C9));

    return cats;
  }
}
