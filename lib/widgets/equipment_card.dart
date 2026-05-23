import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../core/constants.dart';
import '../models/equipment_model.dart';
import '../providers/equipment_provider.dart';
import 'status_badge.dart';

class EquipmentTypeIcon extends StatelessWidget {
  final EquipmentType type;
  final EquipmentStatus status;
  final double size;

  const EquipmentTypeIcon({
    super.key,
    required this.type,
    required this.status,
    this.size = 52,
  });

  @override
  Widget build(BuildContext context) {
    final config = StatusConfig.of(status);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: config.bgColor,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(
        type.icon,
        color: config.color,
        size: size * 0.46,
      ),
    );
  }
}

class EquipmentCard extends ConsumerStatefulWidget {
  final EquipmentModel equipment;
  final int index;

  const EquipmentCard({
    super.key,
    required this.equipment,
    required this.index,
  });

  @override
  ConsumerState<EquipmentCard> createState() => _EquipmentCardState();
}

class _EquipmentCardState extends ConsumerState<EquipmentCard> {
  bool _isPressed = false;
  bool _isChanging = false;

  Future<void> _handleTap() async {
    if (_isChanging) return;
    setState(() => _isChanging = true);
    HapticFeedback.lightImpact();

    await ref
        .read(equipmentProvider.notifier)
        .cycleStatus(widget.equipment.id);

    await Future.delayed(280.ms);
    if (mounted) setState(() => _isChanging = false);
  }

  void _showStatusPicker() {
    HapticFeedback.selectionClick();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _StatusPickerSheet(equipment: widget.equipment),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final config = StatusConfig.of(widget.equipment.status);
    final timeFormatted = DateFormat('dd MMM · HH:mm', 'fr_FR')
        .format(widget.equipment.lastUpdated);

    return GestureDetector(
      onTap: _handleTap,
      onLongPress: _showStatusPicker,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.985 : 1.0,
        duration: 160.ms,
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: 350.ms,
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.only(bottom: AppSpacing.lg),
          padding: const EdgeInsets.all(AppSpacing.xl),
          decoration: BoxDecoration(
            color: theme.card,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: _isChanging
                  ? config.color.withValues(alpha: 0.45)
                  : theme.border.withValues(alpha: 0.6),
              width: 1,
            ),
            boxShadow: [
              ...AppShadows.card(context),
              if (_isChanging)
                BoxShadow(
                  color: config.color.withValues(alpha: 0.15),
                  blurRadius: 24,
                  spreadRadius: 0,
                ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EquipmentTypeIcon(
                    type: widget.equipment.type,
                    status: widget.equipment.status,
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                widget.equipment.name,
                                style: AppTypography.cardTitle(context),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            StatusBadge(status: widget.equipment.status),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          widget.equipment.type.description,
                          style: AppTypography.body(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 15,
                    color: theme.textMuted,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      widget.equipment.location,
                      style: AppTypography.caption(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    Icons.schedule_outlined,
                    size: 15,
                    color: theme.textMuted,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    timeFormatted,
                    style: AppTypography.caption(context),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: theme.cardMuted,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.touch_app_outlined,
                      size: 14,
                      color: theme.textMuted,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Appuyer pour changer · Maintenir pour options',
                        style: AppTypography.caption(context).copyWith(fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: widget.index * 70 + 80))
        .fadeIn(duration: 480.ms)
        .slideY(begin: 0.06, end: 0, duration: 480.ms, curve: Curves.easeOutCubic);
  }
}

class _StatusPickerSheet extends ConsumerWidget {
  final EquipmentModel equipment;
  const _StatusPickerSheet({required this.equipment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.lg,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: theme.card,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: AppShadows.card(context, opacity: 0.12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                EquipmentTypeIcon(
                  type: equipment.type,
                  status: equipment.status,
                  size: 44,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        equipment.name,
                        style: AppTypography.cardTitle(context),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Sélectionner un nouveau statut',
                        style: AppTypography.caption(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            ...EquipmentStatus.values.map((status) {
              final config = StatusConfig.of(status);
              final isActive = equipment.status == status;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      ref
                          .read(equipmentProvider.notifier)
                          .setStatus(equipment.id, status);
                      Navigator.pop(context);
                    },
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    child: AnimatedContainer(
                      duration: 200.ms,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      decoration: BoxDecoration(
                        color: isActive ? config.bgColor : theme.cardMuted,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(
                          color: isActive
                              ? config.color.withValues(alpha: 0.35)
                              : theme.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(config.icon, color: config.color, size: 22),
                          const SizedBox(width: AppSpacing.md),
                          Text(
                            config.label,
                            style: AppTypography.label(context).copyWith(
                              color: isActive
                                  ? config.color
                                  : theme.textSecondary,
                              fontWeight:
                                  isActive ? FontWeight.w600 : FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          if (isActive)
                            Icon(
                              Icons.check_circle_rounded,
                              color: config.color,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
