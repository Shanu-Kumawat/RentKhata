import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rent_khata/core/utils/currency_formatter.dart';
import 'package:rent_khata/l10n/app_localizations.dart';

import '../../../../application/providers/dashboard_providers.dart';
import '../../../router/app_router.dart';
import '../../../widgets/bouncing_scale_wrapper.dart';
/// Monthly financial summary strip shown at the top of the dashboard.
/// Collected-vs-pending for the selected month + paid-room progress ring.
/// Tapping opens Reports.
class MonthlySummaryCard extends ConsumerWidget {
  const MonthlySummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final financialsAsync = ref.watch(filteredFinancialsProvider);
    final statusAsync = ref.watch(roomStatusListProvider);

    final financials = financialsAsync.valueOrNull;
    final items = statusAsync.valueOrNull ?? const <RoomStatusItem>[];
    if (financials == null || items.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final paidCount = items
        .where((i) => i.status == RoomStatusType.paid)
        .length;
    final total = items.length;
    final ratio = total > 0 ? paidCount / total : 0.0;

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
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: theme.colorScheme.primary.withValues(alpha: 0.15),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Column(
              children: [
                SizedBox(
                  width: 72,
                  height: 72,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: ratio),
                        duration: const Duration(milliseconds: 900),
                        curve: Curves.easeOutCubic,
                        builder: (context, animatedRatio, _) =>
                            CircularProgressIndicator(
                          value: animatedRatio,
                          strokeWidth: 6,
                          strokeCap: StrokeCap.round,
                          color: theme.colorScheme.primary,
                          backgroundColor: theme.colorScheme.onSurface
                              .withValues(alpha: 0.08),
                        ),
                      ),
                      Center(
                        child: Text(
                          '$paidCount/$total',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.roomsPaid,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            )
            .animate()
            .fadeIn(duration: 400.ms)
            .slideY(begin: 0.15, end: 0, duration: 400.ms, curve: Curves.easeOutCubic),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    monthLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 350.ms)
                  .slideY(begin: 0.3, end: 0, duration: 350.ms, curve: Curves.easeOutCubic),
                  const SizedBox(height: 4),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: financials.collected),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => Text(
                      formatCurrency(value),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 80.ms, duration: 400.ms)
                  .slideY(
                    begin: 0.25,
                    end: 0,
                    delay: 80.ms,
                    duration: 400.ms,
                    curve: Curves.easeOutCubic,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.collectedThisMonth,
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 140.ms, duration: 400.ms),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${formatCurrency(financials.pending)} ${l10n.pending.toLowerCase()}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      if (financials.overdueCount > 0) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${l10n.overdue.toLowerCase()} · ${financials.overdueCount}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 400.ms)
                  .slideY(
                    begin: 0.2,
                    end: 0,
                    delay: 200.ms,
                    duration: 400.ms,
                    curve: Curves.easeOutCubic,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}