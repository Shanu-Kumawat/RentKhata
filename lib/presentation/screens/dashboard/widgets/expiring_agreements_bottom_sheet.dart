import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../application/providers/tenant_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import 'package:rent_khata/l10n/app_localizations.dart';

class ExpiringAgreementsBottomSheet extends StatelessWidget {
  final List<AgreementExpirationStatus> expiringAgreements;

  const ExpiringAgreementsBottomSheet({
    super.key,
    required this.expiringAgreements,
  });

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
                    PhosphorIcons.handshake,
                    color: theme.colorScheme.onSurfaceVariant,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.renewAgreements,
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
                AppLocalizations.of(context)!.selectTenantToUpdateAgreement,
                style: AppTypography.body(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: expiringAgreements.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, indent: 20, endIndent: 20),
            itemBuilder: (context, index) {
              final status = expiringAgreements[index];
              return _ExpiringAgreementTile(status: status);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ExpiringAgreementTile extends StatelessWidget {
  final AgreementExpirationStatus status;

  const _ExpiringAgreementTile({required this.status});

  @override
  Widget build(BuildContext context) {
    final isExpired = status.isExpired;
    final statusColor = isExpired ? AppColors.errorOf(context) : AppColors.warningOf(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      onTap: () {
        Navigator.pop(context);
        context.push('/rooms/${status.occupancy.roomId}');
      },
      title: Row(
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
              status.occupancy.tenantName ??
                  AppLocalizations.of(context)!.tenantLabel,
              style: AppTypography.cardTitle(color: Theme.of(context).colorScheme.onSurface),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      subtitle: Text(
        isExpired
            ? AppLocalizations.of(context)!.expiredDaysAgo(-status.daysRemaining)
            : AppLocalizations.of(context)!.expiringInDays(status.daysRemaining),
        style: AppTypography.caption(color: statusColor),
      ),
      trailing: FilledButton.tonal(
        onPressed: () {
          Navigator.pop(context);
          context.push('/rooms/${status.occupancy.roomId}');
        },
        style: FilledButton.styleFrom(
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          AppLocalizations.of(context)!.renewBtn,
          style: AppTypography.badge(),
        ),
      ),
    );
  }
}
