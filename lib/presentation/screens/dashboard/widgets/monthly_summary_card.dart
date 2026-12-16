import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:reel_text/reel_text.dart';
import 'package:rent_khata/core/theme/app_colors.dart';
import 'package:rent_khata/core/theme/app_typography.dart';
import 'package:rent_khata/core/utils/currency_formatter.dart';
import 'package:rent_khata/l10n/app_localizations.dart';

import '../../../../application/providers/dashboard_providers.dart';
import '../../../router/app_router.dart';
import '../../../widgets/bouncing_scale_wrapper.dart';

/// Monthly financial summary strip shown at the top of the dashboard.
/// Features a progress ring for paid rooms, rolling ReelText financial metrics,
/// Phosphor icons, and a unified status pill matching the app's clean design system.
class MonthlySummaryCard extends ConsumerWidget {
  const MonthlySummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final financialsAsync = ref.watch(filteredFinancialsProvider);
    final statusAsync = ref.watch(roomStatusListProvider);

    // A failed provider must not silently hide the summary — surface it.
    if (financialsAsync.hasError) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          '${AppLocalizations.of(context)!.errorPrefix}${financialsAsync.error}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: AppColors.errorOf(context)),
        ),
      );
    }

    final financials = financialsAsync.value;
    final items = statusAsync.value ?? const <RoomStatusItem>[];
    // No data yet (initial async gap) — hide until the first snapshot.
    // Zero occupied rooms, on the other hand, is a meaningful state: the
    // card below renders with zero figures instead of vanishing.
    if (financials == null) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final paidCount = items
        .where((i) => i.status == RoomStatusType.paid)
        .length;
    final total = items.length;
    final ratio = total > 0 ? (paidCount / total).clamp(0.0, 1.0) : 0.0;
    final isAllCollected = total > 0 && paidCount == total;

    final successColor = AppColors.successOf(context);
    final errorColor = AppColors.errorOf(context);

    final months = [
      l10n.january,
      l10n.february,
      l10n.march,
      l10n.april,
      l10n.may,
      l10n.june,
      l10n.july,
      l10n.august,
      l10n.september,
      l10n.october,
      l10n.november,
      l10n.december,
    ];
    final monthLabel =
        '${months[financials.month.month - 1]} ${financials.month.year}';

    return BouncingScaleWrapper(
      onTap: () => context.push(AppRoutes.reports),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.05 : 0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.4),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header: Month Capsule + Reports Hint Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.12 : 0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.22 : 0.15),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        PhosphorIcons.calendarBlank,
                        size: 13,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        monthLabel.toUpperCase(),
                        style: AppTypography.overline(color: theme.colorScheme.primary),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.06 : 0.04),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.reports,
                        style: AppTypography.caption(color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(width: 3),
                      Icon(
                        PhosphorIcons.arrowUpRight,
                        size: 12,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ],
            )
            .animate()
            .fadeIn(duration: 350.ms)
            .slideY(begin: -0.15, end: 0, duration: 350.ms, curve: Curves.easeOutCubic),

            const SizedBox(height: 12),

            // Subtle hairline divider
            Container(
              height: 1,
              width: double.infinity,
              color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.25 : 0.2),
            ),

            const SizedBox(height: 14),

            // Main Content: Left Progress Ring + Right Financial Figures
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. Left: Circular Progress Ring
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 74,
                      height: 74,
                      child: Stack(
                        fit: StackFit.expand,
                        alignment: Alignment.center,
                        children: [
                          // Background track
                          CircularProgressIndicator(
                            value: 1.0,
                            strokeWidth: 6,
                            strokeCap: StrokeCap.round,
                            color: theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.1 : 0.08),
                          ),
                          // Animated value track
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: ratio),
                            duration: const Duration(milliseconds: 900),
                            curve: Curves.easeOutCubic,
                            builder: (context, animatedRatio, _) =>
                                CircularProgressIndicator(
                              value: animatedRatio,
                              strokeWidth: 6,
                              strokeCap: StrokeCap.round,
                              color: isAllCollected
                                  ? successColor
                                  : theme.colorScheme.primary,
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                          // Center counter with ReelText
                          Center(
                            child: ReelText(
                              '$paidCount/$total',
                              options: const ReelTextOptions(
                                direction: ReelTextDirection.down,
                                duration: Duration(milliseconds: 380),
                                curve: Curves.easeOutCubic,
                                bounce: 0.35,
                              ),
                              style: AppTypography.titleMedium(color: theme.colorScheme.onSurface),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.roomsPaid,
                      style: AppTypography.caption(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                )
                .animate()
                .fadeIn(delay: 60.ms, duration: 400.ms)
                .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1), delay: 60.ms, duration: 400.ms, curve: Curves.easeOutCubic),

                const SizedBox(width: 18),

                // 2. Right: Financial Figures & Status Badges
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.collectedThisMonth.toUpperCase(),
                        style: AppTypography.overline(
                          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.9),
                        ),
                      ),
                      const SizedBox(height: 2),
                      ReelText(
                        formatCurrency(financials.collected),
                        options: const ReelTextOptions(
                          direction: ReelTextDirection.down,
                          duration: Duration(milliseconds: 450),
                          stagger: Duration(milliseconds: 30),
                          bounce: 0.4,
                          curve: Curves.easeOutCubic,
                        ),
                        style: AppTypography.hero(color: theme.colorScheme.onSurface),
                      ),
                      const SizedBox(height: 8),
                      // Single Unified Status Pill (Pending + Overdue)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8.5, vertical: 4),
                        decoration: BoxDecoration(
                          color: financials.overdueCount > 0
                              ? errorColor.withValues(alpha: isDark ? 0.12 : 0.08)
                              : isAllCollected
                                  ? successColor.withValues(alpha: isDark ? 0.12 : 0.08)
                                  : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.06 : 0.04),
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(
                            color: financials.overdueCount > 0
                                ? errorColor.withValues(alpha: isDark ? 0.3 : 0.22)
                                : isAllCollected
                                    ? successColor.withValues(alpha: isDark ? 0.3 : 0.22)
                                    : theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.2),
                            width: 1,
                          ),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isAllCollected && financials.pending == 0) ...[
                              Icon(
                                PhosphorIcons.checkCircle,
                                size: 12.5,
                                color: successColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                l10n.allOnTime,
                                style: AppTypography.badge(color: successColor),
                              ),
                            ] else ...[
                              Icon(
                                PhosphorIcons.hourglass,
                                size: 12,
                                color: financials.overdueCount > 0
                                    ? errorColor.withValues(alpha: 0.9)
                                    : theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 3.5),
                              ReelText(
                                '${formatCurrency(financials.pending)} ${l10n.pending.toLowerCase()}',
                                options: const ReelTextOptions(
                                  duration: Duration(milliseconds: 350),
                                ),
                                style: AppTypography.badge(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              if (financials.overdueCount > 0) ...[
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                  child: Container(
                                    width: 3.5,
                                    height: 3.5,
                                    decoration: BoxDecoration(
                                      color: errorColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                ReelText(
                                  '${financials.overdueCount} ${l10n.overdue.toLowerCase()}',
                                  options: const ReelTextOptions(
                                    duration: Duration(milliseconds: 350),
                                  ),
                                  style: AppTypography.badge(
                                    color: errorColor,
                                  ),
                                ),
                              ],
                            ],
                          ],
                        ),
                        ),
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(delay: 100.ms, duration: 400.ms)
                .slideX(begin: 0.1, end: 0, delay: 100.ms, duration: 400.ms, curve: Curves.easeOutCubic),
              ],
            ),
          ],
        ),
      ),
    );
  }
}