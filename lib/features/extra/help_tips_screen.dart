import 'package:flutter/material.dart';

import '../../core/widgets/primary_button.dart';

class HelpTipsScreen extends StatelessWidget {
  const HelpTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.of(context).pop()),
        title: const Text('Help & Tips'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.45),
                  Theme.of(context).colorScheme.secondary.withValues(alpha: 0.45),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Welcome to Your Journaling Journey ✨',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          Text('Getting Started', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          const _TipCard(icon: Icons.article_outlined, title: 'Write Freely', body: 'Let thoughts flow without editing.'),
          const _TipCard(icon: Icons.calendar_month, title: 'Make It Daily', body: '5–10 minutes is enough.'),
          const _TipCard(icon: Icons.favorite_outline, title: 'Be Honest', body: 'This is your safe space.'),
          const SizedBox(height: 20),
          Text('Frequently Asked', style: Theme.of(context).textTheme.titleMedium),
          const ExpansionTile(title: Text('How do I set up daily reminders?'), children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Text('Go to Settings → Daily Reminders and choose your times.'),
            ),
          ]),
          const ExpansionTile(title: Text('Is my journal data private and secure?')),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Need More Help?', style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  PrimaryButton(label: 'Contact Support', onPressed: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(body),
      ),
    );
  }
}
