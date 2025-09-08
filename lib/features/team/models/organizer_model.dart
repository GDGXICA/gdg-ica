class OrganizerModel {
  final String nombre;
  final String descripcion;
  final String cargo;
  final String miembroDesde;
  final List<String> responsabilidades;
  final List<String> etiquetas;
  final String username;
  final String nombreCompleto;
  final String imagen;

  OrganizerModel({
    required this.nombre,
    required this.descripcion,
    required this.cargo,
    required this.miembroDesde,
    required this.responsabilidades,
    required this.etiquetas,
    required this.username,
    required this.nombreCompleto,
    required this.imagen,
  });
}