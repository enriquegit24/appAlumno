import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../models/curso.dart';
import '../models/asignatura.dart';
import '../models/aviso.dart';

class MockData {
  // ── Usuario ──────────────────────────────────────────────────────
  static const usuario = Usuario(
    id: 'u001',
    nombre: 'Carlos',
    apellidos: 'Martínez López',
    email: 'carlos.martinez@academia.edu',
    telefono: '+34 612 345 678',
    cursosIds: ['c001', 'c002'], // matriculado en dos cursos
  );

  // ── Cursos ───────────────────────────────────────────────────────
  static const cursos = [
    Curso(
      id: 'c001',
      nombre: 'Técnico Superior en DAM',
      descripcion: 'Desarrollo de Aplicaciones Multiplataforma',
      periodo: '2025 – 2026',
      totalAsignaturas: 6,
    ),
    Curso(
      id: 'c002',
      nombre: 'Oposiciones Administrativo',
      descripcion: 'Preparación para Cuerpo General Administrativo',
      periodo: '2025 – 2026',
      totalAsignaturas: 4,
    ),
  ];

  // Helper para obtener un curso por id
  static Curso cursoPorId(String id) =>
      cursos.firstWhere((c) => c.id == id);

  // Helper para obtener los cursos del alumno
  static List<Curso> get cursosDelAlumno =>
      cursos.where((c) => usuario.cursosIds.contains(c.id)).toList();

  // ── Asignaturas ──────────────────────────────────────────────────
  static final List<Asignatura> asignaturas = [
    // ── DAM ──
    Asignatura(
      id: 'a001', cursoId: 'c001',
      nombre: 'Programación',
      profesor: 'Ana García',
      progreso: 0.72,
      color: const Color(0xFF4F46E5),
      icono: Icons.code_rounded,
      materialesCount: 12, tareasCount: 3,
    ),
    Asignatura(
      id: 'a002', cursoId: 'c001',
      nombre: 'Bases de Datos',
      profesor: 'Luis Fernández',
      progreso: 0.55,
      color: const Color(0xFF06B6D4),
      icono: Icons.storage_rounded,
      materialesCount: 8, tareasCount: 2,
    ),
    Asignatura(
      id: 'a003', cursoId: 'c001',
      nombre: 'Entornos de Desarrollo',
      profesor: 'María Ruiz',
      progreso: 0.90,
      color: const Color(0xFF10B981),
      icono: Icons.terminal_rounded,
      materialesCount: 6, tareasCount: 1,
    ),
    Asignatura(
      id: 'a004', cursoId: 'c001',
      nombre: 'Sistemas Informáticos',
      profesor: 'Pedro Sánchez',
      progreso: 0.40,
      color: const Color(0xFFF59E0B),
      icono: Icons.computer_rounded,
      materialesCount: 10, tareasCount: 4,
    ),
    Asignatura(
      id: 'a005', cursoId: 'c001',
      nombre: 'Lenguajes de Marcas',
      profesor: 'Sara Torres',
      progreso: 0.65,
      color: const Color(0xFFEC4899),
      icono: Icons.html_rounded,
      materialesCount: 7, tareasCount: 2,
    ),
    Asignatura(
      id: 'a006', cursoId: 'c001',
      nombre: 'Acceso a Datos',
      profesor: 'Javier Moreno',
      progreso: 0.30,
      color: const Color(0xFF8B5CF6),
      icono: Icons.cloud_rounded,
      materialesCount: 5, tareasCount: 3,
    ),
    // ── Oposiciones Administrativo ──
    Asignatura(
      id: 'b001', cursoId: 'c002',
      nombre: 'Derecho Constitucional',
      profesor: 'Carmen López',
      progreso: 0.60,
      color: const Color(0xFFDC2626),
      icono: Icons.account_balance_rounded,
      materialesCount: 15, tareasCount: 2,
    ),
    Asignatura(
      id: 'b002', cursoId: 'c002',
      nombre: 'Ofimática',
      profesor: 'Antonio Vega',
      progreso: 0.80,
      color: const Color(0xFF059669),
      icono: Icons.computer_rounded,
      materialesCount: 10, tareasCount: 1,
    ),
    Asignatura(
      id: 'b003', cursoId: 'c002',
      nombre: 'Matemáticas y Estadística',
      profesor: 'Isabel Romero',
      progreso: 0.45,
      color: const Color(0xFFD97706),
      icono: Icons.calculate_rounded,
      materialesCount: 12, tareasCount: 3,
    ),
    Asignatura(
      id: 'b004', cursoId: 'c002',
      nombre: 'Lengua Española',
      profesor: 'Roberto Díaz',
      progreso: 0.70,
      color: const Color(0xFF7C3AED),
      icono: Icons.menu_book_rounded,
      materialesCount: 9, tareasCount: 2,
    ),
  ];

  // Helper: asignaturas de un curso concreto
  static List<Asignatura> asignaturasDeCurso(String cursoId) =>
      asignaturas.where((a) => a.cursoId == cursoId).toList();

  // ── Avisos ───────────────────────────────────────────────────────
  static final List<Aviso> avisos = [
    Aviso(
      id: 'v001',
      titulo: 'Entrega Programación',
      cuerpo: 'Recuerda entregar el proyecto final antes del viernes.',
      fecha: DateTime.now().subtract(const Duration(hours: 2)),
      tipo: TipoAviso.entrega,
    ),
    Aviso(
      id: 'v002',
      titulo: 'Examen Bases de Datos',
      cuerpo: 'El examen de BD se celebrará el próximo martes a las 10:00.',
      fecha: DateTime.now().subtract(const Duration(days: 1)),
      tipo: TipoAviso.examen,
    ),
    Aviso(
      id: 'v003',
      titulo: 'Simulacro Oposiciones',
      cuerpo: 'Simulacro de examen el jueves a las 16:00. Asistencia obligatoria.',
      fecha: DateTime.now().subtract(const Duration(days: 2)),
      tipo: TipoAviso.examen,
    ),
    Aviso(
      id: 'v004',
      titulo: 'Cambio de horario',
      cuerpo: 'La clase de Entornos del miércoles se traslada a las 11:00.',
      fecha: DateTime.now().subtract(const Duration(days: 3)),
      tipo: TipoAviso.advertencia,
    ),
  ];
}
