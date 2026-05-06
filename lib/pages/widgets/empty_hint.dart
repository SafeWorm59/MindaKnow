import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';

class EmptyHint extends StatelessWidget {
  final String text;

  const EmptyHint({super.key, this.text = 'Coming soon'});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withOpacity(0.5), width: 2, style: BorderStyle.solid, strokeAlign: BorderSide.strokeAlignInside),
        color: AppTheme.cardBackground.withOpacity(0.2),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontStyle: FontStyle.italic,
          color: AppTheme.mutedForeground.withOpacity(0.7),
        ),
      ),
    );
  }
}
