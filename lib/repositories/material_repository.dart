import '../models/material_asignatura.dart';
import '../services/frappe_api.dart';

class MaterialRepository {
  final _api = FrappeApi.instance;

  Future<List<MaterialAsignatura>> getMaterialesDeAsignatura(
    String asignaturaName,
  ) async {
    final list = await _api.getList(
      'Material Asignatura',
      filters: [['asignatura', '=', asignaturaName]],
      fields: [
        'name',
        'asignatura',
        'titulo',
        'tipo',
        'archivo',
        'descripcion',
        'orden',
      ],
      limit: 100,
    );

    final materiales = list.map(MaterialAsignatura.fromJson).toList();
    materiales.sort((a, b) {
      final ordenA = a.orden ?? 999999;
      final ordenB = b.orden ?? 999999;
      final porOrden = ordenA.compareTo(ordenB);
      if (porOrden != 0) return porOrden;
      return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
    });
    return materiales;
  }
}
