import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Une série de la séance active : numéro, valeurs, bouton modifier.
/// (La suppression se fait en glissant la ligne vers la gauche ;
/// un appui sur la ligne barre/débarré la série.)
class SetRow extends StatelessWidget {
  const SetRow({
    super.key,
    required this.index,
    required this.valeur,
    required this.onEdit,
    this.fait = false,
    this.onToggle,
  });

  final int index;
  final String valeur;
  final VoidCallback onEdit;
  final bool fait;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final s = t.colorScheme;

    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: Sp.md, vertical: Sp.xs),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor:
                  fait ? Colors.green : s.surfaceContainerHigh,
              child: fait
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : Text('$index',
                      style:
                          t.textTheme.labelLarge?.copyWith(color: s.onSurface)),
            ),
            const SizedBox(width: Sp.md),
            Expanded(
              child: Text(
                valeur,
                style: t.textTheme.titleMedium?.copyWith(
                  decoration: fait
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: fait ? s.outline : null,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Modifier la série',
              onPressed: onEdit,
              icon:
                  Icon(Icons.edit_rounded, size: 20, color: s.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
