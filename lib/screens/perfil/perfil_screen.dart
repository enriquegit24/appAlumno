import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/mock_data.dart';
import '../../providers/theme_provider.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final usuario = MockData.usuario;
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Cabecera con avatar ──────────────────────────────
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            title: const Text('Mi perfil'),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: Colors.white24,
                        child: Text(
                          usuario.nombre[0] + usuario.apellidos[0],
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        usuario.nombreCompleto,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        usuario.email,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // ── Datos del alumno ─────────────────────────
                _SectionHeader('Información personal'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      _InfoTile(
                        icono: Icons.person_outline_rounded,
                        label: 'Nombre completo',
                        valor: usuario.nombreCompleto,
                      ),
                      const Divider(height: 1, indent: 56),
                      _InfoTile(
                        icono: Icons.email_outlined,
                        label: 'Correo electrónico',
                        valor: usuario.email,
                      ),
                      const Divider(height: 1, indent: 56),
                      _InfoTile(
                        icono: Icons.phone_outlined,
                        label: 'Teléfono',
                        valor: usuario.telefono,
                      ),
                      const Divider(height: 1, indent: 56),
                      _InfoTile(
                        icono: Icons.school_outlined,
                        label: 'Cursos',
                        valor: MockData.cursosDelAlumno
                            .map((c) => c.nombre)
                            .join(' · '),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ── Ajustes ──────────────────────────────────
                _SectionHeader('Ajustes'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        value: themeProvider.isDark,
                        onChanged: (_) => themeProvider.toggle(),
                        title: const Text('Modo oscuro',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: const Text('Cambia la apariencia de la app'),
                        secondary: Icon(
                          themeProvider.isDark
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          color: const Color(0xFF4F46E5),
                        ),
                      ),
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const Icon(Icons.notifications_outlined,
                            color: Color(0xFF4F46E5)),
                        title: const Text('Notificaciones',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: const Text('Gestionar alertas'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const Icon(Icons.lock_outline_rounded,
                            color: Color(0xFF4F46E5)),
                        title: const Text('Cambiar contraseña',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ── Cerrar sesión ────────────────────────────
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context)
                        .popUntil((route) => route.isFirst),
                    icon: const Icon(Icons.logout_rounded,
                        color: Color(0xFFEF4444)),
                    label: const Text(
                      'Cerrar sesión',
                      style: TextStyle(color: Color(0xFFEF4444)),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFEF4444)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String titulo;
  const _SectionHeader(this.titulo);

  @override
  Widget build(BuildContext context) => Text(
        titulo,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(fontWeight: FontWeight.w700),
      );
}

class _InfoTile extends StatelessWidget {
  final IconData icono;
  final String label;
  final String valor;
  const _InfoTile(
      {required this.icono, required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading:
          Icon(icono, color: const Color(0xFF4F46E5), size: 22),
      title: Text(label,
          style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6))),
      subtitle: Text(valor,
          style: theme.textTheme.bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
}
