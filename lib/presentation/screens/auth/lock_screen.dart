import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../providers/auth_providers.dart';
import '../../../router/route_names.dart';
import '../../../services/biometric/biometric_service.dart';

import '../../../utils/extensions.dart';
import '../../styles/app_buttons.dart';
import '../../styles/app_colors.dart';
import '../../styles/app_text.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  late final BiometricUtil biometricRef;

  @override
  void initState() {
    super.initState();
    biometricRef = ref.read(biometricUtilProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    final lockState = ref.watch(biometricUtilProvider);

    ref.listen(biometricUtilProvider, (prev, next) {
      if (next.value == BiometricState.unlocked) {
        if (FirebaseAuth.instance.currentUser?.email == 'admin@dt.com')
          context.goNamed(RouteNames.admin);
        else
          context.goNamed(RouteNames.home);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline, size: 64),
                verticalSpace(16),
                Text('Please Unlock to Proceed', style: AppTextStyles.h2),
                verticalSpace(32),
                AppButton(
                  isDisabled: lockState.isLoading,
                  onPressed: () {
                    biometricRef.authenticate();
                  },
                  label: 'Unlock',
                  backgroundColor: AppColors.accentColor,
                  labelColor: AppColors.white,
                  icon: const Icon(Icons.fingerprint, color: AppColors.white),
                ),
                verticalSpace(16),
                AppButton(
                  onPressed: () async {
                    await ref.read(authRepositoryProvider).logout();
                    biometricRef.lock();
                  },
                  label: 'Log out',
                  backgroundColor: AppColors.secondaryColor,
                  labelColor: AppColors.textColor,
                  icon: const Icon(Icons.logout, color: AppColors.accentColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
