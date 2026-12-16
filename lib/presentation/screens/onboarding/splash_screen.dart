/// Splash screen - entry point of the app.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../application/providers/dashboard_providers.dart';
import '../../../application/providers/biometric_providers.dart';

/// Splash screen shown on app launch.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    // Run startup checks in parallel with a snappy minimum splash duration
    // so returning landlords reach their ledger fast.
    final results = await Future.wait<dynamic>([
      Future<void>.delayed(const Duration(milliseconds: 900)),
      ref.read(isFirstLaunchProvider.future),
    ]);
    if (!mounted) return;

    final isFirstLaunch = results[1] as bool;
    if (isFirstLaunch) {
      context.go('/language');
      return;
    }

    // Check if biometric lock is enabled
    final biometricSettings = await ref.read(
      biometricSettingsNotifierProvider.future,
    );
    final isBiometricEnabled = biometricSettings?.isEnabled ?? false;

    if (!mounted) return;

    if (isBiometricEnabled) {
      ref.read(appLockStateProvider.notifier).lock();
      context.go('/lock');
    } else {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo
              Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.18),
                          blurRadius: 28,
                          offset: const Offset(0, 10),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Image.asset(
                        'assets/logo/logo_primary_with_bg.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                  .animate()
                  .scale(
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),

              const SizedBox(height: 24),

              // Title
              Text(
                    'RentKhata',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurface,
                      letterSpacing: -0.8,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 150.ms, duration: 400.ms)
                  .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
            ],
          ),
        ),
      ),
    );
  }
}
