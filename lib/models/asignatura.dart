import 'package:flutter/material.dart';

class Asignatura {
  final String name; // PK Frappe
  final String nombre;
  final String curso; // Link → Curso
  final String profesor;
  final String? colorHex; // campo color de Frappe (ej: "#4F46E5")

  const Asignatura({
    required this.name,
    required this.nombre,
    required this.curso,
    required this.profesor,
    this.colorHex,
  });

  /// Color Flutter derivado del campo color de Frappe.
  Color get color {
    if (colorHex != null && colorHex!.isNotEmpty) {
      try {
        final hex = colorHex!.replaceFirst('#', '');
        return Color(int.parse('FF$hex', radix: 16));
      } catch (_) {}
    }
    return const Color(0xFF4F46E5); // indigo por defecto
  }

  // ── JSON ─────────────────────────────────────────────────────────────────
  factory Asignatura.fromJson(Map<String, dynamic> json) => Asignatura(
        name: json['name'] as String,
        nombre: json['nombre'] as String,
        curso: json['curso'] as String,
        profesor: json['profesor'] as String,
        colorHex: json['color'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'nombre': nombre,
        'curso': curso,
        'profesor': profesor,
        if (colorHex != null) 'color': colorHex,
      };
}
