class Categoria {
  int id;
  String nombre;
  int color;

  Categoria({required this.id, required this.nombre, required this.color});

  static List<Categoria> all() {
    List<Categoria> cats = List.empty(growable: true);
    cats.add(Categoria(id: 1, nombre: "Destacados", color: 0xFFF2AE2E));
    cats.add(Categoria(id: 2, nombre: "Artesanías", color: 0xFFC8A2C8));
    cats.add(Categoria(id: 3, nombre: "Textiles", color: 0xFF6FBF1F));
    cats.add(Categoria(id: 4, nombre: "Frutas y verduras", color: 0xFFF6F3F5));

    return cats;
  }
}