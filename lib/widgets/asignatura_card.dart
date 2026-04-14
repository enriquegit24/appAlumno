import 'package:flutter/material.dart';
import '../models/asignatura.dart';

class AsignaturaCard extends StatelessWidget {
  final Asignatura asignatura;
  final VoidCallback onTap;

  const AsignaturaCard({
    super.key,
    required this.asignatura,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icono de la asignatura
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: asignatura.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  asignatura.icono,
                  color: asignatura.color,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              // Nombre, profesor y progreso
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      asignatura.nombre,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      asignatura.profesor,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Barra de progreso
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: asignatura.progreso,
                        backgroundColor:
                            asignatura.color.withOpacity(0.15),
                        valueColor:
                            AlwaysStoppedAnimation(asignatura.color),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Porcentaje
              Text(
                '${(asignatura.progreso * 100).round()}%',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: asignatura.color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
