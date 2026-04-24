import '../models/alumno.dart';
import '../services/frappe_api.dart';

class AlumnoRepository {
  final _api = FrappeApi.instance;

  static const List<String> _fields = [
    'name', 'nombre', 'apellidos', 'email', 'telefono', 'avatar_url', 'usuario'
  ];

  /// Obtiene el perfil del alumno vinculado al usuario Frappe actual.
  Future<Alumno?> getAlumnoDelUsuarioActual(String usuarioEmail) async {
    final list = await _api.getList(
      'alumno',
      filters: [['usuario', '=', usuarioEmail]],
      fields: _fields,
      limit: 1,
    );
    if (list.isEmpty) return null;
    // getList solo devuelve campos básicos; pedimos el doc completo
    final doc = await _api.getDoc('alumno', list.first['name'] as String);
    return Alumno.fromJson(doc);
  }

  Future<Alumno> getAlumno(String name) async {
    final doc = await _api.getDoc('alumno', name);
    return Alumno.fromJson(doc);
  }
}
