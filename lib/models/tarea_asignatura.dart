class TareaAsignatura {
  final String name; // PK Frappe
  final String asignatura; // Link -> Asignatura
  final String titulo;
  final String? descripcion;
  final DateTime? fechaEntrega;
  final String estadoPublicacion;
  final bool activa;

  const TareaAsignatura({
    required this.name,
    required this.asignatura,
    required this.titulo,
    this.descripcion,
    this.fechaEntrega,
    required this.estadoPublicacion,
    required this.activa,
  });

  bool get tieneDescripcion => descripcion != null && descripcion!.trim().isNotEmpty;

  factory TareaAsignatura.fromJson(Map<String, dynamic> json) => TareaAsignatura(
        name: json['name'] as String,
        asignatura: _firstText(json, ['asignatura']) ?? '',
        titulo: _firstText(json, ['titulo', 'nombre', 'tarea']) ?? 'Sin titulo',
        descripcion: _firstText(json, ['descripcion', 'observaciones']),
        fechaEntrega: _parseDateTime(
          _firstValue(json, ['fecha_entrega', 'fecha_de_entrega', 'fecha']),
        ),
        estadoPublicacion:
            _firstText(json, ['estado_publicacion', 'estado']) ?? 'Publicada',
        activa: _parseBool(_firstValue(json, ['activa', 'activo'])),
      );

  static DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString());
  }

  static bool _parseBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value.toString().trim().toLowerCase();
    return text == '1' || text == 'true' || text == 'yes';
  }

  static dynamic _firstValue(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    for (final key in keys) {
      if (json.containsKey(key) && json[key] != null) return json[key];
    }
    return null;
  }

  static String? _firstText(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    final value = _firstValue(json, keys);
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

}
