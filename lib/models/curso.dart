class Curso {
  final String name; // PK Frappe
  final String nombre;
  final String? descripcion;
  final String periodo;

  const Curso({
    required this.name,
    required this.nombre,
    this.descripcion,
    required this.periodo,
  });

  // ── JSON ─────────────────────────────────────────────────────────────────
  factory Curso.fromJson(Map<String, dynamic> json) => Curso(
        name: json['name'] as String,
        nombre: json['nombre'] as String,
        descripcion: json['descripcion'] as String?,
        periodo: json['periodo'] as String,
      );

  Map<String, dynamic> toJson() => {
        'nombre': nombre,
        if (descripcion != null) 'descripcion': descripcion,
        'periodo': periodo,
      };
}
