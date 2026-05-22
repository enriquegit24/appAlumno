import 'dart:io';

import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../../models/asignatura.dart';
import '../../models/material_asignatura.dart';
import '../../models/tarea_asignatura.dart';
import '../../repositories/material_repository.dart';
import '../../repositories/tarea_repository.dart';
import '../../services/frappe_api.dart';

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
                    colors: [a.color, a.color.withValues(alpha: 0.7)],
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
                            const Icon(Icons.book_rounded,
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
                Tab(text: 'Evaluacion'),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabCtrl,
          children: [
            _MaterialesTab(asignatura: a),
            _TareasTab(asignatura: a),
            const _ChatTab(),
            _EvaluacionTab(asignatura: a),
          ],
        ),
      ),
    );
  }
}

class _MaterialesTab extends StatefulWidget {
  final Asignatura asignatura;

  const _MaterialesTab({required this.asignatura});

  @override
  State<_MaterialesTab> createState() => _MaterialesTabState();
}

class _MaterialesTabState extends State<_MaterialesTab> {
  final _repo = MaterialRepository();
  final _api = FrappeApi.instance;
  final Set<String> _descargando = {};
  late Future<List<MaterialAsignatura>> _futureMateriales;

  @override
  void initState() {
    super.initState();
    _futureMateriales = _cargarMateriales();
  }

  Future<List<MaterialAsignatura>> _cargarMateriales() {
    return _repo.getMaterialesDeAsignatura(widget.asignatura.name);
  }

  Future<void> _recargar() async {
    final future = _cargarMateriales();
    setState(() => _futureMateriales = future);
    await future;
  }

  Future<void> _abrirMaterial(MaterialAsignatura material) async {
    final archivo = material.archivo;
    if (archivo == null || archivo.isEmpty) return;

    setState(() => _descargando.add(material.name));
    final messenger = ScaffoldMessenger.of(context);

    try {
      final bytes = await _api.downloadFile(archivo);
      final dir = await getTemporaryDirectory();
      final fileName = material.archivoNombre.isNotEmpty
          ? material.archivoNombre
          : '${material.name}.pdf';
      final file = File('${dir.path}\\$fileName');
      await file.writeAsBytes(bytes, flush: true);

      final result = await OpenFilex.open(file.path);
      if (!mounted) return;
      if (result.type != ResultType.done) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              result.message.isNotEmpty
                  ? result.message
                  : 'No se pudo abrir el archivo',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text('No se pudo descargar el material: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _descargando.remove(material.name));
      }
    }
  }

  IconData _iconoPara(MaterialAsignatura material) {
    switch (material.tipo.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf_rounded;
      case 'video':
        return Icons.play_circle_outline_rounded;
      case 'audio':
        return Icons.headphones_rounded;
      case 'enlace':
        return Icons.link_rounded;
      default:
        return Icons.insert_drive_file_rounded;
    }
  }

  Color _colorPara(MaterialAsignatura material) {
    switch (material.tipo.toLowerCase()) {
      case 'pdf':
        return const Color(0xFFEF4444);
      case 'video':
        return const Color(0xFF4F46E5);
      case 'audio':
        return const Color(0xFF10B981);
      case 'enlace':
        return const Color(0xFF0EA5E9);
      default:
        return const Color(0xFF64748B);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<MaterialAsignatura>>(
      future: _futureMateriales,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: const [
              SizedBox(height: 120),
              Center(child: CircularProgressIndicator()),
            ],
          );
        }

        if (snapshot.hasError) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 80),
              const Icon(Icons.cloud_off_rounded, size: 52, color: Colors.grey),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'No se pudieron cargar los materiales',
                  style: Theme.of(context).textTheme.titleSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  snapshot.error.toString().replaceFirst('Exception: ', ''),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton.icon(
                  onPressed: _recargar,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Reintentar'),
                ),
              ),
            ],
          );
        }

        final materiales = snapshot.data ?? const <MaterialAsignatura>[];
        if (materiales.isEmpty) {
          return RefreshIndicator(
            onRefresh: _recargar,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: const [
                SizedBox(height: 120),
                Icon(Icons.folder_open_rounded, size: 52, color: Colors.grey),
                SizedBox(height: 12),
                Center(
                  child: Text(
                    'Esta asignatura todavia no tiene materiales en Frappe',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _recargar,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: materiales.length + 1,
            separatorBuilder: (_, index) => const SizedBox(height: 8),
            itemBuilder: (ctx, i) {
              if (i == 0) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0EA5E9).withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.cloud_done_rounded,
                        size: 18,
                        color: Color(0xFF0EA5E9),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Materiales cargados desde Frappe',
                          style: TextStyle(
                            color: Color(0xFF0F172A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              final material = materiales[i - 1];
              final color = _colorPara(material);
              final partesSubtitulo = <String>[
                material.tipo,
                if (material.descripcion != null &&
                    material.descripcion!.isNotEmpty)
                  material.descripcion!,
                if (material.archivoNombre.isNotEmpty) material.archivoNombre,
              ];

              return Card(
                child: ListTile(
                  onTap: material.tieneArchivo
                      ? () => _abrirMaterial(material)
                      : null,
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(_iconoPara(material), color: color, size: 22),
                  ),
                  title: Text(
                    material.titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(partesSubtitulo.join(' - ')),
                  trailing: _descargando.contains(material.name)
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2.2),
                        )
                      : IconButton(
                          icon: Icon(
                            material.tieneArchivo
                                ? Icons.download_rounded
                                : Icons.info_outline_rounded,
                          ),
                          onPressed: material.tieneArchivo
                              ? () => _abrirMaterial(material)
                              : null,
                          tooltip:
                              material.tieneArchivo ? 'Abrir' : 'Sin archivo',
                        ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _TareasTab extends StatefulWidget {
  final Asignatura asignatura;

  const _TareasTab({required this.asignatura});

  @override
  State<_TareasTab> createState() => _TareasTabState();
}

class _TareasTabState extends State<_TareasTab> {
  final _repo = TareaRepository();
  late Future<List<TareaAsignatura>> _futureTareas;

  @override
  void initState() {
    super.initState();
    _futureTareas = _cargarTareas();
  }

  Future<List<TareaAsignatura>> _cargarTareas() {
    return _repo.getTareasDeAsignatura(widget.asignatura.name);
  }

  Future<void> _recargar() async {
    final future = _cargarTareas();
    setState(() => _futureTareas = future);
    await future;
  }

  String _formatearFecha(DateTime? fecha) {
    if (fecha == null) return 'Sin fecha de entrega';
    final dd = fecha.day.toString().padLeft(2, '0');
    final mm = fecha.month.toString().padLeft(2, '0');
    final yyyy = fecha.year.toString();
    final hh = fecha.hour.toString().padLeft(2, '0');
    final min = fecha.minute.toString().padLeft(2, '0');
    return '$dd/$mm/$yyyy $hh:$min';
  }

  Color _colorEstado(String estado) {
    switch (estado.toLowerCase()) {
      case 'borrador':
        return const Color(0xFF64748B);
      case 'caducada':
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFF0EA5E9);
    }
  }

  String _descripcionLegible(String? html) {
    if (html == null || html.trim().isEmpty) {
      return 'Sin descripcion disponible.';
    }

    var text = html;
    text = text.replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n');
    text = text.replaceAll(RegExp(r'</p>', caseSensitive: false), '\n\n');
    text = text.replaceAll(RegExp(r'</div>', caseSensitive: false), '\n');
    text = text.replaceAll(RegExp(r'</li>', caseSensitive: false), '\n');
    text = text.replaceAll(RegExp(r'<li[^>]*>', caseSensitive: false), '- ');
    text = text.replaceAll(RegExp(r'<[^>]+>'), '');

    text = text
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'");

    text = text.replaceAll(RegExp(r'\r\n?'), '\n');
    text = text.replaceAll(RegExp(r'[ \t]+'), ' ');
    text = text.replaceAll(RegExp(r'\n{3,}'), '\n\n');
    text = text
        .split('\n')
        .map((line) => line.trim())
        .join('\n')
        .trim();

    return text.isEmpty ? 'Sin descripcion disponible.' : text;
  }

  Widget _datoTarea(
    BuildContext context, {
    required IconData icono,
    required String etiqueta,
    required String valor,
  }) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icono,
          size: 16,
          color: theme.colorScheme.primary.withValues(alpha: 0.75),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
              ),
              children: [
                TextSpan(
                  text: '$etiqueta: ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: valor),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<TareaAsignatura>>(
      future: _futureTareas,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: const [
              SizedBox(height: 120),
              Center(child: CircularProgressIndicator()),
            ],
          );
        }

        if (snapshot.hasError) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 80),
              const Icon(
                Icons.assignment_late_outlined,
                size: 52,
                color: Colors.grey,
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'No se pudieron cargar las tareas',
                  style: Theme.of(context).textTheme.titleSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  snapshot.error.toString().replaceFirst('Exception: ', ''),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton.icon(
                  onPressed: _recargar,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Reintentar'),
                ),
              ),
            ],
          );
        }

        final tareas = snapshot.data ?? const <TareaAsignatura>[];
        if (tareas.isEmpty) {
          return RefreshIndicator(
            onRefresh: _recargar,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: const [
                SizedBox(height: 120),
                Icon(
                  Icons.assignment_turned_in_outlined,
                  size: 52,
                  color: Colors.grey,
                ),
                SizedBox(height: 12),
                Center(
                  child: Text(
                    'Esta asignatura no tiene tareas publicadas',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _recargar,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: tareas.length + 1,
            separatorBuilder: (_, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0EA5E9).withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.cloud_done_rounded,
                        size: 18,
                        color: Color(0xFF0EA5E9),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Tareas cargadas desde Frappe',
                          style: TextStyle(
                            color: Color(0xFF0F172A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              final tarea = tareas[index - 1];
              final color = _colorEstado(tarea.estadoPublicacion);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              tarea.titulo,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              tarea.estadoPublicacion,
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _datoTarea(
                        context,
                        icono: Icons.event_rounded,
                        etiqueta: 'Entrega',
                        valor: _formatearFecha(tarea.fechaEntrega),
                      ),
                      const SizedBox(height: 6),
                      _datoTarea(
                        context,
                        icono: Icons.info_outline_rounded,
                        etiqueta: 'Estado',
                        valor: tarea.estadoPublicacion,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _descripcionLegible(tarea.descripcion),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (tarea.tieneDescripcion) ...[
                        const SizedBox(height: 12),
                        Divider(
                          height: 1,
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.12),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _ChatTab extends StatelessWidget {
  const _ChatTab();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 64,
            color: theme.colorScheme.primary.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'Chat con el profesor',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Disponible en la Fase 2',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _EvaluacionTab extends StatelessWidget {
  final Asignatura asignatura;

  const _EvaluacionTab({required this.asignatura});

  @override
  Widget build(BuildContext context) {
    return const _EstadoSinDatosTab(
      icono: Icons.bar_chart_rounded,
      titulo: 'Evaluacion no conectada',
      mensaje:
          'Esta pestana ya no muestra calificaciones de ejemplo. Cuando conectemos evaluaciones en Frappe, aqui se cargaran las notas reales.',
    );
  }
}

class _EstadoSinDatosTab extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String mensaje;

  const _EstadoSinDatosTab({
    required this.icono,
    required this.titulo,
    required this.mensaje,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 120),
        Icon(
          icono,
          size: 56,
          color: theme.colorScheme.primary.withValues(alpha: 0.45),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            titulo,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            mensaje,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
            ),
          ),
        ),
      ],
    );
  }
}
