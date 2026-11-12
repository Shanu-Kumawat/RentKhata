import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import '../../../../domain/entities/billing_status.dart';
import '../../../../domain/entities/bill.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class AttentionBottomSheet extends StatelessWidget {
  final List<BillingAttentionItem> attentionItems;

  const AttentionBottomSheet({super.key, required this.attentionItems});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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
                    color: theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    PhosphorIcons.receipt,
                    color: theme.colorScheme.onSurfaceVariant,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.pendingInvoices,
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
                AppLocalizations.of(context)!.selectTenantToGenerateBill,
                style: AppTypography.body(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: attentionItems.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, indent: 20, endIndent: 20),
            itemBuilder: (context, index) {
              final item = attentionItems[index];
              return _BillingAttentionTile(item: item);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _BillingAttentionTile extends StatelessWidget {
  final BillingAttentionItem item;

  const _BillingAttentionTile({required this.item});

  IconData _getBillIcon(BillType type) => switch (type) {
    BillType.rent => PhosphorIcons.house,
    BillType.electricity => PhosphorIcons.lightning,
    BillType.water => PhosphorIcons.drop,
    BillType.maintenance => PhosphorIcons.wrench,
    BillType.other => PhosphorIcons.receipt,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final statusColor = switch (item.status) {
      BillingCycleStatus.overdue => AppColors.errorOf(context),
      BillingCycleStatus.dueSoon => AppColors.warningOf(context),
      BillingCycleStatus.pending => theme.colorScheme.onSurfaceVariant,
      // A visible success tone — transparent rendered an invisible tile.
      BillingCycleStatus.upToDate => AppColors.successOf(context),
    };

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      onTap: () {
        Navigator.pop(context); // close sheet
        context.push(
          '/rooms/${item.roomId}?createBill=true'
          '&cycleStart=${item.cycleStart.toIso8601String()}'
          '&cycleEnd=${item.cycleEnd.toIso8601String()}'
          '&billType=${item.billType.name}',
        );
      },
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: statusColor.withValues(alpha: isDark ? 0.14 : 0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: statusColor.withValues(alpha: isDark ? 0.25 : 0.18),
            width: 1,
          ),
        ),
        child: Icon(
          _getBillIcon(item.billType),
          color: statusColor,
          size: 18,
        ),
      ),
      title: Text(
        '${AppLocalizations.of(context)!.roomNumberUnit(item.roomNumber)} - ${item.tenantName}',
        style: AppTypography.cardTitle(color: theme.colorScheme.onSurface),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        item.dueDescription(AppLocalizations.of(context)!),
        style: AppTypography.caption(color: statusColor),
      ),
      trailing: FilledButton.tonal(
        onPressed: () {
          Navigator.pop(context);
          context.push(
            '/rooms/${item.roomId}?createBill=true'
            '&cycleStart=${item.cycleStart.toIso8601String()}'
            '&cycleEnd=${item.cycleEnd.toIso8601String()}'
            '&billType=${item.billType.name}',
          );
        },
        style: FilledButton.styleFrom(
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          AppLocalizations.of(context)!.createBillBtn,
          style: AppTypography.badge(),
        ),
      ),
    );
  }
}
