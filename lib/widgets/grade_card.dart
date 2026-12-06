import 'package:flutter/material.dart';
import '../models/grade.dart';

class GradeCard extends StatelessWidget {
  final Grade grade;

  const GradeCard({super.key, required this.grade});

  @override
  Widget build(BuildContext context) {
    final bool isValidated = grade.note >= 10;
    final Color statusColor = isValidated ? Colors.green : Colors.red;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Nom du module à gauche
            Expanded(
              child: Text(
                grade.module,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Note sous la forme "14.5 / 20" + Chip "Validé" / "Non validé" à droite
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${grade.note.toStringAsFixed(1)} / 20',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
                const SizedBox(width: 10),
                Chip(
                  label: Text(
                    isValidated ? 'Validé' : 'Non validé',
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: statusColor.withValues(alpha: 0.12),
                  side: BorderSide(color: statusColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}