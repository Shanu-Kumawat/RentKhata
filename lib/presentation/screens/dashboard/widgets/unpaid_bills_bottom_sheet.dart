import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../domain/entities/bill.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import 'package:rent_khata/l10n/app_localizations.dart';

class UnpaidBillsBottomSheet extends StatelessWidget {
  final List<Bill> unpaidBills;

  const UnpaidBillsBottomSheet({super.key, required this.unpaidBills});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Calculate aggregated status color
    Color headerColor = AppColors.errorOf(context);
    if (!unpaidBills.any((b) => b.isOverdue)) {
      if (unpaidBills.any((b) => b.isDueSoon)) {
        headerColor = AppColors.warningOf(context);
      } else {
        headerColor = theme.colorScheme.onSurfaceVariant;
      }
    }

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: headerColor.withValues(alpha: isDark ? 0.14 : 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: headerColor.withValues(alpha: isDark ? 0.25 : 0.18),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    PhosphorIcons.wallet,
                    color: headerColor,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.collectPayments,
                  style: AppTypography.sectionTitle(color: theme.colorScheme.onSurface),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppLocalizations.of(context)!.selectBillToCollect,
                style: AppTypography.body(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: unpaidBills.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, indent: 20, endIndent: 20),
            itemBuilder: (context, index) {
              final bill = unpaidBills[index];
              return _UnpaidBillTile(bill: bill);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _UnpaidBillTile extends StatelessWidget {
  final Bill bill;

  const _UnpaidBillTile({required this.bill});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    
    Color statusColor;
    String statusText;

    if (bill.isOverdue) {
      statusColor = AppColors.errorOf(context);
      statusText = l10n.overdueSinceDate(
        '${bill.dueDate?.day ?? ''}/${bill.dueDate?.month ?? ''}',
      );
    } else if (bill.isDueSoon) {
      statusColor = AppColors.warningOf(context);
      statusText = l10n.statusDueSoon;
    } else if (bill.isAdvance) {
      statusColor = theme.colorScheme.primary;
      statusText = l10n.statusAdvance;
    } else {
      statusColor = theme.colorScheme.onSurfaceVariant;
      statusText = l10n.statusPending;
    }

    final tenantName = bill.tenantName ?? l10n.unknownTenant;
    final roomName = bill.roomNumber ?? l10n.unknownRoom;
    final propertyName = bill.propertyName ?? '';

    return InkWell(
      onTap: () {
        Navigator.pop(context);
        context.push('/bills/${bill.id}', extra: bill);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                tenantName.isNotEmpty ? tenantName[0].toUpperCase() : '?',
                style: AppTypography.cardTitle(color: theme.colorScheme.primary),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tenantName,
                    style: AppTypography.cardTitle(color: theme.colorScheme.onSurface),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    propertyName.isNotEmpty
                        ? '$roomName • $propertyName'
                        : roomName,
                    style: AppTypography.body(color: theme.colorScheme.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          statusText,
                          style: AppTypography.caption(color: statusColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatCurrency(bill.pendingAmount),
                  style: AppTypography.cardTitle(color: theme.colorScheme.onSurface),
                ),
                const SizedBox(height: 6),
                FilledButton.tonal(
                  onPressed: () {
                    Navigator.pop(context);
                    context.push('/bills/${bill.id}', extra: bill);
                  },
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    l10n.collectLabel,
                    style: AppTypography.badge(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
