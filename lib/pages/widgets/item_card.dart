import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';

class ItemCard extends StatelessWidget {
  final String name;
  final String description;
  final List<Map<String, dynamic>>? chips;

  const ItemCard({
    super.key,
    required this.name,
    required this.description,
    this.chips,
  });

  Color _chipColor(String tone) {
    switch (tone) {
      case 'gold':
        return AppTheme.gold;
      case 'jalapeno':
        return AppTheme.jalapeno;
      case 'primary':
        return AppTheme.primary;
      case 'cerulean':
        return AppTheme.cerulean;
      default:
        return AppTheme.mutedForeground;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppTheme.cardBackground.withOpacity(0.3),
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                height: 1.4,
              ),
            ),
            if (chips != null && chips!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: chips!.map((chip) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: _chipColor(chip['tone'] ?? 'muted').withOpacity(0.2),
                    border: Border.all(
                      color: _chipColor(chip['tone'] ?? 'muted').withOpacity(0.5),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    chip['label'],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: _chipColor(chip['tone'] ?? 'muted'),
                    ),
                  ),
                )).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

