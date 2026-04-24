import 'package:flutter/foundation.dart';
import '../models/curso.dart';
import '../models/asignatura.dart';
import '../models/aviso.dart';
import '../repositories/curso_repository.dart';
import '../repositories/aviso_repository.dart';

enum DashboardStatus { inicial, cargando, listo, error }

/// Carga y expone los datos del dashboard: cursos, asignaturas y avisos
/// del alumno actualmente logueado.
class DashboardProvider extends ChangeNotifier {
  final _cursoRepo = CursoRepository();
  final _avisoRepo = AvisoRepository();

  DashboardStatus _status = DashboardStatus.inicial;
  String? _error;

  // Datos cargados
  List<Curso> _cursos = [];
  Map<String, List<Asignatura>> _asignaturasPorCurso = {};
  List<Aviso> _avisos = [];

  DashboardStatus get status => _status;
  String? get error => _error;
  List<Curso> get cursos => _cursos;
  List<Aviso> get avisos => _avisos;
  bool get isLoading => _status == DashboardStatus.cargando;

  List<Asignatura> asignaturasDe(String cursoName) =>
      _asignaturasPorCurso[cursoName] ?? [];

  /// Carga todos los datos del alumno desde Frappe.
  /// Llamar tras el login pasando el alumnoName (PK del alumno en Frappe).
  Future<void> cargar(String alumnoName) async {
    if (_status == DashboardStatus.cargando) return;

    _status = DashboardStatus.cargando;
    _error = null;
    notifyListeners();

    try {
      // 1. Cursos en los que está matriculado
      _cursos = await _cursoRepo.getCursosDeAlumno(alumnoName);

      // 2. Asignaturas de cada curso (en paralelo)
      final futures = _cursos.map(
        (c) => _cursoRepo.getAsignaturasDeCurso(c.name),
      );
      final resultados = await Future.wait(futures);
      _asignaturasPorCurso = {
        for (var i = 0; i < _cursos.length; i++)
          _cursos[i].name: resultados[i],
      };

      // 3. Avisos generales
      _avisos = await _avisoRepo.getAvisos(limit: 10);

      _status = DashboardStatus.listo;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      _status = DashboardStatus.error;
    }

    notifyListeners();
  }

  void reset() {
    _status = DashboardStatus.inicial;
    _cursos = [];
    _asignaturasPorCurso = {};
    _avisos = [];
    _error = null;
    notifyListeners();
  }
}
