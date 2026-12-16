/// Quick Setup screen (Step 3 of 3): First property + optional landlord name.
library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../application/providers/analytics_provider.dart';
import '../../../application/providers/dashboard_providers.dart';
import '../../../application/providers/repository_providers.dart';
import '../../../core/utils/validators.dart';

/// Final onboarding step: collects first property name and optional landlord name
/// (never asks for UPI ID or phone during initial onboarding to keep friction low
/// and trust high).
class AddFirstPropertyScreen extends ConsumerStatefulWidget {
  const AddFirstPropertyScreen({super.key});

  @override
  ConsumerState<AddFirstPropertyScreen> createState() =>
      _AddFirstPropertyScreenState();
}

class _AddFirstPropertyScreenState
    extends ConsumerState<AddFirstPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _propertyNameController = TextEditingController();
  final _landlordNameController = TextEditingController();
  final _propertyFocusNode = FocusNode();

  bool _isLoading = false;
  bool _isSuccess = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) _propertyFocusNode.requestFocus();
      });
    });
  }

  @override
  void dispose() {
    _propertyNameController.dispose();
    _landlordNameController.dispose();
    _propertyFocusNode.dispose();
    super.dispose();
  }

  Future<void> _saveOptionalLandlordName() async {
    final landlordName = _landlordNameController.text.trim();
    if (landlordName.isEmpty) return;

    final landlordRepo = ref.read(landlordRepositoryProvider);
    final existing = await landlordRepo.getLandlord();
    await landlordRepo.upsertLandlord(
      name: landlordName,
      upiId: existing?.upiId,
      phone: existing?.phone,
      photoPath: existing?.photoPath,
    );
    ref.invalidate(landlordProvider);
  }

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    ref.invalidate(isFirstLaunchProvider);
    await ref.read(analyticsServiceProvider).logOnboardingCompleted();
  }

  Future<void> _saveProperty() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final repo = ref.read(propertyRepositoryProvider);
      await repo.createProperty(
        name: _propertyNameController.text.trim(),
        address: null,
      );

      await _saveOptionalLandlordName();
      await _finishOnboarding();

      if (mounted) {
        setState(() {
          _isLoading = false;
          _isSuccess = true;
        });

        await Future.delayed(const Duration(milliseconds: 650));

        if (mounted) {
          context.go('/dashboard');
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context)!.errorPrefix}$e'),
          ),
        );
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _skipForNow() async {
    try {
      await _saveOptionalLandlordName();
    } catch (_) {
      // Non-fatal on skip; ContextualProfileSheet will catch it at first bill.
    }
    await _finishOnboarding();
    if (mounted) {
      context.go('/dashboard');
    }
  }

  void _applySuggestion(String suggestion) {
    _propertyNameController.text = suggestion;
    _propertyNameController.selection = TextSelection.fromPosition(
      TextPosition(offset: _propertyNameController.text.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    final suggestions = [
      l10n.propertyChipPg,
      l10n.propertyChipApartment,
      l10n.propertyChipShop,
      l10n.propertyChipHome,
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Step progress bar (3 of 3) + Skip
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: 1.0,
                          minHeight: 4,
                          backgroundColor: colorScheme.outline.withValues(
                            alpha: 0.4,
                          ),
                          valueColor: AlwaysStoppedAnimation(
                            colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    TextButton(
                      onPressed: _isLoading ? null : _skipForNow,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        l10n.skipForNowBtn,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Header
                Text(
                      l10n.whatAreYouManaging,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        letterSpacing: -0.5,
                        color: colorScheme.onSurface,
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.08, end: 0, curve: Curves.easeOutCubic),

                const SizedBox(height: 8),

                Text(
                      l10n.giveFirstPropertyTitle,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 120.ms, duration: 350.ms)
                    .slideY(begin: 0.08, end: 0, curve: Curves.easeOutCubic),

                const SizedBox(height: 28),

                // Property name field
                TextFormField(
                  controller: _propertyNameController,
                  focusNode: _propertyFocusNode,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.propertyNameLabel,
                    hintText: l10n.propertyNameHint,
                    prefixIcon: Icon(
                      Icons.apartment_rounded,
                      color: colorScheme.primary,
                    ),
                  ),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (v) => validateRequired(
                    v,
                    l10n,
                    l10n.propertyNameRequiredLabel,
                  ),
                ),

                const SizedBox(height: 14),

                // Localized suggestion chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: suggestions.map((suggestion) {
                    return ActionChip(
                      label: Text(
                        suggestion,
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                      onPressed: () => _applySuggestion(suggestion),
                      backgroundColor: colorScheme.surface,
                      side: BorderSide(color: colorScheme.outline),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                // Optional Landlord Name field (used on invoices & receipts)
                TextFormField(
                  controller: _landlordNameController,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.yourNameOptionalLabel,
                    hintText: l10n.yourNameOptionalHint,
                    prefixIcon: Icon(
                      Icons.person_outline_rounded,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _saveProperty(),
                ),

                const SizedBox(height: 36),

                // Submit CTA
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      backgroundColor: _isSuccess
                          ? colorScheme.tertiary
                          : colorScheme.primary,
                      foregroundColor: _isSuccess
                          ? colorScheme.onTertiary
                          : colorScheme.onPrimary,
                    ),
                    onPressed: (_isLoading || _isSuccess)
                        ? null
                        : _saveProperty,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: _isSuccess
                          ? Icon(
                              Icons.check_circle_outline_rounded,
                              color: colorScheme.onTertiary,
                              size: 30,
                              key: const ValueKey('success'),
                            )
                          : _isLoading
                          ? SizedBox(
                              height: 22,
                              width: 22,
                              key: const ValueKey('loading'),
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: colorScheme.onPrimary,
                              ),
                            )
                          : Text(
                              l10n.continueBtn,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.3,
                              ),
                              key: const ValueKey('text'),
                            ),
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
