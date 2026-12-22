import 'package:flutter/material.dart';
import 'package:trainixprogram/components/app_colors.dart';

class TrainingTagChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool emphasized;
  final double maxWidth;

  const TrainingTagChip({
    super.key,
    required this.label,
    this.icon,
    this.emphasized = false,
    this.maxWidth = 150,
  });

  @override
  Widget build(BuildContext context) {
    final fg =
        emphasized ? AppColors.primaryText() : AppColors.textMuted(context);
    final bg =
        emphasized ? AppColors.primaryWash(context) : AppColors.surface(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: fg),
            const SizedBox(width: 4),
          ],
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
