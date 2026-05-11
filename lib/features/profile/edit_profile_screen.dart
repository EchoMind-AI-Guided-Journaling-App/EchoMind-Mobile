import 'package:flutter/material.dart';

import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/primary_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _bio;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: 'Asmaa Atef');
    _email = TextEditingController(text: 'asmaa@example.com');
    _bio = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Edit Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 52,
                  child: Icon(Icons.person, size: 52, color: Theme.of(context).colorScheme.onPrimary),
                ),
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: Material(
                    color: Theme.of(context).colorScheme.primary,
                    shape: const CircleBorder(),
                    child: IconButton(
                      padding: const EdgeInsets.all(8),
                      iconSize: 20,
                      onPressed: () {},
                      icon: Icon(Icons.camera_alt_outlined, color: Theme.of(context).colorScheme.onPrimary),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          AppTextField(label: 'Full Name', hint: 'Your name', controller: _name),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Email Address',
            hint: 'your@email.com',
            controller: _email,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          Text('Bio (optional)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
          const SizedBox(height: 8),
          TextField(
            controller: _bio,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'A short line about you — shown on your profile later.',
            ),
          ),
          const SizedBox(height: 32),
          PrimaryButton(
            label: 'Save Changes',
            icon: Icons.check_rounded,
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(height: 12),
          Text(
            'Profile updates will sync with your account when the backend is connected.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
