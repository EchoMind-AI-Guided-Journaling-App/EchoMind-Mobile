import 'package:flutter/material.dart';

import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/echo_logo.dart';
import '../../core/widgets/primary_button.dart';
import '../shell/main_shell.dart';
import 'login_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 24),
              const EchoLogo(),
              const SizedBox(height: 24),
              Text('Create Account', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                'Start your journaling journey today.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              const AppTextField(label: 'Full Name', hint: 'Enter your name'),
              const SizedBox(height: 16),
              const AppTextField(label: 'Email Address', hint: 'your@email.com', keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 16),
              const AppTextField(label: 'Password', hint: 'Create a password', obscure: true),
              const SizedBox(height: 16),
              const AppTextField(label: 'Confirm Password', hint: 'Re-enter password', obscure: true),
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'Sign Up',
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(builder: (_) => const MainShell()),
                    (_) => false,
                  );
                },
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
                  );
                },
                child: RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      const TextSpan(text: 'Already have an account? '),
                      TextSpan(text: 'Log In', style: Theme.of(context).textTheme.labelLarge),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
