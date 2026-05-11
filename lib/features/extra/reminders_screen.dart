import 'package:flutter/material.dart';

import '../../core/widgets/primary_button.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  bool morning = true;
  bool evening = true;
  bool prompts = true;
  bool streaks = true;
  bool quotes = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.of(context).pop()),
        title: const Text('Reminders'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.info_outline))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.notifications_active_outlined),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Notifications Active', style: Theme.of(context).textTheme.titleMedium),
                      Text("You'll receive 2 daily reminders.", style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Daily Reminders', style: Theme.of(context).textTheme.titleSmall),
          _reminderTile(
            context,
            title: 'Morning Reminder',
            subtitle: 'Gentle start to your day',
            time: '8:00 AM',
            value: morning,
            onChanged: (v) => setState(() => morning = v),
          ),
          _reminderTile(
            context,
            title: 'Evening Reminder',
            subtitle: 'Wind down & reflect',
            time: '8:00 PM',
            value: evening,
            onChanged: (v) => setState(() => evening = v),
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Custom Reminder'),
            subtitle: const Text('Set your own time'),
            onTap: () {},
          ),
          const Divider(),
          Text('Notification Types', style: Theme.of(context).textTheme.titleSmall),
          SwitchListTile(
            value: prompts,
            onChanged: (v) => setState(() => prompts = v),
            title: const Text('Daily Prompts'),
            secondary: const Icon(Icons.edit_note),
          ),
          SwitchListTile(
            value: streaks,
            onChanged: (v) => setState(() => streaks = v),
            title: const Text('Streak Alerts'),
            secondary: const Icon(Icons.local_fire_department_outlined),
          ),
          SwitchListTile(
            value: quotes,
            onChanged: (v) => setState(() => quotes = v),
            title: const Text('Motivational Quotes'),
            secondary: const Icon(Icons.format_quote),
          ),
          const SizedBox(height: 20),
          PrimaryButton(label: 'Save Changes', onPressed: () => Navigator.of(context).pop()),
        ],
      ),
    );
  }

  Widget _reminderTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String time,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Column(
      children: [
        SwitchListTile(
          value: value,
          onChanged: onChanged,
          title: Text(title),
          subtitle: Text(subtitle),
        ),
        ListTile(
          leading: const SizedBox(width: 8),
          title: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(time),
                const SizedBox(width: 8),
                const Icon(Icons.edit_outlined, size: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
