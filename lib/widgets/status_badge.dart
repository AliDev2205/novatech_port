import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../models/equipment_model.dart';

class StatusConfig {
  final Color color;
  final Color bgColor;
  final IconData icon;
  final String label;

  const StatusConfig({
    required this.color,
    required this.bgColor,
    required this.icon,
    required this.label,
  });

  static StatusConfig of(EquipmentStatus status) {
    switch (status) {
      case EquipmentStatus.available:
        return const StatusConfig(
          color: AppColors.success,
          bgColor: AppColors.successMuted,
          icon: Icons.check_circle_outline_rounded,
          label: 'Disponible',
        );
      case EquipmentStatus.maintenance:
        return const StatusConfig(
          color: AppColors.warning,
          bgColor: AppColors.warningMuted,
          icon: Icons.settings_outlined,
          label: 'Maintenance',
        );
      case EquipmentStatus.breakdown:
        return const StatusConfig(
          color: AppColors.danger,
          bgColor: AppColors.dangerMuted,
          icon: Icons.warning_amber_outlined,
          label: 'En panne',
        );
    }
  }
}

class StatusBadge extends StatelessWidget {
  final EquipmentStatus status;
  final bool compact;

  const StatusBadge({
    super.key,
    required this.status,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = StatusConfig.of(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 5 : 7,
      ),
      decoration: BoxDecoration(
        color: config.bgColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == EquipmentStatus.breakdown)
            _PulsingDot(color: config.color)
          else
            Icon(config.icon, color: config.color, size: compact ? 14 : 15),
          SizedBox(width: compact ? 5 : 6),
          Text(
            config.label,
            style: AppTypography.label(context).copyWith(
              fontSize: compact ? 12 : 13,
              color: config.color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PulsingDot extends StatelessWidget {
  final Color color;
  const _PulsingDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.warning_amber_rounded, color: color, size: 15)
        .animate(onPlay: (c) => c.repeat())
        .scale(
          begin: const Offset(0.9, 0.9),
          end: const Offset(1.1, 1.1),
          duration: 700.ms,
          curve: Curves.easeInOut,
        )
        .then()
        .scale(
          begin: const Offset(1.1, 1.1),
          end: const Offset(0.9, 0.9),
          duration: 700.ms,
          curve: Curves.easeInOut,
        );
  }
}

class StatusIcon extends StatelessWidget {
  final EquipmentStatus status;
  final double size;

  const StatusIcon({super.key, required this.status, this.size = 20});

  @override
  Widget build(BuildContext context) {
    final config = StatusConfig.of(status);
    return Icon(config.icon, color: config.color, size: size);
  }
}
