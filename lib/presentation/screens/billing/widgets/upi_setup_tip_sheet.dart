/// Educational, trust-first bottom sheet for adding a UPI ID from a PDF invoice.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:rent_khata/l10n/app_localizations.dart';

import '../../../../application/providers/dashboard_providers.dart';
import '../../../../application/providers/repository_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';

/// Prompts the landlord to add their UPI ID with plain-language safety
/// reassurance, a "Where to find your UPI ID?" guide, and a live QR preview.
///
/// Returns the saved UPI ID string if saved, or `null` if dismissed.
class UpiSetupTipSheet extends ConsumerStatefulWidget {
  const UpiSetupTipSheet({super.key});

  static Future<String?> show(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const UpiSetupTipSheet(),
    );
  }

  @override
  ConsumerState<UpiSetupTipSheet> createState() => _UpiSetupTipSheetState();
}

class _UpiSetupTipSheetState extends ConsumerState<UpiSetupTipSheet> {
  final _formKey = GlobalKey<FormState>();
  final _upiController = TextEditingController();
  bool _isLoading = false;
  bool _showHelpGuide = false;
  String _validPreviewUpi = '';
  String _landlordName = 'Landlord';

  @override
  void initState() {
    super.initState();
    _loadLandlord();
    _upiController.addListener(_onUpiChanged);
  }

  Future<void> _loadLandlord() async {
    final landlord = await ref.read(landlordRepositoryProvider).getLandlord();
    if (mounted && landlord != null && landlord.name.isNotEmpty) {
      setState(() => _landlordName = landlord.name);
    }
  }

  void _onUpiChanged() {
    final text = _upiController.text.trim();
    final l10n = AppLocalizations.of(context);
    final isValid =
        text.isNotEmpty &&
        l10n != null &&
        validateUpiId(text, l10n) == null;
    final nextPreview = isValid ? text : '';
    if (nextPreview != _validPreviewUpi) {
      setState(() => _validPreviewUpi = nextPreview);
    }
  }

  @override
  void dispose() {
    _upiController.removeListener(_onUpiChanged);
    _upiController.dispose();
    super.dispose();
  }

  Future<void> _saveUpi() async {
    if (!_formKey.currentState!.validate()) return;
    final trimmed = _upiController.text.trim();
    if (trimmed.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      final repo = ref.read(landlordRepositoryProvider);
      final existing = await repo.getLandlord();

      await repo.upsertLandlord(
        name: existing?.name.isNotEmpty == true ? existing!.name : 'Landlord',
        upiId: trimmed,
        phone: existing?.phone,
        photoPath: existing?.photoPath,
      );

      ref.invalidate(landlordProvider);

      if (mounted) {
        Navigator.pop(context, trimmed);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context)!.errorPrefix}$e'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(20, 12, 20, bottomInset + 24),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Drag handle
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: cs.outline,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: cs.secondary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        PhosphorIcons.qrCode,
                        color: cs.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.upiTipSheetTitle,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  l10n.upiTipSheetSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),

                const SizedBox(height: 16),

                // Safety reassurance pill
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.successContainer,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: context.successColor.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        PhosphorIcons.shieldCheck,
                        size: 20,
                        color: context.successColor,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.upiTipSafetyBadge,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: context.successColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // UPI ID Input
                TextFormField(
                  controller: _upiController,
                  autofocus: true,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _saveUpi(),
                  decoration: InputDecoration(
                    labelText: l10n.upiIdLabel,
                    hintText: l10n.upiIdHint,
                    prefixIcon: const Icon(Icons.qr_code_2_rounded),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return l10n.validateUpiInvalid;
                    }
                    return validateUpiId(v, l10n);
                  },
                ),

                const SizedBox(height: 10),

                // Collapsible "Don't know your UPI ID?" guide
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => setState(() => _showHelpGuide = !_showHelpGuide),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 4,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          PhosphorIcons.question,
                          size: 16,
                          color: cs.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.upiTipWhereToFindTitle,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: cs.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          _showHelpGuide
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          size: 18,
                          color: cs.primary,
                        ),
                      ],
                    ),
                  ),
                ),
                if (_showHelpGuide)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cs.secondary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      l10n.upiTipWhereToFindBody,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: cs.onSurface,
                        height: 1.45,
                      ),
                    ),
                  ),

                // Live QR Preview once a valid UPI ID is typed
                if (_validPreviewUpi.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: cs.secondary,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: cs.outline),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: QrImageView(
                            data:
                                'upi://pay?pa=${Uri.encodeComponent(_validPreviewUpi)}&pn=${Uri.encodeComponent(_landlordName)}&cu=INR',
                            size: 72,
                            backgroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.upiTipLivePreviewLabel,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: context.successColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _validPreviewUpi,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                // Save CTA
                FilledButton(
                  onPressed: _isLoading ? null : _saveUpi,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: cs.onPrimary,
                          ),
                        )
                      : Text(
                          l10n.upiTipSaveAndUpdateBtn,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
