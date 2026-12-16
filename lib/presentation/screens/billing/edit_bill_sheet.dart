/// Edit bill sheet with payment-aware restrictions.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../application/providers/repository_providers.dart';
import '../../../application/providers/billing_providers.dart';
import '../../../application/providers/dashboard_providers.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/validators.dart';
import '../../../domain/entities/bill.dart';
import '../../../core/utils/l10n_helpers.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../../services/image_service.dart';

/// Bottom sheet to edit a bill with payment-aware restrictions.
/// - Unpaid bills: full editing allowed
/// - Partially paid: only notes, due date, amount (increase only)
/// - Fully paid: not editable (should not open this sheet)
class EditBillSheet extends ConsumerStatefulWidget {
  final Bill bill;

  const EditBillSheet({super.key, required this.bill});

  @override
  ConsumerState<EditBillSheet> createState() => _EditBillSheetState();
}

class _EditBillSheetState extends ConsumerState<EditBillSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _notesController;
  
  // Electricity specific controllers
  late final TextEditingController _prevReadingController;
  late final TextEditingController _currReadingController;
  late final TextEditingController _rateController;

  DateTime? _dueDate;
  bool _isLoading = false;
  // Stores only the relative filename, not absolute path.
  String? _meterPhoto;
  String? _existingPhotoPath;

  /// Whether this bill has any payments
  bool get _hasPayments => widget.bill.paidAmount > 0;

  /// Whether amount can be edited (always true, but restricted for partial bills)
  bool get _canEditAmount => true;

  /// Minimum allowed amount (must be >= paid amount)
  double get _minimumAmount => widget.bill.paidAmount;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.bill.amount.toStringAsFixed(0),
    );
    _notesController = TextEditingController(text: widget.bill.notes ?? '');
    
    // Init electricity controllers
    _prevReadingController = TextEditingController(
      text: widget.bill.electricityPrevReading?.toStringAsFixed(1) ?? '',
    );
    _currReadingController = TextEditingController(
      text: widget.bill.electricityCurrReading?.toStringAsFixed(1) ?? '',
    );
    _rateController = TextEditingController(
      text: widget.bill.electricityRateAtBilling?.toStringAsFixed(2) ?? '',
    );

    if (widget.bill.billType == BillType.electricity) {
      _prevReadingController.addListener(_calculateElectricityAmount);
      _currReadingController.addListener(_calculateElectricityAmount);
      _rateController.addListener(_calculateElectricityAmount);
    }

    _dueDate = widget.bill.dueDate;
    _existingPhotoPath = widget.bill.meterPhotoPath;
  }

  void _calculateElectricityAmount() {
    if (widget.bill.billType != BillType.electricity) return;
    
    final prev = double.tryParse(_prevReadingController.text) ?? 0.0;
    final curr = double.tryParse(_currReadingController.text) ?? 0.0;
    final rate = double.tryParse(_rateController.text) ?? 0.0;
    
    if (curr >= prev) {
      final units = curr - prev;
      final total = units * rate;
      // Update amount automatically
      if (_amountController.text != total.toStringAsFixed(0)) {
        _amountController.text = total.toStringAsFixed(0);
      }
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    _prevReadingController.dispose();
    _currReadingController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  Future<void> _pickMeterPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(AppLocalizations.of(context)!.takePhoto),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(AppLocalizations.of(context)!.chooseFromGallery),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      final imageService = ImageService();
      final fileName = await imageService.pickAndSaveImage(source: source);
      if (fileName != null) {
        setState(() => _meterPhoto = fileName);
      }
    }
  }

  Future<void> _selectDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  Future<void> _saveBill() async {
    if (!_formKey.currentState!.validate()) return;

    final amount = double.parse(_amountController.text);

    // Validate amount is not less than paid amount
    if (amount < _minimumAmount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(
              context,
            )!.amountCannotBeLessThanPaid(formatCurrency(_minimumAmount)),
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final repo = ref.read(billingRepositoryProvider);

      // Create updated bill
      final updatedBill = widget.bill.copyWith(
        amount: _canEditAmount ? amount : widget.bill.amount,
        notes: _notesController.text.isEmpty ? null : _notesController.text,
        dueDate: _dueDate,
        meterPhotoPath:
            _meterPhoto ??
            _existingPhotoPath, // Use filename stored from new pick or existing
        electricityPrevReading: widget.bill.billType == BillType.electricity
            ? double.tryParse(_prevReadingController.text)
            : widget.bill.electricityPrevReading,
        electricityCurrReading: widget.bill.billType == BillType.electricity
            ? double.tryParse(_currReadingController.text)
            : widget.bill.electricityCurrReading,
        electricityRateAtBilling: widget.bill.billType == BillType.electricity
            ? double.tryParse(_rateController.text)
            : widget.bill.electricityRateAtBilling,
        // Charges must stay in lockstep with the effective amount — at
        // creation amount == charges (rounded), and the detail card shows
        // both; letting charges go stale makes the card contradict the total.
        electricityCharges: widget.bill.billType == BillType.electricity
            ? (_canEditAmount ? amount : widget.bill.amount)
            : widget.bill.electricityCharges,
        // Recalculate pending amount if amount changed
        pendingAmount: _canEditAmount
            ? amount - widget.bill.paidAmount
            : widget.bill.pendingAmount,
      );

      final success = await repo.updateBill(updatedBill);

      if (success && mounted) {
        // Invalidate providers to refresh UI
        ref.invalidate(billByIdProvider(widget.bill.id));
        ref.invalidate(billsForOccupancyProvider(widget.bill.occupancyId));
        ref.invalidate(
          billsForOccupancyStreamProvider(widget.bill.occupancyId),
        );
        ref.invalidate(unpaidBillsProvider);
        ref.invalidate(dashboardSummaryProvider);
        // updateBill writes an audit row; refresh the history section.
        ref.invalidate(auditLogsForBillProvider(widget.bill.id));

        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.billUpdatedSuccessfully,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.error(e.toString())),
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

    // Check if there is a photo to display
    final hasPhoto =
        _meterPhoto != null ||
        (_existingPhotoPath != null && _existingPhotoPath!.isNotEmpty);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.editBill,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),

                // Warning for partial payments
                if (_hasPayments) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.warningContainer,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: context.warningColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: context.warningColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            AppLocalizations.of(
                              context,
                            )!.partiallyPaidBillWarning,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: context.warningColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),

                // Bill summary
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${getBillTypeLabel(AppLocalizations.of(context)!, widget.bill.billType).toUpperCase()} - ${widget.bill.billingPeriod}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_hasPayments) ...[
                        const SizedBox(height: 4),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.paidAmount(formatCurrency(widget.bill.paidAmount)),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.tertiary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Meter Photo Section (Only for electricity bills)
                if (widget.bill.billType == BillType.electricity) ...[
                  Text(
                    AppLocalizations.of(context)!.meterPhoto,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  if (hasPhoto)
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: _meterPhoto != null
                              ? Image.file(
                                  File(
                                    ImageService.resolveImagePathSync(
                                      _meterPhoto!,
                                    ),
                                  ),
                                  height: 150,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(
                                    ImageService.resolveImagePathSync(
                                      _existingPhotoPath!,
                                    ),
                                  ),
                                  height: 150,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (c, e, s) => Container(
                                    height: 150,
                                    color: theme.colorScheme.surfaceContainerHighest,
                                    child: Center(
                                      child: Icon(
                                        Icons.broken_image,
                                        color: context.textMuted,
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: CircleAvatar(
                            backgroundColor: Colors.black54,
                            child: IconButton(
                              icon: const Icon(Icons.edit, color: Colors.white),
                              onPressed: _pickMeterPhoto,
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    InkWell(
                      onTap: _pickMeterPhoto,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: theme.colorScheme.outline,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.add_a_photo_outlined,
                                size: 32,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppLocalizations.of(context)!.addMeterPhoto,
                                style: TextStyle(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                ],

                // Electricity fields
                if (widget.bill.billType == BillType.electricity) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _prevReadingController,
                          enabled: _canEditAmount,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.previous,
                            prefixIcon: const Icon(Icons.speed_outlined),
                          ),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _currReadingController,
                          enabled: _canEditAmount,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.current,
                            prefixIcon: const Icon(Icons.speed),
                          ),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _rateController,
                    enabled: _canEditAmount,
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.ratePerUnit,
                      prefixIcon: const Icon(Icons.currency_rupee),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  ),
                  const SizedBox(height: 24),
                ],

                // Amount (disabled if has payments, or show min value info)
                TextFormField(
                  controller: _amountController,
                  enabled: _canEditAmount,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.billAmountLabel,
                    prefixIcon: const Icon(Icons.currency_rupee),
                    helperText: _hasPayments
                        ? AppLocalizations.of(
                            context,
                          )!.minAmount(formatCurrency(widget.bill.paidAmount))
                        : null,
                  ),
                  keyboardType: TextInputType.number,
                  validator: (v) => validatePositiveNumber(
                    v,
                    AppLocalizations.of(context)!,
                  ),
                ),
                const SizedBox(height: 16),

                // Due date
                InkWell(
                  onTap: _selectDueDate,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: AppLocalizations.of(context)!.dueDate,
                      prefixIcon: const Icon(Icons.calendar_today_outlined),
                      suffixIcon: _dueDate != null
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () => setState(() => _dueDate = null),
                            )
                          : null,
                    ),
                    child: Text(
                      _dueDate != null
                          ? '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}'
                          : AppLocalizations.of(context)!.notSet,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Notes
                TextFormField(
                  controller: _notesController,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.notesOptional,
                    prefixIcon: const Icon(Icons.note_outlined),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 24),

                // Save button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveBill,
                    child: _isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: context.onPrimaryColor,
                            ),
                          )
                        : Text(AppLocalizations.of(context)!.saveChanges),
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
