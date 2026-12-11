import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:toastification/toastification.dart';

import '../../../utils/extensions.dart';

import '../../controllers/login_controller.dart';
import '../../styles/app_buttons.dart';

import '../../styles/app_colors.dart';
import '../../styles/app_text.dart';
import '../../styles/app_toast.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: Image.asset('assets/icons/icon.png', height: 100, width: 100),
              ),
              verticalSpace(16),
              Text('Delivery Tracker', style: AppTextStyles.h1),
              verticalSpace(32),
              LoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginForm extends ConsumerWidget {
  final loginFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginController = ref.read(loginControllerProvider.notifier);
    final loginState = ref.watch(loginControllerProvider);

    ref.listen<AsyncValue<void>>(loginControllerProvider, (previous, next) {
      if (next is AsyncError) {
        AppToast.showErrorToast(context: context, title: next.error.toString());
      }
    });

    return Form(
      key: loginFormKey,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Login', style: AppTextStyles.h2),
              verticalSpace(32),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: loginController.validateEmail,
              ),
              verticalSpace(16),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                obscureText: true,
                validator: loginController.validatePassword,
              ),
              verticalSpace(20),
              AppButton(
                onPressed: () {
                  if (loginFormKey.currentState!.validate()) {
                    loginController.login(emailController.text.trim(), passwordController.text.trim());
                  }
                },
                label: loginState.isLoading ? 'Loading...' : 'Login',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
