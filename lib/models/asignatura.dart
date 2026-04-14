import 'package:flutter/material.dart';

class Asignatura {
  final String id;
  final String cursoId;  // curso al que pertenece
  final String nombre;
  final String profesor;
  final double progreso;   // 0.0 – 1.0
  final Color color;
  final IconData icono;
  final int materialesCount;
  final int tareasCount;

  const Asignatura({
    required this.id,
    required this.cursoId,
    required this.nombre,
    required this.profesor,
    required this.progreso,
    required this.color,
    required this.icono,
    required this.materialesCount,
    required this.tareasCount,
  });
}
