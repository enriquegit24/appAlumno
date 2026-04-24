import '../models/aviso.dart';
import '../services/frappe_api.dart';

class AvisoRepository {
  final _api = FrappeApi.instance;

  Future<List<Aviso>> getAvisos({int limit = 20}) async {
    final list = await _api.getList(
      'Aviso',
      fields: ['name', 'aviso', 'cuerpo'],
      limit: limit,
    );
    return list.map(Aviso.fromJson).toList();
  }
}
