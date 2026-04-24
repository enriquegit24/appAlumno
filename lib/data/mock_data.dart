import '../models/alumno.dart';
import '../models/curso.dart';
import '../models/asignatura.dart';
import '../models/aviso.dart';

/// Datos de prueba estáticos para desarrollo sin backend.
/// Los campos están alineados con los nuevos modelos Frappe.
class MockData {
  // ── Alumno ─────────────────────────────────────────────────────────
  static const alumno = Alumno(
    name: 'mock-alumno-001',
    nombre: 'Carlos',
    apellidos: 'Martínez López',
    email: 'carlos.martinez@academia.edu',
    telefono: '+34 612 345 678',
    usuario: 'carlos.martinez@academia.edu',
  );

  // ── Cursos ──────────────────────────────────────────────────────────
  static const cursos = [
    Curso(
      name: 'c001',
      nombre: 'Técnico Superior en DAM',
      descripcion: 'Desarrollo de Aplicaciones Multiplataforma',
      periodo: '2025 – 2026',
    ),
    Curso(
      name: 'c002',
      nombre: 'Oposiciones Administrativo',
      descripcion: 'Preparación para Cuerpo General Administrativo',
      periodo: '2025 – 2026',
    ),
  ];

  static Curso cursoPorName(String name) =>
      cursos.firstWhere((c) => c.name == name);

  // ── Asignaturas ─────────────────────────────────────────────────────
  static final List<Asignatura> asignaturas = [
    // DAM
    Asignatura(name: 'a001', nombre: 'Programación',        curso: 'c001', profesor: 'Ana García',     colorHex: '#4F46E5'),
    Asignatura(name: 'a002', nombre: 'Bases de Datos',      curso: 'c001', profesor: 'Luis Fernández', colorHex: '#06B6D4'),
    Asignatura(name: 'a003', nombre: 'Entornos Dev',        curso: 'c001', profesor: 'María Ruiz',     colorHex: '#10B981'),
    Asignatura(name: 'a004', nombre: 'Sistemas Info.',      curso: 'c001', profesor: 'Pedro Sánchez',  colorHex: '#F59E0B'),
    Asignatura(name: 'a005', nombre: 'Lenguajes de Marcas', curso: 'c001', profesor: 'Sara Torres',    colorHex: '#EC4899'),
    Asignatura(name: 'a006', nombre: 'Acceso a Datos',      curso: 'c001', profesor: 'Javier Moreno',  colorHex: '#8B5CF6'),
    // Oposiciones
    Asignatura(name: 'b001', nombre: 'Derecho Constitucional', curso: 'c002', profesor: 'Carmen López',   colorHex: '#DC2626'),
    Asignatura(name: 'b002', nombre: 'Ofimática',              curso: 'c002', profesor: 'Antonio Vega',   colorHex: '#059669'),
    Asignatura(name: 'b003', nombre: 'Matemáticas',            curso: 'c002', profesor: 'Isabel Romero',  colorHex: '#D97706'),
    Asignatura(name: 'b004', nombre: 'Lengua Española',        curso: 'c002', profesor: 'Roberto Díaz',   colorHex: '#7C3AED'),
  ];

  static List<Asignatura> asignaturasDeCurso(String cursoName) =>
      asignaturas.where((a) => a.curso == cursoName).toList();

  // ── Avisos ──────────────────────────────────────────────────────────
  static final List<Aviso> avisos = [
    const Aviso(name: 'v001', titulo: 'Entrega Programación',  cuerpo: 'Entrega el proyecto final antes del viernes.'),
    const Aviso(name: 'v002', titulo: 'Examen Bases de Datos', cuerpo: 'El examen de BD es el próximo martes a las 10:00.'),
    const Aviso(name: 'v003', titulo: 'Simulacro Oposiciones', cuerpo: 'Simulacro el jueves a las 16:00. Asistencia obligatoria.'),
    const Aviso(name: 'v004', titulo: 'Cambio de horario',     cuerpo: 'La clase de Entornos del miércoles pasa a las 11:00.'),
  ];
}
