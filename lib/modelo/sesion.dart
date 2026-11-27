class Sesion {
  static bool _logueado = false;

  static bool get logueado => _logueado;

  static void cambiarEstado(bool estado) {
    _logueado = estado;
  }
}
