import '../models/curso.dart';
import '../models/asignatura.dart';
import '../models/matricula.dart';
import '../services/frappe_api.dart';

class CursoRepository {
  final _api = FrappeApi.instance;

  /// Devuelve los cursos en los que está matriculado un alumno.
  Future<List<Curso>> getCursosDeAlumno(String alumnoName) async {
    // 1. Obtenemos las matrículas del alumno
    final matriculas = await _api.getList(
      'Matricula',
      filters: [
        ['alumno', '=', alumnoName],
        ['estado', '=', 'Activa'],
      ],
      fields: ['name', 'alumno', 'curso', 'fecha_matricula', 'estado'],
      limit: 50,
    );

    if (matriculas.isEmpty) return [];

    // 2. Para cada matrícula obtenemos el Curso completo
    final cursos = <Curso>[];
    for (final m in matriculas) {
      try {
        final doc = await _api.getDoc('Curso', m['curso'] as String);
        cursos.add(Curso.fromJson(doc));
      } catch (_) {}
    }
    return cursos;
  }

  Future<Curso> getCurso(String name) async {
    final doc = await _api.getDoc('Curso', name);
    return Curso.fromJson(doc);
  }

  /// Devuelve las asignaturas de un curso.
  Future<List<Asignatura>> getAsignaturasDeCurso(String cursoName) async {
    final list = await _api.getList(
      'Asignatura',
      filters: [['curso', '=', cursoName]],
      fields: ['name', 'nombre', 'curso', 'profesor', 'color'],
      limit: 50,
    );
    return list.map(Asignatura.fromJson).toList();
  }

  Future<List<Matricula>> getMatriculasDeAlumno(String alumnoName) async {
    final list = await _api.getList(
      'Matricula',
      filters: [['alumno', '=', alumnoName]],
      fields: ['name', 'alumno', 'curso', 'fecha_matricula', 'estado'],
      limit: 50,
    );
    return list.map(Matricula.fromJson).toList();
  }
}
