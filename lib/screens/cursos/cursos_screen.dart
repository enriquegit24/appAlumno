import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/asignatura_card.dart';
import 'asignatura_detail_screen.dart';

class CursosScreen extends StatelessWidget {
  const CursosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dashboard = context.watch<DashboardProvider>();
    final alumno = context.watch<AuthProvider>().alumno;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis cursos')),
      body: RefreshIndicator(
        onRefresh: () async {
          if (alumno != null) await dashboard.cargar(alumno.name);
        },
        child: _buildBody(context, theme, dashboard, alumno?.name),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ThemeData theme,
      DashboardProvider dashboard, String? alumnoName) {
    if (dashboard.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (dashboard.status == DashboardStatus.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 56, color: Colors.grey),
            const SizedBox(height: 12),
            Text(dashboard.error ?? 'Error al cargar',
                style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                if (alumnoName != null) dashboard.cargar(alumnoName);
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (dashboard.cursos.isEmpty) {
      return const Center(
        child: Text('No estás matriculado en ningún curso'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: dashboard.cursos.length,
      itemBuilder: (ctx, cursoIndex) {
        final curso = dashboard.cursos[cursoIndex];
        final asignaturas = dashboard.asignaturasDe(curso.name);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Cabecera del curso ──────────────────────────
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.school_rounded,
                      color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          curso.nombre,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (curso.descripcion != null)
                          Text(
                            curso.descripcion!,
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: Colors.white70),
                          ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${asignaturas.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'asignaturas',
                        style:
                            TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Lista de asignaturas ──────────────────────────
            if (asignaturas.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text('Sin asignaturas',
                    style: TextStyle(color: Colors.grey)),
              )
            else
              ...asignaturas.map((a) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AsignaturaCard(
                      asignatura: a,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AsignaturaDetailScreen(asignatura: a),
                        ),
                      ),
                    ),
                  )),

            if (cursoIndex < dashboard.cursos.length - 1)
              const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}
