import 'package:flutter/material.dart';

class Aviso {
  final String name; // PK Frappe
  final String titulo;  // campo "aviso" en Frappe
  final String cuerpo;

  const Aviso({
    required this.name,
    required this.titulo,
    required this.cuerpo,
  });

  // ── JSON ─────────────────────────────────────────────────────────────────
  factory Aviso.fromJson(Map<String, dynamic> json) => Aviso(
        name: json['name'] as String,
        titulo: json['aviso'] as String,
        cuerpo: json['cuerpo'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'aviso': titulo,
        'cuerpo': cuerpo,
      };

  // ── UI helpers ────────────────────────────────────────────────────────────
  Color get color => const Color(0xFF06B6D4);
  IconData get icono => Icons.info_outline_rounded;
}
