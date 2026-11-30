class Movimiento {
  String tipo;
  String descripcion;
  DateTime fecha;

  Movimiento(this.tipo, this.descripcion): fecha = DateTime.now();
}