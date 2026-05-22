class MaterialAsignatura {
  final String name; // PK Frappe
  final String asignatura; // Link -> Asignatura
  final String titulo;
  final String tipo;
  final String? archivo;
  final String? descripcion;
  final int? orden;

  const MaterialAsignatura({
    required this.name,
    required this.asignatura,
    required this.titulo,
    required this.tipo,
    this.archivo,
    this.descripcion,
    this.orden,
  });

  bool get tieneArchivo => archivo != null && archivo!.isNotEmpty;

  String get archivoNombre {
    final path = archivo;
    if (path == null || path.isEmpty) return '';
    final uri = Uri.tryParse(path);
    final segmentos = uri?.pathSegments ?? path.split('/');
    if (segmentos.isEmpty) return path;
    return Uri.decodeComponent(segmentos.last);
  }

  factory MaterialAsignatura.fromJson(Map<String, dynamic> json) =>
      MaterialAsignatura(
        name: json['name'] as String,
        asignatura: json['asignatura'] as String,
        titulo: json['titulo'] as String,
        tipo: json['tipo'] as String? ?? 'Archivo',
        archivo: json['archivo'] as String?,
        descripcion: json['descripcion'] as String?,
        orden: _parseOrden(json['orden']),
      );

  static int? _parseOrden(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
