import '../models/tarea_asignatura.dart';
import '../services/frappe_api.dart';

class TareaRepository {
  final _api = FrappeApi.instance;

  Future<List<TareaAsignatura>> getTareasDeAsignatura(
    String asignaturaName,
  ) async {
    final list = await _api.getList(
      'Tarea Asignatura',
      filters: [
        ['asignatura', '=', asignaturaName],
      ],
      fields: ['name'],
      limit: 100,
    );

    final docs = await Future.wait(
      list.map((item) => _api.getDoc('Tarea Asignatura', item['name'] as String)),
    );

    final tareas = docs
        .map(TareaAsignatura.fromJson)
        .where((tarea) => tarea.activa)
        .toList();
    tareas.sort((a, b) {
      final fechaA = a.fechaEntrega ?? DateTime(9999);
      final fechaB = b.fechaEntrega ?? DateTime(9999);
      final porFecha = fechaA.compareTo(fechaB);
      if (porFecha != 0) return porFecha;
      return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
    });
    return tareas;
  }
}
