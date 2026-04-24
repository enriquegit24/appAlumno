import 'package:flutter/foundation.dart';
import '../models/alumno.dart';
import '../services/frappe_api.dart';
import '../repositories/alumno_repository.dart';

enum AuthStatus { inicial, cargando, autenticado, error }

/// Provider de autenticación. Gestiona el login/logout contra Frappe
/// y expone el perfil del alumno logueado.
class AuthProvider extends ChangeNotifier {
  final _api = FrappeApi.instance;
  final _alumnoRepo = AlumnoRepository();

  AuthStatus _status = AuthStatus.inicial;
  Alumno? _alumno;
  String? _errorMessage;
  String? _usuarioEmail; // email del User de Frappe

  AuthStatus get status => _status;
  Alumno? get alumno => _alumno;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _status == AuthStatus.autenticado;

  // ── Login ─────────────────────────────────────────────────────────────────
  Future<void> login(String email, String password) async {
    _status = AuthStatus.cargando;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Autenticamos con Frappe
      await _api.login(email, password);

      // 2. Guardamos el email como identificador del User
      _usuarioEmail = email;

      // 3. Buscamos el perfil Alumno vinculado a este usuario
      _alumno = await _alumnoRepo.getAlumnoDelUsuarioActual(email);

      _status = AuthStatus.autenticado;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  // ── Logout ────────────────────────────────────────────────────────────────
  Future<void> logout() async {
    await _api.logout();
    _alumno = null;
    _usuarioEmail = null;
    _status = AuthStatus.inicial;
    notifyListeners();
  }
}
