import 'package:flutter/material.dart';

import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/echo_logo.dart';
import '../../core/widgets/primary_button.dart';
import 'login_screen.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 32),
              const EchoLogo(),
              const SizedBox(height: 16),
              Icon(Icons.lock_outline_rounded, size: 40, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 20),
              Text('Reset Password', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 12),
              Text(
                "Enter your email address and we'll send you a link to reset your password.",
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              const AppTextField(label: 'Email Address', hint: 'your@email.com', keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'Send Reset Link',
                icon: Icons.send_rounded,
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text('Back to Log In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
