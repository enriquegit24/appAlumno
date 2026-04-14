import 'package:flutter/material.dart';

class CalendarioScreen extends StatelessWidget {
  const CalendarioScreen({super.key});

  static final _eventos = [
    {
      'titulo': 'Examen Bases de Datos',
      'fecha': '22 Abr 2026',
      'hora': '10:00',
      'tipo': 'Examen',
      'color': const Color(0xFFEF4444),
      'icono': Icons.quiz_rounded,
    },
    {
      'titulo': 'Entrega Práctica 1 Programación',
      'fecha': '25 Abr 2026',
      'hora': '23:59',
      'tipo': 'Entrega',
      'color': const Color(0xFF4F46E5),
      'icono': Icons.upload_file_rounded,
    },
    {
      'titulo': 'Tutoría grupal',
      'fecha': '28 Abr 2026',
      'hora': '16:00',
      'tipo': 'Evento',
      'color': const Color(0xFF06B6D4),
      'icono': Icons.groups_rounded,
    },
    {
      'titulo': 'Examen Programación',
      'fecha': '5 May 2026',
      'hora': '09:00',
      'tipo': 'Examen',
      'color': const Color(0xFFEF4444),
      'icono': Icons.quiz_rounded,
    },
    {
      'titulo': 'Trabajo grupal Lenguajes',
      'fecha': '12 May 2026',
      'hora': '23:59',
      'tipo': 'Entrega',
      'color': const Color(0xFF4F46E5),
      'icono': Icons.upload_file_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Calendario')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _eventos.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (ctx, i) {
          final e = _eventos[i];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Icono tipo
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: (e['color'] as Color).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(e['icono'] as IconData,
                        color: e['color'] as Color, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e['titulo'] as String,
                          style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                size: 13, color: Color(0xFF64748B)),
                            const SizedBox(width: 4),
                            Text(e['fecha'] as String,
                                style: theme.textTheme.bodySmall),
                            const SizedBox(width: 12),
                            const Icon(Icons.access_time_rounded,
                                size: 13, color: Color(0xFF64748B)),
                            const SizedBox(width: 4),
                            Text(e['hora'] as String,
                                style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Badge tipo
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: (e['color'] as Color).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      e['tipo'] as String,
                      style: TextStyle(
                        color: e['color'] as Color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
