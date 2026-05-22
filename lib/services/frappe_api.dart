import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

/// Servicio singleton para comunicarse con la API REST de Frappe.
///
/// Usa autenticación por sesión (cookie sid) que devuelve Frappe
/// al hacer login con usuario y contraseña.
class FrappeApi {
  FrappeApi._();
  static final FrappeApi instance = FrappeApi._();

  // ── Configuración ────────────────────────────────────────────────────────
  static const String _baseUrl = 'http://192.168.127.137:8000';
  String get baseUrl => _baseUrl;

  /// Cookie de sesión devuelta por Frappe tras el login.
  String? _sid;

  bool get isLoggedIn => _sid != null && _sid != 'Guest';

  // ── Headers comunes ──────────────────────────────────────────────────────
  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (_sid != null) 'Cookie': 'sid=$_sid',
      };

  // ── Auth ─────────────────────────────────────────────────────────────────

  /// Inicia sesión en Frappe. Lanza [Exception] si las credenciales fallan.
  Future<void> login(String username, String password) async {
    final uri = Uri.parse('$_baseUrl/api/method/login');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: jsonEncode({'usr': username, 'pwd': password}),
    );

    if (response.statusCode == 200) {
      // Extraemos el sid de la cabecera Set-Cookie
      final setCookie = response.headers['set-cookie'] ?? '';
      final sidMatch = RegExp(r'sid=([^;]+)').firstMatch(setCookie);
      _sid = sidMatch?.group(1);

      // Si tenemos un sid válido (no vacío y no 'Guest'), el login fue correcto
      // independientemente del mensaje devuelto (puede variar según idioma/versión)
      if (_sid != null && _sid!.isNotEmpty && _sid != 'Guest') return;

      // Si no hay sid, comprobamos el mensaje como fallback
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final msg = body['message']?.toString() ?? '';
      if (msg.isNotEmpty && !msg.toLowerCase().contains('invalid')) return;
    }

    throw Exception('Credenciales incorrectas (${response.statusCode})');
  }

  /// Cierra la sesión en Frappe y limpia el sid local.
  Future<void> logout() async {
    try {
      await http.get(
        Uri.parse('$_baseUrl/api/method/logout'),
        headers: _headers,
      );
    } finally {
      _sid = null;
    }
  }

  // ── CRUD genérico ────────────────────────────────────────────────────────

  /// Obtiene un documento por DocType y nombre (PK).
  Future<Map<String, dynamic>> getDoc(String doctype, String name) async {
    final uri = Uri.parse('$_baseUrl/api/resource/$doctype/${Uri.encodeComponent(name)}');
    final response = await http.get(uri, headers: _headers);
    _checkStatus(response);
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }

  /// Lista documentos de un DocType con filtros y campos opcionales.
  Future<List<Map<String, dynamic>>> getList(
    String doctype, {
    List<List<String>> filters = const [],
    List<String> fields = const ['name'],
    int limit = 20,
  }) async {
    final params = {
      'fields': jsonEncode(fields),
      if (filters.isNotEmpty) 'filters': jsonEncode(filters),
      'limit_page_length': '$limit',
    };
    final uri = Uri.parse('$_baseUrl/api/resource/$doctype').replace(queryParameters: params);
    final response = await http.get(uri, headers: _headers);
    _checkStatus(response);
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return List<Map<String, dynamic>>.from(body['data'] as List);
  }

  /// Crea un nuevo documento en Frappe.
  Future<Map<String, dynamic>> createDoc(
      String doctype, Map<String, dynamic> data) async {
    final uri = Uri.parse('$_baseUrl/api/resource/$doctype');
    final response = await http.post(
      uri,
      headers: _headers,
      body: jsonEncode({'data': data..['doctype'] = doctype}),
    );
    _checkStatus(response);
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }

  /// Actualiza campos de un documento existente.
  Future<Map<String, dynamic>> updateDoc(
      String doctype, String name, Map<String, dynamic> data) async {
    final uri = Uri.parse('$_baseUrl/api/resource/$doctype/${Uri.encodeComponent(name)}');
    final response = await http.put(
      uri,
      headers: _headers,
      body: jsonEncode({'data': data}),
    );
    _checkStatus(response);
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }

  Future<Uint8List> downloadFile(String fileUrl) async {
    final response = await http.get(
      Uri.parse(resolveUrl(fileUrl)),
      headers: _headers,
    );
    _checkStatus(response);
    return response.bodyBytes;
  }

  // ── Métodos whitelisted ──────────────────────────────────────────────────

  /// Llama a un método Python expuesto con @frappe.whitelist().
  Future<dynamic> callMethod(String method,
      {Map<String, dynamic> params = const {}}) async {
    final uri = Uri.parse('$_baseUrl/api/method/$method');
    final response = await http.post(
      uri,
      headers: _headers,
      body: jsonEncode(params),
    );
    _checkStatus(response);
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['message'];
  }

  // ── Helpers ──────────────────────────────────────────────────────────────
  String resolveUrl(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }
    if (path.startsWith('/')) {
      return '$_baseUrl$path';
    }
    return '$_baseUrl/$path';
  }

  void _checkStatus(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      String msg = 'Error ${response.statusCode}';
      try {
        final body = jsonDecode(response.body);
        msg = body['exception'] ?? body['_server_messages'] ?? msg;
      } catch (_) {}
      throw Exception(msg);
    }
  }
}
