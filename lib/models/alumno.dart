class Alumno {
  final String name; // PK de Frappe (el campo "name" interno)
  final String nombre;
  final String apellidos;
  final String email;
  final String? telefono;
  final String? avatarUrl;
  final String? usuario; // Link → User

  const Alumno({
    required this.name,
    required this.nombre,
    required this.apellidos,
    required this.email,
    this.telefono,
    this.avatarUrl,
    this.usuario,
  });

  String get nombreCompleto => '$nombre $apellidos';

  // ── JSON ─────────────────────────────────────────────────────────────────
  factory Alumno.fromJson(Map<String, dynamic> json) => Alumno(
        name: json['name'] as String,
        nombre: json['nombre'] as String,
        apellidos: json['apellidos'] as String,
        email: json['email'] as String,
        telefono: json['telefono'] as String?,
        avatarUrl: json['avatar_url'] as String?,
        usuario: json['usuario'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'nombre': nombre,
        'apellidos': apellidos,
        'email': email,
        if (telefono != null) 'telefono': telefono,
        if (avatarUrl != null) 'avatar_url': avatarUrl,
        if (usuario != null) 'usuario': usuario,
      };
}
