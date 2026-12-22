library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:pdf/pdf.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:printing/printing.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:file_picker/file_picker.dart';
import '../../../application/providers/dashboard_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/share_bottom_sheet.dart';
import '../billing/widgets/upi_setup_tip_sheet.dart';
import '../../../services/share_service.dart';

/// Rasterized page payload displayed inside [PdfPreviewScreen].
class PdfPreviewRenderedPage {
  final Uint8List pngBytes;
  final int width;
  final int height;

  const PdfPreviewRenderedPage({
    required this.pngBytes,
    required this.width,
    required this.height,
  });
}

/// Callback signature for rasterizing PDF bytes into PNG pages.
typedef PdfRasterLoader =
    Stream<PdfPreviewRenderedPage> Function(Uint8List pdfBytes, double dpi);

/// Unified in-app PDF preview with share, save, and optional first-time UPI QR tip.
class PdfPreviewScreen extends ConsumerStatefulWidget {
  final File pdfFile;
  final String title;
  final String? shareSubject;
  final String? shareText;
  final String? suggestedFileName;
  final ShareContentType? shareContentType;
  final Future<void> Function()? onShareAsMessage;

  /// Optional callback invoked when the user adds their UPI ID from the
  /// first-time invoice tip banner; regenerates the PDF in place with QR.
  final Future<File> Function(String newUpiId)? onRegenerateWithUpi;

  /// Optional test hook overriding reading bytes from [pdfFile] so widget tests
  /// under FakeAsync don't block on real async file I/O.
  @visibleForTesting
  final Future<Uint8List> Function()? bytesLoaderOverride;

  /// Optional test hook overriding native `Printing.raster` page rendering.
  @visibleForTesting
  final PdfRasterLoader? rasterLoaderOverride;

  const PdfPreviewScreen({
    super.key,
    required this.pdfFile,
    required this.title,
    this.shareSubject,
    this.shareText,
    this.suggestedFileName,
    this.shareContentType,
    this.onShareAsMessage,
    this.onRegenerateWithUpi,
    this.bytesLoaderOverride,
    this.rasterLoaderOverride,
  });

  @override
  ConsumerState<PdfPreviewScreen> createState() => _PdfPreviewScreenState();
}

class _PdfPreviewScreenState extends ConsumerState<PdfPreviewScreen> {
  static const _upiTipPrefKey = 'has_seen_upi_pdf_tip';

  late File _currentPdfFile;
  late Future<Uint8List> _bytesFuture;
  int _pdfRevision = 0;
  bool _isSharing = false;
  bool _isSaving = false;
  bool _showUpiTip = false;

  @override
  void initState() {
    super.initState();
    _currentPdfFile = widget.pdfFile;
    _bytesFuture =
        widget.bytesLoaderOverride?.call() ?? _currentPdfFile.readAsBytes();
    _checkUpiTipEligibility();
  }

  Future<void> _checkUpiTipEligibility() async {
    if (widget.shareContentType != ShareContentType.invoice ||
        widget.onRegenerateWithUpi == null) {
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final hasSeen = prefs.getBool(_upiTipPrefKey) ?? false;
    if (hasSeen || !mounted) return;

    final landlord = await ref.read(landlordProvider.future);
    final hasUpi =
        landlord?.upiId != null && landlord!.upiId!.trim().isNotEmpty;
    if (!hasUpi && mounted) {
      setState(() => _showUpiTip = true);
    }
  }

  Future<void> _dismissUpiTip() async {
    setState(() => _showUpiTip = false);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_upiTipPrefKey, true);
  }

  Future<void> _openUpiSetupSheet() async {
    final savedUpi = await UpiSetupTipSheet.show(context);
    if (savedUpi == null || savedUpi.isEmpty || !mounted) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_upiTipPrefKey, true);

    final regenerate = widget.onRegenerateWithUpi;
    if (regenerate == null) return;

    await _withLoading(() async {
      final updatedFile = await regenerate(savedUpi);
      if (!mounted) return;
      setState(() {
        _currentPdfFile = updatedFile;
        _bytesFuture = updatedFile.readAsBytes();
        _pdfRevision++;
        _showUpiTip = false;
      });
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.upiTipAddedSuccess),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _sharePdfFile() async {
    if (_isSharing) return;
    setState(() => _isSharing = true);

    try {
      final shareService = ShareService();
      await shareService.shareFiles(
        files: [_currentPdfFile],
        text: widget.shareText,
        subject: widget.shareSubject ?? widget.title,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.errorSharingPdf(e.toString()),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSharing = false);
    }
  }

  Future<void> _withLoading(Future<void> Function() action) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await action();
    } finally {
      if (mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }
  }

  Future<void> _shareAsMessage() async {
    final onShareAsMessage = widget.onShareAsMessage;
    if (onShareAsMessage == null) return;
    if (_isSharing) return;
    setState(() => _isSharing = true);

    try {
      await onShareAsMessage();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.errorSharingMessage(e.toString()),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSharing = false);
    }
  }

  Future<void> _handleShareTap() async {
    if (_isSharing) return;

    await _withLoading(() async {
      final shareType = widget.shareContentType;
      final messageShare = widget.onShareAsMessage;
      if (shareType != null && messageShare != null) {
        await ShareBottomSheet.show(
          context: context,
          contentType: shareType,
          onShareAsMessage: _shareAsMessage,
          onShareAsPdf: _sharePdfFile,
        );
        return;
      }

      await _sharePdfFile();
    });
  }

  String _normalizedPdfFileName(String rawName, String defaultPdfName) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) return defaultPdfName;
    return trimmed.toLowerCase().endsWith('.pdf') ? trimmed : '$trimmed.pdf';
  }

  String _folderLabelFromName(String name, String fallbackDownloadsName) {
    final lowerName = name.toLowerCase();
    if (lowerName == 'download' || lowerName == 'downloads') {
      return fallbackDownloadsName;
    }
    if (name.trim().isEmpty) return fallbackDownloadsName;
    return name;
  }

  Future<void> _savePdf() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    final l10n = AppLocalizations.of(context)!;
    final defaultName = _normalizedPdfFileName(
      widget.suggestedFileName ?? p.basename(_currentPdfFile.path),
      l10n.documentPdf,
    );

    await _withLoading(() async {
      try {
        final bytes = await _currentPdfFile.readAsBytes();

        // Let user choose directory & filename via native picker (SAF on Android, Files app on iOS)
        final outputUri = await FilePicker.saveFile(
          dialogTitle: l10n.save,
          fileName: defaultName,
          type: FileType.custom,
          allowedExtensions: ['pdf'],
          bytes: bytes,
        );

        if (outputUri != null) {
          // FilePicker writes the bytes to outputUri natively because we provided the `bytes` param.
          // outputUri might be a SAF URI like `content://.../document/primary:Download/Invoice.pdf`
          final outputString = outputUri.toString();

          String folderName = l10n.downloadsFolder;
          String displayPath = outputString;

          if (Platform.isAndroid && outputString.contains('primary:')) {
            final split = outputString.split('primary:');
            displayPath = split.last;

            final dirPath = p.dirname(displayPath);
            if (dirPath != '.') {
              folderName = _folderLabelFromName(
                p.basename(dirPath),
                l10n.downloadsFolder,
              );
            } else {
              folderName = 'Storage';
            }
          } else {
            final targetFile = File(outputUri.toFilePath());
            folderName = _folderLabelFromName(
              p.basename(targetFile.parent.path),
              l10n.downloadsFolder,
            );
            displayPath = _getDisplayPath(targetFile.path);
          }

          if (!mounted) return;
          _showSuccessToast(context, displayPath, folderName);
        }
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Theme.of(context).colorScheme.error,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
            content: Text('${l10n.couldNotSavePdf} - $e'),
          ),
        );
      }
    });

    if (mounted) setState(() => _isSaving = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: FutureBuilder<Uint8List>(
        future: _bytesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Text(AppLocalizations.of(context)!.unableToLoadPdfPreview),
            );
          }

          final bytes = snapshot.data!;

          return _SafePdfDocumentViewer(
            key: ValueKey(_pdfRevision),
            bytes: bytes,
            rasterLoaderOverride: widget.rasterLoaderOverride,
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_showUpiTip) _buildUpiTipBanner(context, l10n),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isSaving ? null : _savePdf,
                      icon: _isSaving
                          ? const SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.download_outlined),
                      label: Text(l10n.save),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _isSharing ? null : _handleShareTap,
                      icon: _isSharing
                          ? SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            )
                          : const Icon(Icons.send),
                      label: Text(l10n.share),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpiTipBanner(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.secondary,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.primary.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(PhosphorIcons.qrCode, size: 18, color: cs.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.upiTipBannerTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                  ),
                ),
              ),
              InkWell(
                onTap: _dismissUpiTip,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(Icons.close, size: 16, color: context.textMuted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.upiTipBannerSubtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              FilledButton.tonal(
                onPressed: _openUpiSetupSheet,
                style: FilledButton.styleFrom(
                  backgroundColor: cs.primary,
                  foregroundColor: cs.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  l10n.upiTipAddBtn,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: _dismissUpiTip,
                style: TextButton.styleFrom(
                  foregroundColor: cs.onSurfaceVariant,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  l10n.notNowBtn,
                  style: const TextStyle(fontSize: 12.5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getDisplayPath(String path) {
    var display = path;
    const prefix = '/storage/emulated/0/';
    if (display.startsWith(prefix)) {
      display = display.substring(prefix.length);
    }

    // Strip Android/data/com.example/files/ prefix
    final appDataRegex = RegExp(r'^Android/data/[^/]+/files/');
    display = display.replaceFirst(appDataRegex, '');

    return display;
  }
}

/// Crash-safe PDF page raster viewer that replaces `printing`'s `PdfPreview`.
///
/// `printing` 5.15.0's `PdfPreviewRaster._raster()` throws a fatal `RangeError`
/// (`pages[pageNum] = ...` on a cleared list) when the widget is disposed or
/// rebuilt while `await page.toPng()` is in flight, and restarts rasterization
/// on every unrelated parent rebuild. This viewer rasters once per document
/// revision and re-checks `mounted` + a generation token after every `await`.
class _SafePdfDocumentViewer extends StatefulWidget {
  final Uint8List bytes;
  final PdfRasterLoader? rasterLoaderOverride;

  const _SafePdfDocumentViewer({
    super.key,
    required this.bytes,
    this.rasterLoaderOverride,
  });

  @override
  State<_SafePdfDocumentViewer> createState() => _SafePdfDocumentViewerState();
}

class _SafePdfDocumentViewerState extends State<_SafePdfDocumentViewer> {
  final List<_RenderedPdfPage> _pages = [];
  StreamSubscription<PdfPreviewRenderedPage>? _rasterSub;
  bool _hasStartedRaster = false;
  bool _isLoading = true;
  Object? _error;
  int _generation = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasStartedRaster) {
      _hasStartedRaster = true;
      _startRaster(_computeTargetDpi(context));
    }
  }

  @override
  void didUpdateWidget(covariant _SafePdfDocumentViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.bytes, widget.bytes)) {
      _startRaster(_computeTargetDpi(context));
    }
  }

  @override
  void dispose() {
    // Invalidate and cancel any in-flight raster stream before evicting images.
    _generation++;
    unawaited(_rasterSub?.cancel());
    _rasterSub = null;
    _evictAndClearPages();
    super.dispose();
  }

  double _computeTargetDpi(BuildContext context) {
    final mq = MediaQuery.of(context);
    final availableWidth = (mq.size.width - 32).clamp(240.0, 900.0);
    final dpr = mq.devicePixelRatio.clamp(1.0, 3.0);
    final rawDpi =
        (availableWidth * dpr) / PdfPageFormat.a4.width * PdfPageFormat.inch;
    return rawDpi.clamp(96.0, 220.0);
  }

  void _evictAndClearPages() {
    for (final page in _pages) {
      page.image.evict();
    }
    _pages.clear();
  }

  Stream<PdfPreviewRenderedPage> _defaultRasterStream(
    Uint8List pdfBytes,
    double dpi,
  ) async* {
    await for (final raster in Printing.raster(pdfBytes, dpi: dpi)) {
      final pngBytes = await raster.toPng();
      yield PdfPreviewRenderedPage(
        pngBytes: pngBytes,
        width: raster.width,
        height: raster.height,
      );
    }
  }

  void _startRaster(double dpi) {
    final token = ++_generation;
    unawaited(_rasterSub?.cancel());
    _rasterSub = null;
    _evictAndClearPages();
    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    final loader = widget.rasterLoaderOverride ?? _defaultRasterStream;
    _rasterSub = loader(widget.bytes, dpi).listen(
      (page) {
        if (!mounted || token != _generation) return;
        setState(() {
          _pages.add(
            _RenderedPdfPage(
              image: MemoryImage(page.pngBytes),
              width: page.width,
              height: page.height,
            ),
          );
          _isLoading = false;
        });
      },
      onError: (Object error, StackTrace stack) {
        debugPrint('PdfPreviewScreen raster failed: $error');
        if (!mounted || token != _generation) return;
        setState(() {
          _error = error;
          _isLoading = false;
        });
      },
      onDone: () {
        if (!mounted || token != _generation) return;
        setState(() => _isLoading = false);
      },
      cancelOnError: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            AppLocalizations.of(context)!.unableToLoadPdfPreview,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    if (_isLoading && _pages.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_pages.isEmpty) {
      return Center(
        child: Text(AppLocalizations.of(context)!.unableToLoadPdfPreview),
      );
    }

    return Container(
      color: theme.colorScheme.surfaceContainerLow,
      child: InteractiveViewer(
        minScale: 1.0,
        maxScale: 4.0,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          itemCount: _pages.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final page = _pages[index];
            final aspectRatio = page.height > 0
                ? page.width / page.height
                : PdfPageFormat.a4.width / PdfPageFormat.a4.height;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: AspectRatio(
                      aspectRatio: aspectRatio,
                      child: Image(
                        image: page.image,
                        fit: BoxFit.contain,
                        gaplessPlayback: true,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _RenderedPdfPage {
  final MemoryImage image;
  final int width;
  final int height;

  const _RenderedPdfPage({
    required this.image,
    required this.width,
    required this.height,
  });
}

void _showSuccessToast(
  BuildContext context,
  String displayPath,
  String folderName,
) {
  final overlay = Overlay.of(context);
  late OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) => _AnimatedToast(
      displayPath: displayPath,
      folderName: folderName,
      onDismiss: () => overlayEntry.remove(),
    ),
  );

  overlay.insert(overlayEntry);
}

class _AnimatedToast extends StatefulWidget {
  final String displayPath;
  final String folderName;
  final VoidCallback onDismiss;

  const _AnimatedToast({
    required this.displayPath,
    required this.folderName,
    required this.onDismiss,
  });

  @override
  State<_AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState extends State<_AnimatedToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _showToast();
  }

  Future<void> _showToast() async {
    await _controller.forward();
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      await _controller.reverse();
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 16,
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.green.shade600,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(50),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.savedToFolder(widget.folderName),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.displayPath,
                          style: TextStyle(
                            color: Colors.white.withAlpha(200),
                            fontSize: 12,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
