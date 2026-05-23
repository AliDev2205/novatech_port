import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants.dart';
import '../providers/equipment_provider.dart';
import '../models/equipment_model.dart';
import 'status_badge.dart';

class StatsDashboard extends ConsumerWidget {
  const StatsDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(totalCountProvider);
    final available = ref.watch(availableCountProvider);
    final maintenance = ref.watch(maintenanceCountProvider);
    final breakdown = ref.watch(breakdownCountProvider);
    final rate = ref.watch(availabilityRateProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _AvailabilityHeroCard(
          rate: rate,
          available: available,
          total: total,
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .slideY(begin: 0.06, end: 0, duration: 500.ms, curve: Curves.easeOutCubic),

        const SizedBox(height: AppSpacing.lg),

        Row(
          children: [
            Expanded(
              child: _KpiCard(
                label: 'Disponibles',
                count: available,
                status: EquipmentStatus.available,
                index: 0,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _KpiCard(
                label: 'Maintenance',
                count: maintenance,
                status: EquipmentStatus.maintenance,
                index: 1,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _KpiCard(
                label: 'En panne',
                count: breakdown,
                status: EquipmentStatus.breakdown,
                index: 2,
              ),
            ),
          ],
        ),

        if (total > 0) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            '$available sur $total équipements opérationnels',
            style: AppTypography.caption(context),
          ),
        ],
      ],
    );
  }
}

class _AvailabilityHeroCard extends StatelessWidget {
  final double rate;
  final int available;
  final int total;

  const _AvailabilityHeroCard({
    required this.rate,
    required this.available,
    required this.total,
  });

  Color _rateColor() {
    if (rate >= 0.8) return AppColors.success;
    if (rate >= 0.5) return AppColors.warning;
    return AppColors.danger;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final percent = (rate * 100).round();
    final rateColor = _rateColor();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [theme.headerGradientStart, theme.headerGradientEnd],
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.soft(AppColors.blue),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: const Icon(
                        Icons.insights_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'TAUX DE DISPONIBILITÉ',
                      style: AppTypography.caption(context).copyWith(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.1,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$percent',
                      style: AppTypography.sora(
                        fontSize: 48,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1,
                        letterSpacing: -1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8, left: 4),
                      child: Text(
                        '%',
                        style: AppTypography.sora(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: rate.clamp(0.0, 1.0),
                    backgroundColor: Colors.white.withValues(alpha: 0.15),
                    valueColor: AlwaysStoppedAnimation<Color>(rateColor),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          _CircularGauge(rate: rate, color: rateColor),
        ],
      ),
    );
  }
}

class _CircularGauge extends StatelessWidget {
  final double rate;
  final Color color;

  const _CircularGauge({required this.rate, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      height: 76,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: rate.clamp(0.0, 1.0),
            strokeWidth: 5,
            backgroundColor: Colors.white.withValues(alpha: 0.15),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            strokeCap: StrokeCap.round,
          ),
          Icon(
            rate >= 0.8
                ? Icons.check_circle_outline_rounded
                : rate >= 0.5
                    ? Icons.info_outline_rounded
                    : Icons.warning_amber_outlined,
            color: Colors.white,
            size: 26,
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final int count;
  final EquipmentStatus status;
  final int index;

  const _KpiCard({
    required this.label,
    required this.count,
    required this.status,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final config = StatusConfig.of(status);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.card(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: config.bgColor,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(config.icon, color: config.color, size: 20),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            '$count',
            style: AppTypography.sora(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: config.color,
              height: 1,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: AppTypography.caption(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: 80 * index + 120))
        .fadeIn(duration: 450.ms)
        .slideY(begin: 0.08, end: 0, duration: 450.ms, curve: Curves.easeOutCubic);
  }
}
