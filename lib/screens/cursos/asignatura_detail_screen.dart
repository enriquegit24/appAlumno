import 'package:flutter/material.dart';
import '../../models/asignatura.dart';

class AsignaturaDetailScreen extends StatefulWidget {
  final Asignatura asignatura;

  const AsignaturaDetailScreen({super.key, required this.asignatura});

  @override
  State<AsignaturaDetailScreen> createState() =>
      _AsignaturaDetailScreenState();
}

class _AsignaturaDetailScreenState extends State<AsignaturaDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.asignatura;
    final theme = Theme.of(context);

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (ctx, _) => [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [a.color, a.color.withOpacity(0.7)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Icon(a.icono,
                                color: Colors.white, size: 32),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                a.nombre,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Prof. ${a.profesor}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Barra de progreso
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: a.progreso,
                                  backgroundColor: Colors.white24,
                                  valueColor:
                                      const AlwaysStoppedAnimation(
                                          Colors.white),
                                  minHeight: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '${(a.progreso * 100).round()}%',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            bottom: TabBar(
              controller: _tabCtrl,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              tabs: const [
                Tab(text: 'Materiales'),
                Tab(text: 'Tareas'),
                Tab(text: 'Chat'),
                Tab(text: 'Evaluación'),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabCtrl,
          children: [
            _MaterialesTab(asignatura: a),
            _TareasTab(asignatura: a),
            _ChatTab(),
            _EvaluacionTab(asignatura: a),
          ],
        ),
      ),
    );
  }
}

// ── Materiales ──────────────────────────────────────────────────────────────
class _MaterialesTab extends StatelessWidget {
  final Asignatura asignatura;
  const _MaterialesTab({required this.asignatura});

  static const _materiales = [
    {'icono': Icons.picture_as_pdf_rounded, 'titulo': 'Tema 1 – Introducción', 'tipo': 'PDF', 'color': Color(0xFFEF4444)},
    {'icono': Icons.picture_as_pdf_rounded, 'titulo': 'Tema 2 – Fundamentos', 'tipo': 'PDF', 'color': Color(0xFFEF4444)},
    {'icono': Icons.play_circle_outline_rounded, 'titulo': 'Vídeo explicativo T1', 'tipo': 'Vídeo', 'color': Color(0xFF4F46E5)},
    {'icono': Icons.headphones_rounded, 'titulo': 'Audio resumen T2', 'tipo': 'Audio', 'color': Color(0xFF10B981)},
    {'icono': Icons.picture_as_pdf_rounded, 'titulo': 'Ejercicios prácticos', 'tipo': 'PDF', 'color': Color(0xFFEF4444)},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _materiales.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (ctx, i) {
        final m = _materiales[i];
        return Card(
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: (m['color'] as Color).withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(m['icono'] as IconData,
                  color: m['color'] as Color, size: 22),
            ),
            title: Text(m['titulo'] as String,
                style: const TextStyle(fontWeight: FontWeight.w600,
                    fontSize: 14)),
            subtitle: Text(m['tipo'] as String),
            trailing: IconButton(
              icon: const Icon(Icons.download_rounded),
              onPressed: () {},
              tooltip: 'Descargar',
            ),
          ),
        );
      },
    );
  }
}

// ── Tareas ──────────────────────────────────────────────────────────────────
class _TareasTab extends StatelessWidget {
  final Asignatura asignatura;
  const _TareasTab({required this.asignatura});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tareas = [
      {'titulo': 'Práctica 1', 'entrega': '20 Abr', 'estado': 'Pendiente', 'color': const Color(0xFFF59E0B)},
      {'titulo': 'Trabajo grupal', 'entrega': '30 Abr', 'estado': 'En progreso', 'color': const Color(0xFF4F46E5)},
      {'titulo': 'Práctica 2', 'entrega': '10 May', 'estado': 'Entregada', 'color': const Color(0xFF10B981)},
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tareas.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (ctx, i) {
        final t = tareas[i];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t['titulo'] as String,
                          style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.calendar_today_rounded,
                            size: 13, color: Color(0xFF64748B)),
                        const SizedBox(width: 4),
                        Text('Entrega: ${t['entrega']}',
                            style: theme.textTheme.bodySmall),
                      ]),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: (t['color'] as Color).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    t['estado'] as String,
                    style: TextStyle(
                      color: t['color'] as Color,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Chat ─────────────────────────────────────────────────────────────────────
class _ChatTab extends StatelessWidget {
  const _ChatTab();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.chat_bubble_outline_rounded,
              size: 64,
              color: theme.colorScheme.primary.withOpacity(0.4)),
          const SizedBox(height: 16),
          Text('Chat con el profesor',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Disponible en la Fase 2',
              style: theme.textTheme.bodySmall?.copyWith(
                  color:
                      theme.colorScheme.onSurface.withOpacity(0.5))),
        ],
      ),
    );
  }
}

// ── Evaluación ───────────────────────────────────────────────────────────────
class _EvaluacionTab extends StatelessWidget {
  final Asignatura asignatura;
  const _EvaluacionTab({required this.asignatura});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notas = [
      {'concepto': 'Prácticas', 'nota': '8.5', 'peso': '40%'},
      {'concepto': 'Examen parcial', 'nota': '7.0', 'peso': '30%'},
      {'concepto': 'Trabajo grupal', 'nota': '9.0', 'peso': '30%'},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Nota media
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: asignatura.color.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '8.2',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: asignatura.color,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nota media',
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text('Tercera evaluación',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withOpacity(0.6))),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...notas.map((n) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(n['concepto']!,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('Peso: ${n['peso']}'),
                trailing: Text(
                  n['nota']!,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: asignatura.color,
                  ),
                ),
              ),
            )),
      ],
    );
  }
}
