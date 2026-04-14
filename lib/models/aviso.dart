import 'package:flutter/material.dart';

enum TipoAviso { info, advertencia, entrega, examen }

class Aviso {
  final String id;
  final String titulo;
  final String cuerpo;
  final DateTime fecha;
  final TipoAviso tipo;
  final bool leido;

  const Aviso({
    required this.id,
    required this.titulo,
    required this.cuerpo,
    required this.fecha,
    required this.tipo,
    this.leido = false,
  });

  Color get color {
    switch (tipo) {
      case TipoAviso.info:       return const Color(0xFF06B6D4);
      case TipoAviso.advertencia:return const Color(0xFFF59E0B);
      case TipoAviso.entrega:    return const Color(0xFF4F46E5);
      case TipoAviso.examen:     return const Color(0xFFEF4444);
    }
  }

  IconData get icono {
    switch (tipo) {
      case TipoAviso.info:       return Icons.info_outline_rounded;
      case TipoAviso.advertencia:return Icons.warning_amber_rounded;
      case TipoAviso.entrega:    return Icons.upload_file_rounded;
      case TipoAviso.examen:     return Icons.quiz_rounded;
    }
  }
}
