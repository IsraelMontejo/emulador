class Evento {
  int id;
  String nombre;
  String descripcion;
  DateTime? fechaInicio;
  bool destacado;

  Evento({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.fechaInicio,
    required this.destacado,
  });

  static List<Evento> all() {
    List<Evento> evts = List.empty(growable: true);
    evts.add(
      Evento(
        id: 1,
        nombre: "Reunión de trabajo",
        descripcion: "Para el proyecto de la agenda",
        fechaInicio: DateTime(2026, 09, 27),
        destacado: true,
      ),
    );
    evts.add(
      Evento(
        id: 1,
        nombre: "Limpiar el jardín",
        descripcion: "",
        fechaInicio: null,
        destacado: false,
      ),
    );
    evts.add(
      Evento(
        id: 1,
        nombre: "Tarea de BD",
        descripcion: "Diseño de BD del proyecto integrador",
        fechaInicio: DateTime(2026, 09, 30),
        destacado: true,
      ),
    );
    evts.add(
      Evento(
        id: 1,
        nombre: "Bañar al perro",
        descripcion: "",
        fechaInicio: null,
        destacado: true,
      ),
    );
    evts.add(
      Evento(
        id: 1,
        nombre: "Cualquier cosa",
        descripcion: "",
        fechaInicio: null,
        destacado: false,
      ),
    );

    return evts;
  }
}
