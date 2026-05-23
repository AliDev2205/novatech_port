import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../core/constants.dart';
import '../models/equipment_model.dart';
import '../providers/equipment_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/equipment_card.dart';
import '../widgets/stats_dashboard.dart';

/// Date du jour (dynamique) — mise à jour à chaque ouverture du dashboard.
String _formatTodayDate() {
  final raw = DateFormat('EEEE d MMMM yyyy', 'fr_FR').format(DateTime.now());
  if (raw.isEmpty) return raw;
  return raw[0].toUpperCase() + raw.substring(1);
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  EquipmentStatus? _filterStatus;
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _updateSystemChrome();
    _scrollController.addListener(() {
      final scrolled = _scrollController.offset > 16;
      if (scrolled != _isScrolled) setState(() => _isScrolled = scrolled);
    });
  }

  void _updateSystemChrome() {
    final isDark = ref.read(themeModeProvider) == ThemeMode.dark;
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.light,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.dark,
    ));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<EquipmentModel> _filtered(List<EquipmentModel> all) {
    if (_filterStatus == null) return all;
    return all.where((e) => e.status == _filterStatus).toList();
  }

  void _toggleTheme() {
    final current = ref.read(themeModeProvider);
    ref.read(themeModeProvider.notifier).state =
        current == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _updateSystemChrome();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final isDark = context.isDarkMode;
    final equipment = ref.watch(equipmentProvider);
    final filtered = _filtered(equipment);
    final dateStr = _formatTodayDate();

    return Scaffold(
      backgroundColor: theme.scaffold,
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: _PremiumHeader(
              dateStr: dateStr,
              isScrolled: _isScrolled,
              isDark: isDark,
              onInfo: () => _showInfoDialog(context),
              onToggleTheme: _toggleTheme,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screen,
              AppSpacing.lg,
              AppSpacing.screen,
              120,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const StatsDashboard(),
                const SizedBox(height: AppSpacing.xxxl),
                _SectionHeader(
                  filterStatus: _filterStatus,
                  count: filtered.length,
                  onFilterChanged: (s) => setState(() => _filterStatus = s),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (filtered.isEmpty)
                  _EmptyState(filter: _filterStatus)
                else
                  ...filtered.asMap().entries.map(
                        (entry) => EquipmentCard(
                          equipment: entry.value,
                          index: entry.key,
                        ),
                      ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context) {
    final theme = context.appTheme;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: theme.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        title: Text(
          AppConstants.appName,
          style: AppTypography.sectionTitle(context),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoRow(
              icon: Icons.info_outline_rounded,
              text: 'Version 1.0.0',
            ),
            _InfoRow(
              icon: Icons.cloud_off_outlined,
              text: 'Mode hors-ligne activé (Hive)',
            ),
            _InfoRow(
              icon: Icons.notifications_outlined,
              text: 'Notifications locales actives',
            ),
            _InfoRow(
              icon: Icons.touch_app_outlined,
              text: 'Tap = changer statut (cyclique)',
            ),
            _InfoRow(
              icon: Icons.swipe_vertical_outlined,
              text: 'Maintenir = choisir le statut',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Fermer',
              style: AppTypography.label(context).copyWith(color: AppColors.blue),
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumHeader extends StatelessWidget {
  final String dateStr;
  final bool isScrolled;
  final bool isDark;
  final VoidCallback onInfo;
  final VoidCallback onToggleTheme;

  const _PremiumHeader({
    required this.dateStr,
    required this.isScrolled,
    required this.isDark,
    required this.onInfo,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return AnimatedContainer(
      duration: 280.ms,
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [theme.headerGradientStart, theme.headerGradientEnd],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(AppRadius.xl),
          bottomRight: Radius.circular(AppRadius.xl),
        ),
        boxShadow: isScrolled
            ? AppShadows.soft(AppColors.navy)
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screen,
            AppSpacing.md,
            AppSpacing.screen,
            AppSpacing.xxl,
          ),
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
                      Icons.anchor_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    AppConstants.appName.toUpperCase(),
                    style: AppTypography.caption(context).copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.8,
                      fontSize: 11,
                    ),
                  ),
                  const Spacer(),
                  _HeaderIconButton(
                    icon: isDark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                    onTap: onToggleTheme,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  _HeaderIconButton(
                    icon: Icons.info_outline_rounded,
                    onTap: onInfo,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                AppConstants.appSubtitle,
                style: AppTypography.displayLarge(context).copyWith(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.08, end: 0, duration: 500.ms),
              const SizedBox(height: AppSpacing.sm),
              Text(
                AppConstants.dashboardSubtitle,
                style: AppTypography.body(context).copyWith(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontSize: 15,
                ),
              )
                  .animate(delay: 80.ms)
                  .fadeIn(duration: 500.ms),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      dateStr,
                      style: AppTypography.caption(context).copyWith(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Icon(icon, color: AppColors.blue, size: 18),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(text, style: AppTypography.body(context)),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final EquipmentStatus? filterStatus;
  final int count;
  final ValueChanged<EquipmentStatus?> onFilterChanged;

  const _SectionHeader({
    required this.filterStatus,
    required this.count,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Équipements', style: AppTypography.sectionTitle(context)),
            const SizedBox(width: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(
                '$count',
                style: AppTypography.label(context).copyWith(
                  color: AppColors.blue,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _FilterChip(
                label: 'Tous',
                isSelected: filterStatus == null,
                onTap: () => onFilterChanged(null),
                color: AppColors.navy,
              ),
              const SizedBox(width: AppSpacing.sm),
              _FilterChip(
                label: 'Disponibles',
                isSelected: filterStatus == EquipmentStatus.available,
                onTap: () => onFilterChanged(EquipmentStatus.available),
                color: AppColors.success,
              ),
              const SizedBox(width: AppSpacing.sm),
              _FilterChip(
                label: 'Maintenance',
                isSelected: filterStatus == EquipmentStatus.maintenance,
                onTap: () => onFilterChanged(EquipmentStatus.maintenance),
                color: AppColors.warning,
              ),
              const SizedBox(width: AppSpacing.sm),
              _FilterChip(
                label: 'En panne',
                isSelected: filterStatus == EquipmentStatus.breakdown,
                onTap: () => onFilterChanged(EquipmentStatus.breakdown),
                color: AppColors.danger,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.12) : theme.card,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: isSelected ? color.withValues(alpha: 0.4) : theme.border,
            ),
            boxShadow: isSelected ? null : AppShadows.card(context, opacity: 0.03),
          ),
          child: Text(
            label,
            style: AppTypography.label(context).copyWith(
              fontSize: 13,
              color: isSelected ? color : theme.textMuted,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final EquipmentStatus? filter;

  const _EmptyState({this.filter});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 72),
      decoration: BoxDecoration(
        color: theme.card,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.card(context, opacity: 0.04),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: theme.cardMuted,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              size: 40,
              color: theme.textMuted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Aucun équipement',
            style: AppTypography.sectionTitle(context).copyWith(fontSize: 18),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            filter != null
                ? 'Aucun résultat pour « ${filter!.label} »'
                : 'Aucun équipement disponible pour le moment',
            style: AppTypography.body(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}
