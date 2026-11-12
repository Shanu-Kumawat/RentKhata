/// Dashboard screen - main home screen.
library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:reel_text/reel_text.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:rent_khata/l10n/app_localizations.dart';

import '../../../application/providers/dashboard_providers.dart';
import '../../../application/providers/billing_providers.dart';
import '../../../application/providers/billing_cycle_providers.dart';
import '../../../application/providers/tenant_providers.dart';
import '../../../application/providers/property_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/bouncing_scale_wrapper.dart';
import '../../widgets/staggered_fade_in.dart';
import 'widgets/attention_bottom_sheet.dart';
import 'widgets/expiring_agreements_bottom_sheet.dart';
import 'widgets/monthly_summary_card.dart';
import 'widgets/premium_animated_orb.dart';
import 'widgets/unpaid_bills_bottom_sheet.dart';
import '../onboarding/widgets/premium_permission_sheet.dart';

/// Main dashboard screen showing financial overview and actionable items.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  void _refresh(WidgetRef ref) {
    ref.invalidate(dashboardSummaryProvider);
    ref.invalidate(unpaidBillsProvider);
    ref.invalidate(filteredFinancialsProvider);
    ref.invalidate(roomStatusListProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            icon: Icon(PhosphorIcons.question, size: 22),
            tooltip: l10n.helpAndSupport,
            onPressed: () async {
              final uri = Uri.parse('https://forms.gle/RKqyK34Px2ggcrEm6');
              try {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              } catch (e) {
                if (context.mounted) {
                  final l10n = AppLocalizations.of(context)!;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.couldNotOpenLink(e.toString()))),
                  );
                }
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _refresh(ref);
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 0. Monthly Summary
              StaggeredFadeIn(
                delay: const Duration(milliseconds: 0),
                child: const MonthlySummaryCard(),
              ),
              const SizedBox(height: 24),

              // 1. Top Section: Action Center (Priority Zone)
              StaggeredFadeIn(
                delay: Duration.zero,
                child: Column(
                  children: [
                    _SectionHeader(
                      title: l10n.attentionNeeded,
                    ),
                    const SizedBox(height: 12),
                    const _ActionRequiredSection(),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Bottom Section: Live Property Status
              StaggeredFadeIn(
                delay: const Duration(milliseconds: 200),
                child: Column(
                  children: [
                    _SectionHeader(
                      title: l10n.livePropertyStatus,
                    ),
                    const SizedBox(height: 12),
                    _LivePropertyStatusList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionRequiredSection extends ConsumerWidget {
  const _ActionRequiredSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unpaidBillsAsync = ref.watch(unpaidBillsProvider);
    final billingAttentionAsync = ref.watch(billingAttentionListProvider);
    final expiringAgreementsAsync = ref.watch(expiringAgreementsProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    // Compute loaded states
    final attentionItems = billingAttentionAsync.value ?? [];
    final unpaidBills = unpaidBillsAsync.value ?? [];
    final expiring = expiringAgreementsAsync.value ?? [];

    // A failed provider must never masquerade as "All caught up!" — surface
    // the error and let the user retry.
    final failedAsync = [billingAttentionAsync, unpaidBillsAsync, expiringAgreementsAsync]
        .where((a) => a.hasError)
        .toList();
    if (failedAsync.isNotEmpty && !failedAsync.first.isLoading) {
      final error = failedAsync.first.error;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Card(
          color: theme.colorScheme.errorContainer.withValues(alpha: 0.4),
          child: ListTile(
            leading: Icon(
              Icons.cloud_off_rounded,
              color: AppColors.errorOf(context),
            ),
            title: Text(l10n.errorPrefix),
            subtitle: Text('$error', maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: IconButton(
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () {
                ref.invalidate(unpaidBillsProvider);
                ref.invalidate(billingAttentionListProvider);
                ref.invalidate(expiringAgreementsProvider);
              },
            ),
          ),
        ),
      );
    }

    // If completely empty and finished loading, show empty state
    final isLoading =
        billingAttentionAsync.isLoading ||
        unpaidBillsAsync.isLoading ||
        expiringAgreementsAsync.isLoading;
    if (!isLoading &&
        attentionItems.isEmpty &&
        unpaidBills.isEmpty &&
        expiring.isEmpty) {
      return _EmptyAttentionCard();
    }

    if (isLoading &&
        attentionItems.isEmpty &&
        unpaidBills.isEmpty &&
        expiring.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.35),
            width: 1,
          ),
        ),
        child: const Center(
          child: SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    final errorColor = AppColors.errorOf(context);
    final neutralColor = theme.colorScheme.onSurfaceVariant;

    return Container(
      width: double.infinity,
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
          color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.35),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            if (attentionItems.isNotEmpty)
              _ActionTile(
                icon: PhosphorIcons.receipt,
                iconColor: neutralColor,
                title: l10n.pendingInvoices,
                count: attentionItems.length,
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) => DraggableScrollableSheet(
                      initialChildSize: 0.6,
                      maxChildSize: 0.9,
                      minChildSize: 0.4,
                      expand: false,
                      builder: (_, scrollController) => SingleChildScrollView(
                        controller: scrollController,
                        child: AttentionBottomSheet(
                          attentionItems: attentionItems,
                        ),
                      ),
                    ),
                  );
                },
              ),

            if (attentionItems.isNotEmpty &&
                (unpaidBills.isNotEmpty || expiring.isNotEmpty))
              Divider(
                height: 1,
                indent: 54,
                endIndent: 16,
                color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.25),
              ),

            if (unpaidBills.isNotEmpty)
              _ActionTile(
                icon: PhosphorIcons.wallet,
                iconColor: errorColor,
                title: l10n.collectPayments,
                count: unpaidBills.length,
                isUrgent: true,
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) => DraggableScrollableSheet(
                      initialChildSize: 0.6,
                      maxChildSize: 0.9,
                      minChildSize: 0.4,
                      expand: false,
                      builder: (_, scrollController) => SingleChildScrollView(
                        controller: scrollController,
                        child: UnpaidBillsBottomSheet(unpaidBills: unpaidBills),
                      ),
                    ),
                  );
                },
              ),

            if (unpaidBills.isNotEmpty && expiring.isNotEmpty)
              Divider(
                height: 1,
                indent: 54,
                endIndent: 16,
                color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.25),
              ),

            if (expiring.isNotEmpty)
              _ActionTile(
                icon: PhosphorIcons.handshake,
                iconColor: neutralColor,
                title: l10n.renewAgreements,
                count: expiring.length,
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) => DraggableScrollableSheet(
                      initialChildSize: 0.6,
                      maxChildSize: 0.9,
                      minChildSize: 0.4,
                      expand: false,
                      builder: (_, scrollController) => SingleChildScrollView(
                        controller: scrollController,
                        child: ExpiringAgreementsBottomSheet(
                          expiringAgreements: expiring,
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final int count;
  final bool isUrgent;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.count,
    this.isUrgent = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isUrgent
                      ? iconColor.withValues(alpha: isDark ? 0.14 : 0.1)
                      : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.07 : 0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isUrgent
                        ? iconColor.withValues(alpha: isDark ? 0.25 : 0.18)
                        : theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.2),
                    width: 1,
                  ),
                ),
                child: Icon(icon, color: iconColor, size: 19),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.cardTitle(color: theme.colorScheme.onSurface),
                ),
              ),
              // Count pill badge with rolling ReelText
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: isUrgent
                      ? iconColor.withValues(alpha: isDark ? 0.15 : 0.1)
                      : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isUrgent
                        ? iconColor.withValues(alpha: isDark ? 0.28 : 0.2)
                        : theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.2),
                    width: 1,
                  ),
                ),
                child: ReelText(
                  '$count',
                  options: const ReelTextOptions(
                    direction: ReelTextDirection.down,
                    duration: Duration(milliseconds: 350),
                    curve: Curves.easeOutCubic,
                  ),
                  style: AppTypography.badge(
                    color: isUrgent ? iconColor : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                PhosphorIcons.caretRight,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    )
    .animate()
    .fadeIn(duration: 350.ms)
    .slideX(
      begin: 0.05,
      end: 0,
      curve: Curves.easeOutCubic,
      duration: 350.ms,
    );
  }
}

/// Card shown when no tenants need billing attention.
class _EmptyAttentionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final successColor = AppColors.successOf(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.04 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.35),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: successColor.withValues(alpha: isDark ? 0.15 : 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              PhosphorIcons.check,
              size: 18,
              color: successColor,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.allCaughtUp,
                  style: AppTypography.cardTitle(color: theme.colorScheme.onSurface),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.noBillingCyclesEnding,
                  style: AppTypography.body(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    )
    .animate()
    .fadeIn(duration: 400.ms)
    .slideY(
          begin: 0.1,
          end: 0,
          duration: 500.ms,
          curve: Curves.easeOutCubic,
        )
        .then()
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(
          begin: -2,
          end: 2,
          duration: 3.seconds,
          curve: Curves.easeInOutSine,
        )
        .shimmer(
          delay: 2.seconds,
          duration: 2.seconds,
          color: Theme.of(
            context,
          ).colorScheme.primaryContainer.withValues(alpha: 0.8),
        );
  }
}

class _LivePropertyStatusList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusListAsync = ref.watch(roomStatusListProvider);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return statusListAsync.when(
      data: (items) {
        if (items.isEmpty) {
          return const _SmartEmptyState();
        }

        // Group items by property ID — two distinct properties can share a
        // name; the name is only a display label.
        final Map<int, List<RoomStatusItem>> grouped = {};
        for (final item in items) {
          grouped.putIfAbsent(item.propertyId, () => []).add(item);
        }

        final hasMultipleProperties = grouped.length > 1;

        if (!hasMultipleProperties) {
          // Single property setup: Unified Card Container like Attention Needed
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.04 : 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.35),
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: items.length,
                separatorBuilder: (context, i) => Divider(
                  height: 1,
                  indent: 70,
                  endIndent: 16,
                  color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.25 : 0.2),
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _RoomStatusTile(item: item, isGrouped: true);
                },
              ),
            ),
          )
          .animate()
          .fadeIn(duration: 350.ms)
          .slideY(
            begin: 0.06,
            end: 0,
            curve: Curves.easeOutCubic,
            duration: 350.ms,
          );
        }

        // Multiple properties setup (Option A): Collapsible Grouped Property Cards
        final propertyEntries = grouped.entries.toList();
        return Column(
          children: propertyEntries.map((entry) {
            final label = entry.value.first.propertyName.isEmpty
                ? l10n.property
                : entry.value.first.propertyName;
            return _PropertyGroupCard(
              propertyName: label,
              rooms: entry.value,
            );
          }).toList(),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, __) => Text('${AppLocalizations.of(context)!.errorPrefix}$e'),
    );
  }
}

class _SmartEmptyState extends ConsumerWidget {
  const _SmartEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allRoomsAsync = ref.watch(allRoomsStreamProvider());
    final propertiesAsync = ref.watch(propertiesStreamProvider());

    if (allRoomsAsync.isLoading || propertiesAsync.isLoading) {
      return const SizedBox(
        height: 120,
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    final properties = propertiesAsync.value ?? [];
    final rooms = allRoomsAsync.value ?? [];

    if (properties.isEmpty) {
      return _buildCard(
        context,
        icon: PhosphorIcons.buildings,
        title: "Let's Get Started",
        subtitle: "Add your first property to begin managing your tenants.",
        actionLabel: "Add Property",
        onAction: () => context.push('/properties/add'),
      );
    }

    if (rooms.isEmpty) {
      return _buildCard(
        context,
        icon: PhosphorIcons.door,
        title: "Property Ready! \u{1F389}",
        subtitle:
            "Your property is set up. Let's add your first room to start tracking rent.",
        actionLabel: "Add a Room",
        onAction: () => context.push('/properties/${properties.first.id}'),
      );
    }

    return _buildCard(
      context,
      icon: PhosphorIcons.userPlus,
      title: "Rooms Available",
      subtitle:
          "You have empty rooms waiting for tenants. Add a tenant to start tracking.",
      actionLabel: "Add Tenant",
      onAction: () async {
        final result = await context.push('/tenants/add');
        if (result == true) {
          if (!context.mounted) return;
          await PremiumPermissionSheet.showBiometrics(context, ref);
        }
      },
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String actionLabel,
    required VoidCallback onAction,
  }) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onAction,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              children: [
                PremiumAnimatedOrb(
                  icon: icon,
                  primaryColor: theme.colorScheme.primary,
                  secondaryColor: theme.colorScheme.secondary,
                  size: 130,
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: AppTypography.sectionTitle(color: theme.colorScheme.onSurface),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
                const SizedBox(height: 12),
                Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: AppTypography.body(color: theme.colorScheme.onSurfaceVariant),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 100.ms)
                    .slideY(begin: 0.2, end: 0),
                const SizedBox(height: 32),
                FilledButton.icon(
                      onPressed: onAction,
                      icon: Icon(PhosphorIcons.arrowRight, size: 18)
                          .animate(
                            onPlay: (controller) =>
                                controller.repeat(reverse: true),
                          )
                          .moveX(
                            begin: 0,
                            end: 4,
                            duration: 1.seconds,
                            curve: Curves.easeInOut,
                          ),
                      label: Text(
                        actionLabel,
                        style: AppTypography.cardTitle(color: theme.colorScheme.onPrimary),
                      ),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 16,
                        ),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 200.ms)
                    .slideY(begin: 0.2, end: 0),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 800.ms, curve: Curves.easeOutCubic);
  }
}

/// Collapsible unified card container for a property and its rooms in multi-property setups.
class _PropertyGroupCard extends StatefulWidget {
  final String propertyName;
  final List<RoomStatusItem> rooms;

  const _PropertyGroupCard({
    required this.propertyName,
    required this.rooms,
  });

  @override
  State<_PropertyGroupCard> createState() => _PropertyGroupCardState();
}

class _PropertyGroupCardState extends State<_PropertyGroupCard> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    final paidRooms = widget.rooms.where((r) => r.status == RoomStatusType.paid).length;
    final totalRooms = widget.rooms.length;
    final isAllPaid = totalRooms > 0 && paidRooms == totalRooms;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.04 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.35),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Interactive Property Header Row
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
                  child: Row(
                    children: [
                      Icon(
                        PhosphorIcons.buildings,
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          widget.propertyName,
                          style: context.textCardTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Health badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isAllPaid
                              ? AppColors.successOf(context).withValues(alpha: isDark ? 0.14 : 0.1)
                              : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$paidRooms/$totalRooms ${l10n.paid.toLowerCase()}',
                          style: AppTypography.badge(
                            color: isAllPaid ? AppColors.successOf(context) : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      // Animated Rotating Caret
                      AnimatedRotation(
                        turns: _isExpanded ? 0 : -0.25,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        child: Icon(
                          PhosphorIcons.caretDown,
                          size: 16,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Expandable Rooms List
            AnimatedCrossFade(
              firstChild: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Divider(
                    height: 1,
                    color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.25 : 0.2),
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: widget.rooms.length,
                    separatorBuilder: (context, i) => Divider(
                      height: 1,
                      indent: 70,
                      endIndent: 16,
                      color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.25 : 0.2),
                    ),
                    itemBuilder: (context, i) {
                      return _RoomStatusTile(
                        item: widget.rooms[i],
                        isGrouped: true,
                      );
                    },
                  ),
                ],
              ),
              secondChild: const SizedBox.shrink(),
              crossFadeState: _isExpanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 250),
              sizeCurve: Curves.easeOutCubic,
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomStatusTile extends StatelessWidget {
  final RoomStatusItem item;
  final bool isGrouped;

  const _RoomStatusTile({
    required this.item,
    this.isGrouped = false,
  });

  String _formatRoomLabel(AppLocalizations l10n, String roomNumber) {
    final trimmed = roomNumber.trim();
    if (RegExp(r'^\d+$').hasMatch(trimmed)) {
      return l10n.roomNumberUnit(trimmed);
    }
    return trimmed;
  }

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(context, item.status);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final roomLabel = _formatRoomLabel(
      AppLocalizations.of(context)!, item.roomNumber);

    final tileContent = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: isGrouped ? 12 : 13,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Leading Door Badge
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: isDark ? 0.14 : 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: color.withValues(alpha: isDark ? 0.25 : 0.18),
                width: 1,
              ),
            ),
            child: Icon(
              PhosphorIcons.door,
              color: color,
              size: 19,
            ),
          ),
          const SizedBox(width: 14),
          // Left Identity Stack: Tenant Name (Bold) + Room Name (Muted)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.tenantName,
                  style: context.textCardTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  roomLabel,
                  style: context.textBody,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Right Stack (Variation B): Clean Rent Amount (Top) + Sleek Status Dot & Label (Bottom)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (item.rentAmount > 0)
                Text(
                  '${formatCurrency(item.rentAmount)}/mo',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4.5),
                  Text(
                    item.statusLabel(AppLocalizations.of(context)!),
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: color,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );

    if (isGrouped) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/rooms/${item.roomId}'),
          child: tileContent,
        ),
      );
    }

    return BouncingScaleWrapper(
      onTap: () => context.push('/rooms/${item.roomId}'),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: isDark ? 0.04 : 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.35),
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: tileContent,
        ),
      ),
    );
  }

  Color _getStatusColor(BuildContext context, RoomStatusType status) {
    switch (status) {
      case RoomStatusType.paid:
        return AppColors.successOf(context);
      case RoomStatusType.advance:
        return Theme.of(context).colorScheme.primary;
      case RoomStatusType.pending:
        return Theme.of(context).colorScheme.onSurfaceVariant;
      case RoomStatusType.dueSoon:
        return AppColors.warningOf(context);
      case RoomStatusType.overdue:
        return AppColors.errorOf(context);
    }
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: AppTypography.sectionTitle(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
