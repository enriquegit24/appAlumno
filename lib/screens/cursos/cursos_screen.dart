import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../widgets/asignatura_card.dart';
import 'asignatura_detail_screen.dart';

class CursosScreen extends StatelessWidget {
  const CursosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cursos = MockData.cursosDelAlumno;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis cursos')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cursos.length,
        itemBuilder: (ctx, cursoIndex) {
          final curso = cursos[cursoIndex];
          final asignaturas = MockData.asignaturasDeCurso(curso.id);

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
                          Text(
                            curso.descripcion,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white70,
                            ),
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
                          style: TextStyle(
                              color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Lista de asignaturas del curso ──────────────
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

              if (cursoIndex < cursos.length - 1)
                const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }
}
