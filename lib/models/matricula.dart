class Matricula {
  final String name; // PK Frappe
  final String alumno; // Link → alumno
  final String curso;  // Link → Curso
  final DateTime fechaMatricula;
  final String estado; // Select: Activa / Baja / Completada …

  const Matricula({
    required this.name,
    required this.alumno,
    required this.curso,
    required this.fechaMatricula,
    required this.estado,
  });

  // ── JSON ─────────────────────────────────────────────────────────────────
  factory Matricula.fromJson(Map<String, dynamic> json) => Matricula(
        name: json['name'] as String,
        alumno: json['alumno'] as String,
        curso: json['curso'] as String,
        fechaMatricula: DateTime.parse(json['fecha_matricula'] as String),
        estado: json['estado'] as String,
      );

  Map<String, dynamic> toJson() => {
        'alumno': alumno,
        'curso': curso,
        'fecha_matricula':
            '${fechaMatricula.year}-${fechaMatricula.month.toString().padLeft(2, '0')}-${fechaMatricula.day.toString().padLeft(2, '0')}',
        'estado': estado,
      };
}
