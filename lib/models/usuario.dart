class Usuario {
  final String id;
  final String nombre;
  final String apellidos;
  final String email;
  final String telefono;
  final String? avatarUrl;
  final List<String> cursosIds; // puede estar en varios cursos a la vez

  const Usuario({
    required this.id,
    required this.nombre,
    required this.apellidos,
    required this.email,
    required this.telefono,
    this.avatarUrl,
    required this.cursosIds,
  });

  String get nombreCompleto => '$nombre $apellidos';
}
