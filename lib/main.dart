import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/dashboard_provider.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: const AppAlumno(),
    ),
  );
}

class AppAlumno extends StatelessWidget {
  const AppAlumno({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final auth = context.watch<AuthProvider>();

    // Cuando el alumno se autentica, disparamos la carga del dashboard
    if (auth.isLoggedIn && auth.alumno != null) {
      final dashboard = context.read<DashboardProvider>();
      if (dashboard.status == DashboardStatus.inicial) {
        // post-frame para evitar llamar setState durante build
        WidgetsBinding.instance.addPostFrameCallback((_) {
          dashboard.cargar(auth.alumno!.name);
        });
      }
    }

    // Al hacer logout, reseteamos el dashboard
    if (!auth.isLoggedIn) {
      final dashboard = context.read<DashboardProvider>();
      if (dashboard.status != DashboardStatus.inicial) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          dashboard.reset();
        });
      }
    }

    return MaterialApp(
      title: 'Portal del Alumno',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      home: auth.isLoggedIn ? const MainShell() : const LoginScreen(),
    );
  }
}