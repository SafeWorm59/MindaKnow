import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';

class ItemCard extends StatefulWidget {
  final String name;
  final String description;
  final List<Map<String, dynamic>>? chips;
  final VoidCallback? onTap;
  final bool isMoro;

  const ItemCard({
    super.key,
    required this.name,
    required this.description,
    this.chips,
    this.onTap,
    this.isMoro = true,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap?.call();
  }
  void _onTapCancel() => _controller.reverse();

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
    return GestureDetector(
      onTapDown: widget.onTap != null ? _onTapDown : null,
      onTapUp: widget.onTap != null ? _onTapUp : null,
      onTapCancel: widget.onTap != null ? _onTapCancel : null,
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: _controller.isAnimating
                    ? (widget.isMoro
                        ? AppTheme.jalapeno.withValues(alpha: 0.06)
                        : AppTheme.lumadBright.withValues(alpha: 0.06))
                    : AppTheme.cardBackground.withValues(alpha: 0.3),
                border: Border.all(
                  color: _controller.isAnimating
                      ? (widget.isMoro ? AppTheme.jalapeno : AppTheme.lumadBright)
                      : AppTheme.border,
                  width: 1,
                ),
              ),
              child: child,
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  height: 1.4,
                ),
              ),
              if (widget.chips != null && widget.chips!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: widget.chips!.map((chip) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: _chipColor(chip['tone'] ?? 'muted').withValues(alpha: 0.2),
                      border: Border.all(
                        color: _chipColor(chip['tone'] ?? 'muted').withValues(alpha: 0.5),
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
      ),
    );
  }
}